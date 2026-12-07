#!/usr/bin/env bash

# Falcon Technologies
# SSH Failed Login Analyser
# EP-017 - Bash Scripting for Security Tasks

usage() {
    printf 'Usage: %s <authentication-log> [threshold]\n' "${0##*/}" >&2
}

die() {
    local message=$1
    local status=${2:-1}

    printf 'ERROR: %s\n' "$message" >&2
    exit "$status"
}

main() {

    # Validate the number of supplied arguments
    if (( $# < 1 || $# > 2 )); then
        usage
        exit 2
    fi

    # Read script arguments
    local log_file=$1
    local threshold=${2:-3}

    # Validate the threshold
    [[ "$threshold" =~ ^[1-9][0-9]*$ ]] \
        || die 'Threshold must be a positive whole number.' 2

    # Check whether the log file exists
    [[ -f "$log_file" ]] \
        || die "File does not exist: $log_file" 1

    # Check whether the log file is readable
    [[ -r "$log_file" ]] \
        || die "File is not readable: $log_file" 1

    # Prepare counters and data structures
    local line
    local source_ip
    local current_count
    local failed_total=0
    local unparsed=0
    local alert_count=0

    local -A attempts=()

    # Read the log file line by line
    while IFS= read -r line || [[ -n "$line" ]]; do

        # Ignore lines without a failed password event
        [[ "$line" == *"Failed password"* ]] || continue

        ((failed_total += 1))

        # Extract an IPv4-like source value from the log line
        if [[ "$line" =~ from[[:space:]]+([0-9]+\.[0-9]+\.[0-9]+\.[0-9]+)[[:space:]] ]]; then

            source_ip=${BASH_REMATCH[1]}

            # Get the existing count or start from zero
            current_count=${attempts["$source_ip"]:-0}

            # Increase the count for this source IP
            attempts["$source_ip"]=$((current_count + 1))

        else
            # Record failed events that do not match our expected format
            ((unparsed += 1))
        fi

    done < "$log_file"

    # Display investigation summary
    printf '\n====================================\n'
    printf ' FALCON TECHNOLOGIES - SOC REPORT\n'
    printf '====================================\n'

    printf 'Case: %s\n' "${CASE_ID:-EP-017-LAB}"
    printf 'Log file: %s\n' "$log_file"
    printf 'Failed-login records: %d\n' "$failed_total"
    printf 'Review threshold: %d\n' "$threshold"
    printf 'Source values parsed: %d\n' "${#attempts[@]}"

    printf '\nResults by source IP:\n'

    if (( ${#attempts[@]} == 0 )); then

        printf 'No source IP addresses could be extracted.\n'

    else

        for source_ip in "${!attempts[@]}"; do

            current_count=${attempts["$source_ip"]}

            if (( current_count >= threshold )); then

                printf 'REVIEW: %-15s %d failed attempts\n' \
                    "$source_ip" "$current_count"

                ((alert_count += 1))

            else

                printf 'INFO:   %-15s %d failed attempts\n' \
                    "$source_ip" "$current_count"

            fi

        done

    fi

    if (( unparsed > 0 )); then
        printf '\nWARNING: %d failed event(s) did not match the expected log format.\n' "$unparsed"
    fi

    printf '\nSource IPs meeting threshold: %d\n' "$alert_count"

    printf '\nAnalysis completed.\n'
    printf 'A REVIEW result is a lead for investigation, not proof of compromise.\n'
}

# Start the program
main "$@"