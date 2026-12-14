# heh-infra

Automatisation du déploiement d'une infrastructure AWS avec Terraform et GitHub Actions.

## Problèmes rencontrés

| Date | Problème | Résolution |
|---|---|---|
| 14/12/2026 | Les noms de buckets S3 ne sont pas uniques à l'échelle mondiale. | Ajouter l'identifiant du compte AWS, récupéré à l'exécution, au nom du bucket. |
