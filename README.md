# heh-infra

Automatisation du déploiement d'une infrastructure AWS avec Terraform et GitHub Actions.

## Structure du dépôt

```text
heh-infra/
├── .github/workflows/
│   ├── ci.yml
│   └── cd.yml
├── docs/
│   └── journal_ia.md
├── scripts/
│   └── create_bucket.sh
├── terraform/
│   ├── modules/
│   │   └── application/
│   │       ├── templates/
│   │       │   └── user_data.sh.tpl
│   │       ├── main.tf
│   │       ├── outputs.tf
│   │       └── variables.tf
│   └── environments/
│       ├── dev/
│       │   ├── network/
│       │   │   ├── .terraform.lock.hcl
│       │   │   ├── backend.tf
│       │   │   ├── main.tf
│       │   │   ├── outputs.tf
│       │   │   ├── terraform.tfvars
│       │   │   └── variables.tf
│       │   └── application/
│       │       ├── .terraform.lock.hcl
│       │       ├── backend.tf
│       │       ├── main.tf
│       │       ├── outputs.tf
│       │       ├── terraform.tfvars
│       │       └── variables.tf
│       ├── staging/
│       │   ├── network/
│       │   └── application/
│       └── prod/
│           ├── network/
│           └── application/
├── .gitignore
└── README.md
```

## Buckets d'état

Le suffixe fixe choisi aléatoirement est `4822856`. Les noms utilisés en région `us-east-1` sont :

| Environnement | Bucket |
| --- | --- |
| dev | `heh-tfstate-dev-4822856` |
| staging | `heh-tfstate-staging-4822856` |
| prod | `heh-tfstate-prod-4822856` |

## Déployer dev

Prérequis : Terraform 1.10 ou plus récent, AWS CLI configuré et accès AWS autorisé. Depuis la racine du dépôt, créer d'abord les buckets

```bash
bash scripts/create_bucket.sh
```

Déployer le réseau, puis l'application :

```bash
terraform -chdir=terraform/environments/dev/network init
terraform -chdir=terraform/environments/dev/network plan
terraform -chdir=terraform/environments/dev/network apply

terraform -chdir=terraform/environments/dev/application init
terraform -chdir=terraform/environments/dev/application plan
terraform -chdir=terraform/environments/dev/application apply
```

## Détruire dev

Détruire dans l'ordre inverse, l'application puis le réseau. Terraform demande confirmation avant chaque destruction :

```bash
terraform -chdir=terraform/environments/dev/application destroy
terraform -chdir=terraform/environments/dev/network destroy
```




## Problèmes rencontrés et solutions

| Date | Fiche | Problème | Résolution |
| --- | ---: | --- | --- |
| 14/12/2026 | 1 | Noms de buckets S3 uniques mondialement. | Suffixe fixe et vérification de disponibilité. |
| 15/12/2026 | 3 | Échecs de règles Checkov. | Exceptions `checkov:skip`. |
| 15/12/2026 | 4 | Check requis `check` resté `pending` : le job s'appelait `all-green`. | Ajouter `name: check`. |
| 15/12/2026 | 4 | Impossible de s'auto-approuver une PR avec un seul utilisateur. | Garder la stratégie actuelle; relecteur à convenir avec l'enseignant. |

## Durée des fiches

| Fiche | Durée |
| ---: | --- |
| 1 | 20 min |
| 2 | 1h20 |
| 3 | 1h40 |
| 4 | 2h30 |
| 5 | 1h   |
