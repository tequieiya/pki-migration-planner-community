# Template Compatibility Assessment | Community Edition v2.1

The application accepts a locally prepared **UTF-8 CSV** with a header row. Fields (in English) are:

`template,eku,keyUsage,subject,san,enroll,autoenroll,keySize,provider,validity,target`

- `template`: **required**, AD CS template name.
- `eku`: EKU OIDs or friendly names, separated by `|` inside a CSV cell.
- `keyUsage`: KU values.
- `subject`: source of subject fields, such as `Built from AD` or `Supply in request`.
- `san`: SAN source or requirements.
- `enroll`: enrollment permissions / permitted principals.
- `autoenroll`: autoenrollment permissions.
- `keySize`: minimum key size.
- `provider`: CSP/KSP or key algorithm.
- `validity`: validity period.
- `target`: intended target PKI certificate profile.

The parser accepts comma, semicolon or tab separators, quoted fields and escaped double quotes. Limit: 2 MB and 1,000 template rows. It does not contact AD CS or external systems.

**Data source:** Obtain template configuration through approved AD CS administrative exports or a separate, reviewed, read-only script. `certutil -catemplates` lists published templates but **does not** supply all of the above fields. Do not interpret missing fields as secure defaults.

## What the analysis checks

- Missing data required for comparison.
- Missing target profile mapping.
- Any Purpose EKU indicators.
- Requester-supplied subject with authentication EKU indicators.
- Legacy key-size or algorithm strings.
- Domain-controller, Kerberos, smart-card, 802.1X and NPS template names requiring dedicated authentication pilots.

These are **heuristic review flags**, not ESC vulnerability findings or proof of compatibility. A real migration must compare all profile extensions, enrollment policy, CA constraints, cryptographic provider/HSM support, client behavior, NTAuth, revocation, application trust and rollback.

The HTML report includes the template matrix and scenario-specific migration gates. The project JSON preserves imported template rows, so protect exported files accordingly.
