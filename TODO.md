# TODO github.ansible_collections

Tâches de la collection `ysebastia.base`. Ce qui est fait est supprimé.
Format : `{S|M|L · P1-3 · contexte}` en fin de première ligne (skill `taches`).

## Ansible

- [ ] add remove action in roles

## Molecule

- [ ] add clean sequence

## Scripts (revue du 01/01/2027)

- [ ] Mode strict (`set -euo pipefail`) dans `vm-backup.bash`, `vm-restore.bash` et `vm-teleporte.bash` {M · P2 · pc}
      Aucun ne l'a. À éprouver sur une VM d'essai : plusieurs commandes y échouent exprès.
