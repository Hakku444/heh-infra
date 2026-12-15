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
│       └── staging/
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

## CD et protection

### Déploiement continu

Le workflow se déclenche sur les pushes vers `main` lorsque les changements touchent `terraform/**` ou le workflow CD lui-même. Pour chaque composant, il initialise Terraform, crée un plan dans `tfplan`et affiche ce plan dans le résumé du job.

La matrice utilise `max-parallel: 1` et déploie `network` avant `application`. L'application lit les outputs du réseau avec `terraform_remote_state` donc son state doit donc déjà exister.

### Protection de `main`

La stratégie 1 est active : une PR est obligatoire et le check requis porte le nom `check`, donné au job de synthèse `all-green` dans `ci.yml`. La stratégie 2 qui attend l'approbation d'un autre membre n'est pas active, car aucun second utilisateur n'est disponible.


## Problèmes rencontrés et solutions

| Date | Fiche | Problème | Résolution |
| --- | ---: | --- | --- |
| 14/12/2026 | 1 | Les noms de buckets S3 doivent être uniques à l'échelle mondiale. | Ajouter un suffixe aléatoire fixe et vérifier sa disponibilité. |
| 15/12/2026 | 3 | Checkov échouait sur des règles de sécurité. | Exceptions `checkov:skip` |
| 15/12/2026 | 4 | Le check requis `check` restait en `pending` dans la PR, car le job de synthèse s'appelait `all-green`. | Ajouter `name: check` au job `all-green` de `ci.yml`. |
| 15/12/2026 | 4 | Impossible de s'auto-approuver une PR, GitHub l'interdit à son auteur, et un seul utilisateur est disponible. | Garder la stratégie 1 pour l'instant. |


## Durée d'accomplissement des fiches

| Fiche | Durée |
| ---: | --- |
| 1 | 20 min |
| 2 | 1h20   |
| 3 | 1h40   |
| 4 | 2h30   |

# Test scénario 