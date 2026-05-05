# OXDEV-67308 — AVD-DS-0031 staging verification

Minimal repo to verify the curated remediation text for `AVD-DS-0031`
(secrets passed via `ENV` / build args in a Dockerfile) appears in the
OX UI "Recommendation" panel after the scanner change in:

- branch: `fix/OXDEV-67308-issue-remediation-suggestion-is-not-a-remediation-suggestion`
- file: `src/codeOpenSourceTools/config/TrivyComplianceIssues.json`

## What this triggers

`Dockerfile` has three `ENV` lines that set values resembling secrets
(`API_TOKEN`, `DB_PASSWORD`, `NEW_RELIC_LICENSE_KEY`). Trivy flags each
as `AVD-DS-0031` ("Sensitive Data in Build Arguments / ENV"). With the
fix applied, the Recommendation text in the OX UI must be the curated
"How to fix" string from the JSON, not Trivy's `Message`.

## Verification steps

1. Push this repo to whatever org / source the dev cluster scans.
2. Run a container scan against the resulting image (push it to ECR or
   the dev artifactory).
3. In the OX UI, open the issue with `ruleId: AVD-DS-0031`.
4. Confirm the Recommendation panel shows:

   > Avoid using 'ENV' or build arguments to pass secrets into the image.
   > Use Docker BuildKit secrets ('RUN --mount=type=secret,...'), runtime
   > environment variables provided by the orchestrator, or a dedicated
   > secrets manager. ...

   and **not** Trivy's raw message
   ("Passing secrets via build-args or envs or copying secret files can
   leak them out").

## Expected severity

`medium` (per the new JSON entry) — overrides Trivy's runtime severity.

## Notes

- Other rules will likely also fire (`AVD-DS-0026` healthcheck etc.) —
  ignore them. Only `AVD-DS-0031` validates this fix.
- This repo is intentionally minimal; it is not a real application.
