# TODO github.ansible_collections

Tâches de la collection `ysebastia.base`. Ce qui est fait est supprimé.
Format : `{S|M|L · P1-3 · contexte}` en fin de première ligne (skill `taches`).

## Ansible

- [ ] add remove action in roles

## Molecule

- [ ] add clean sequence

## Scripts (revue du 01/01/2027)

- [ ] `vm-backup.bash` : ne plus copier un ancien instantané LVM sans le dire {S · P1 · pc}
      Relevé à la lecture, à reproduire. L'erreur de `lvcreate` est ignorée et seule l'existence
      de l'instantané est vérifiée : s'il en reste un d'un passage interrompu, c'est lui qui est
      copié, avec un code de retour 0. Refuser ou supprimer un instantané existant, tester le
      code de `lvcreate`, retirer les instantanés par `trap` (ils restent aussi quand celui d'un
      autre disque échoue).
      À traiter avec le point 2.1 de `lan.ansible/TODO_rhel_9_10.md` (image réécrite sur place).
- [ ] Mode strict (`set -euo pipefail`) dans `vm-backup.bash`, `vm-restore.bash` et `vm-teleporte.bash` {M · P2 · pc}
      Aucun ne l'a. À éprouver sur une VM d'essai : plusieurs commandes y échouent exprès.
