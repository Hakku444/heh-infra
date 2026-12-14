# heh-infra

Automatisation du déploiement d'une infrastructure AWS avec Terraform et GitHub Actions.

## Structure du dépôt

```text
heh-infra/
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
│       └── dev/
│           ├── network/
│           │   ├── .terraform.lock.hcl
│           │   ├── backend.tf
│           │   ├── main.tf
│           │   ├── outputs.tf
│           │   ├── terraform.tfvars
│           │   └── variables.tf
│           └── application/
│               ├── .terraform.lock.hcl
│               ├── backend.tf
│               ├── main.tf
│               ├── outputs.tf
│               ├── terraform.tfvars
│               └── variables.tf
├── .gitignore
└── README.md
```

## Buckets d'état

Le suffixe fixe choisi aléatoirement est `4822856` (ce n'est pas un identifiant de compte AWS). Les noms utilisés en région `us-east-1` sont :

| Environnement | Bucket |
|---|---|
| dev | `heh-tfstate-dev-4822856` |
| staging | `heh-tfstate-staging-4822856` |
| prod | `heh-tfstate-prod-4822856` |

Les noms S3 doivent être uniques à l'échelle mondiale. Vérifier leur disponibilité avant de créer les buckets.

## Déployer dev

Prérequis : Terraform 1.10 ou plus récent, AWS CLI configuré et accès AWS autorisé. Depuis la racine du dépôt, créer d'abord les buckets (dans Git Bash ou WSL) :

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

Les buckets S3 d'état ne sont pas supprimés par ces commandes.

## Problèmes rencontrés

| Date | Fiche | Problème | Résolution |
|---|---:|---|---|
| 14/12/2026 | 1 | Les noms de buckets S3 doivent être uniques à l'échelle mondiale. | Ajouter un suffixe aléatoire fixe et vérifier sa disponibilité. |

## Durée d'accomplissement des fiches

| Fiche | Durée |
|---:|---:|
| 1 | 20 min |
