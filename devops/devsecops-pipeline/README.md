# DevSecOps IaC Pipeline

Pull-request gates for Terraform: `fmt -check`, `init -backend=false` + `validate`, tflint, and Checkov policy scanning. Fails the PR on findings; no cloud credentials required for these static checks.

See `docs/policy.md` for the baseline rules and exception process.
