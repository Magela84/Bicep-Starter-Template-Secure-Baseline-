# Secure Baseline — Reusable Starter Template

A production-leaning Bicep starter you can drop into a **new project**: a resource group with a VNet + NSG, a hardened Storage Account, and an RBAC Key Vault. Drive dev vs. prod with the parameter files — same template, different inputs.

## How to reuse it for a new project

1. Copy this folder into your new project's repo.
2. Open `bicep/parameters/dev.parameters.json` and `prod.parameters.json` and change:
   - `namePrefix` → your workload name (3–8 lowercase chars, e.g. `shop`, `crm`).
   - `owner`, `costCenter` → your team / cost tags.
   - `location` → your region.
3. Deploy the environment you want:

```bash
# Dev
az deployment sub create \
  --location eastus \
  --template-file bicep/main.bicep \
  --parameters @bicep/parameters/dev.parameters.json

# Prod
az deployment sub create \
  --location eastus \
  --template-file bicep/main.bicep \
  --parameters @bicep/parameters/prod.parameters.json
```

Always run `what-if` first to preview:
```bash
az deployment sub what-if --location eastus \
  --template-file bicep/main.bicep \
  --parameters @bicep/parameters/prod.parameters.json
```

## What's different from the Lab 01 template (i.e. what got hardened)

| Setting | Lab 01 (learning) | This starter (production-leaning) |
|---|---|---|
| Storage shared-key auth | On | **Off** — forces Azure AD auth (`allowSharedKey=false`) |
| Storage network access | `Allow` (open) | **`Deny`** in prod (pair with Private Endpoints) |
| Storage encryption | Default | Explicit blob + file encryption |
| Key Vault purge protection | Off (so labs could purge) | **On in prod** (irreversible, protects secrets) |
| Key Vault soft-delete retention | 7 days | **90 days** |
| Key Vault / storage network | Open | **Default-deny option** per environment |
| Tags | Basic | Adds `owner` + `costCenter` for accountability & chargeback |
| Config | Single template | **Per-environment parameter files** (dev/prod) |

## Environment differences at a glance

| Parameter | dev | prod |
|---|---|---|
| `storageReplication` | LRS (cheap) | GRS (geo-redundant) |
| `networkDefaultAction` | Allow (easy access) | Deny (locked down) |
| `enablePurgeProtection` | false | true |
| `allowSharedKey` | false | false |

## Before using in real production — finish these

This is a strong **starting point**, not a turnkey prod system. For real production you'd also:

- Add **Private Endpoints** for storage and Key Vault once `networkDefaultAction=Deny` (otherwise you lock out data-plane access). The `workload` subnet is already set up to host them.
- Assign **RBAC roles** (e.g. Storage Blob Data roles, Key Vault Secrets User) to the identities that need data access — shared-key is off, so access is Azure AD only.
- Store state / deploy via a **CI/CD pipeline** with a plan-and-approve gate (see the Day-1 Playbook).
- Publish the modules to a **private registry** for reuse across projects (your Lab 02 skill).
- Consider a **Log Analytics workspace** + diagnostic settings for monitoring.

## Validate before deploying

Open `bicep/main.bicep` in VS Code (with the Bicep extension) — it should show **0 errors**. Or from a terminal:
```bash
az bicep build --file bicep/main.bicep
```
