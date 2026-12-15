# github.ansible_collections

Collection Ansible `ysebastia.base` (`collections/ansible_collections/ysebastia/base`),
testée par molecule (podman) et Jenkins, utilisée par lan.ansible.

## Règles

- Ne jamais éditer à la main le README d'un rôle : le régénérer avec `ansible-doctor -f .`
  dans le dossier du rôle.
- La collection est liée au dépôt local par un lien symbolique dans `~/.ansible` : pas de
  `ansible-galaxy collection install --force`, qui casserait le lien.
- Tests : molecule en podman (`molecule.bash`), jamais docker.
- Tâches : `TODO.md` (conventions communes : skill `taches`). Ce qui est fait est supprimé.
- Commits : `type(portée): résumé` en français ; Claude committe sur demande et propose
  toujours le message.
- Plusieurs sessions peuvent travailler sur ce dépôt : relire `git status` et `git diff`
  avant d'éditer.
