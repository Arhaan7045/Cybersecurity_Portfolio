# Linux Security Investigation — EP-018

## 1. Scenario
Falcon Technologies reported repeated SSH authentication failures.

## 2. Scope
- Environment: Local Ubuntu VM and supplied synthetic authentication log
- Test file: auth.log
- Tool: ssh_failed_login_analyzer.sh
- Threshold: 3 failed records per source IP

## 3. Observations
- Total failed-login records: 8
- Source IPs extracted: 3	
- Source IPs meeting threshold: 1
- Unparsed failed events: 1

## 4. Evidence
- Host baseline: evidence/host-baseline.txt
- SSH service events: evidence/ssh-service-events.txt
- Log hash: evidence/auth.log.sha256
- Analyser: ssh_failed_login_analyzer.sh

## 5. Interpretation
Explain what the failed and successful authentication records show.

## 6. Limitations
Explain what the supplied logs cannot establish and what the analyser does not inspect.

## 7. Recommended next actions
List the additional evidence a SOC analyst should review.

## 8. Conclusion
State whether the evidence warrants further investigation.
Do not claim compromise without supporting evidence.
