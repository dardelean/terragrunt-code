Repo structure:

```bash
repo/
├── live/
│   ├── terragrunt.hcl # root: backend + common settings
│   ├── dev/
│   │   ├── vpc/  └── terragrunt.hcl
│   │   └── app/  └── terragrunt.hcl
│   └── prod/
│       ├── vpc/  └── terragrunt.hcl
│       └── app/  └── terragrunt.hcl
└── modules/
    ├── vpc/
    │   ├── main.tf
    │   ├── variables.tf
    │   └── outputs.tf
    └── app/
        ├── main.tf
        ├── variables.tf
        └── outputs.tf
```# terragrunt-code
