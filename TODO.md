# TODO github.ansible_collections

Tâches de la collection `ysebastia.base`. Ce qui est fait est supprimé.
Format : `{S|M|L · P1-3 · contexte}` en fin de première ligne (skill `taches`).

## Ansible

- [ ] Action de retrait dans les rôles : 31 `tasks/cleanup.yml` sur 35 sont vides (`---`) {M · P3 · pc}

## Molecule

- [ ] `cleanup.yml` manquant dans 26 scénarios (bootstrap, kdump, kvm_*, openssh, users…) ; la séquence de test l'appelle déjà {M · P3 · pc}
- [ ] Étape `dependency` (Galaxy) encore active dans `.config/molecule/config.yml` : lan.ansible l'a désactivée (molecule.bash installe déjà les collections) {S · P2 · pc}
- [ ] `jenkins_podman` : aucun scénario molecule {M · P3 · pc}

## Scripts (revue du 01/01/2027)

- [ ] Mode strict (`set -euo pipefail`) dans `vm-backup.bash`, `vm-restore.bash` et `vm-teleporte.bash` {M · P2 · pc}
      Aucun ne l'a. À éprouver sur une VM d'essai : plusieurs commandes y échouent exprès.

## Ménage du dépôt (audit du 02/01/2027)

Fichiers morts déjà retirés (build.bash, destroy.yml et vars vides, ubuntu23, `.project`, `.ansible/.lock`). Reste :

- [ ] `--ignore-certs` encore dans `Jenkinsfile` l.37 (retiré de molecule.bash par b10398c6) {S · P2 · pc}
- [ ] `tools/run_doc.bash` : appelé par rien ; le documenter dans CLAUDE.md ou le retirer (CLAUDE.md dit `ansible-doctor -f .`) {S · P3 · pc}
- [ ] Lien racine `extensions` : confirmer qu'il ne fait pas parcourir deux fois les fichiers aux linters {S · P3 · pc}
- [ ] `README.md` racine réduit au titre : décrire la collection et le lancement des tests {S · P3 · pc}
