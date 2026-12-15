| Date et étape | Outil et objectif | Ce que j'ai retenu | Ce que j'ai vérifié, modifié ou rejeté |
| --- | --- | --- | --- |
| 14/12, étape 1 | Assistant IA : comprendre quels fichiers et dossiers créer pour la fiche 1 | Le dépôt reste minimal à cette étape, avec le .gitignore en premier commit | J'ai comparé avec la fiche 1 et j'ai gardé uniquement ce qu'elle demande |
| 14/12, étape 2 | Assistant IA : comprendre l'architecture et suivre le workflow Git | L'IA m'aide à comprendre les composants et dépendances, appliquer GitHub Flow et respecter Conventional Commits | J'ai vérifié les propositions, les diffs et les messages avant validation |
| 14/12, étape 3 | Assistant IA : comprendre les règles Checkov en échec | Les règles imposées par le sujet se justifient, les autres se corrigent | J'ai ajouté des `checkov:skip` |
| 15/12/2026, étape 4 | Assistant IA : diagnostiquer le check en pendin` | Le check requis dépend du nom du job | J'ai ajouté `name: check` au job `all-green` de `ci.yml`. |
