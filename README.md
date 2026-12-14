# heh-infra

Automatisation du déploiement d'une infrastructure AWS avec Terraform et GitHub Actions.

## Problèmes rencontrés

| Date | Problème | Résolution |
|---|---|---|
| 14/12/2026 | Les noms de buckets S3 doivent être uniques à l'échelle mondiale. | Ajouter un suffixe aléatoire fixe et vérifier sa disponibilité. |
