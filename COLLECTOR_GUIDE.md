# AD CS Assessment Collector (read-only)

Run **only on Windows systems you administer** with the AD CS role or its management tools installed. Review the script before execution. It invokes read-only `certutil -catemplates` and `certutil -getreg` and reads local CertSvc registry configuration. It does not stop services, change CA settings, request certificates, export private keys, or connect to any cloud endpoint.

```powershell
powershell.exe -NoProfile -File .\Collect-ADCSAssessment.ps1 -OutputPath .\adcs-assessment.json
```

Open the app's **Dashboard**, select the resulting `adcs-assessment.json`, and click **Import assessment JSON**. This local import displays the number of CAs detected. The file is **not** a certificate inventory and cannot identify application dependencies or all domain CAs. Run separately on each CA and preserve each result if needed.

The JSON may reveal internal CA names, template names and CDP/AIA endpoints. Treat it as confidential infrastructure metadata. Do not upload it to GitHub or share it publicly.

**Known limitations:** This is a first-pass collector, not an AD CS vulnerability scanner. It does not assess ESC misconfigurations, enrollment permissions, HSM state, issued certificate counts, trust stores, or revocation reachability. The tool's migration scenarios are planning guidance, not vendor compatibility guarantees.
