// Commande dans un conteneur podman rootless sur l'agent (label 'podman') :
// --user 0:0 = utilisateur jenkins de l'hote (pas de keep-id), espace de travail
// sur /work (:Z), HOME hors de l'espace de travail ($WORKSPACE@tmp/home : garde
// ~/.ansible d'une commande a l'autre sans que find . le parcoure),
// variables ANSIBLE_* transmises, proxy fourni par containers.conf.
// La commande passe par une variable : pas de souci de quotes.
// --timeout : conteneur bloque arrete apres 30 min, pour rendre l'executeur (pas de
// delai global : il compterait l'attente en file pendant molecule).
def podman(String image, String cmd) {
  withEnv(["PODMAN_IMAGE=${image}", "PODMAN_CMD=${cmd}"]) {
    sh '''mkdir -p "$WORKSPACE@tmp/home"
      podman run --rm --timeout 1800 --user 0:0 -v "$WORKSPACE:/work:Z" -v "$WORKSPACE@tmp/home:/podman-home:Z" \\
      -w /work -e HOME=/podman-home \\
      --env 'ANSIBLE_*' --entrypoint /bin/sh "$PODMAN_IMAGE" -c "$PODMAN_CMD"'''
  }
}
// Controle dont la sortie est le journal lu par warnings-ng. Pas de tuyau vers tee,
// qui masquerait le code de retour : un outil en panne doit faire echouer l'etape.
// alertes : codes de retour qui signalent de simples alertes ('1|2'), admis seulement
// si le journal n'est pas vide ; c'est alors le seuil de qualite qui decide.
def controle(String image, String cmd, String journal, String alertes) {
  podman(image, """${cmd} > ${journal}; rc=\$?
    cat ${journal}
    case \$rc in
      0) exit 0 ;;
      ${alertes}) [ -s ${journal} ] && exit 0 ;;
    esac
    echo "${journal} : outil en panne, code \$rc" >&2
    exit 1""")
}
// Collections in the container HOME ($WORKSPACE@tmp/home), kept from one build to
// the next: without --force, Galaxy is only called when a version of
// requirements.yml changes. No jobcacher cache: it resolved
// "~/.ansible/collections" against the workspace (a literal "~" directory,
// always empty), and requirements.yml is not at the root of the workspace.
def ansiblelint(quality) {
  podman('docker.io/ysebastia/ansible-lint:26.11.1', 'ansible-galaxy collection install -r collections/ansible_collections/ysebastia/base/requirements.yml --ignore-certs --collections-path "$HOME/.ansible/collections"')
  podman('docker.io/ysebastia/ansible-lint:26.11.1', 'ansible-galaxy collection list')
  controle('docker.io/ysebastia/ansible-lint:26.11.1', 'ansible-lint -p', 'ansible-lint.txt', '2')
  recordIssues enabledForFailure: true, qualityGates: [[threshold: quality, type: 'TOTAL', unstable: false]],  tools: [ansibleLint(id: 'ansibleLint', name: 'Ansible Lint', pattern: 'ansible-lint.txt')]
  archiveArtifacts artifacts: 'ansible-lint.txt', followSymlinks: false
  sh 'rm ansible-lint.txt'
}
def checkov() {
  podman('docker.io/ysebastia/checkov:3.4.16', 'checkov --soft-fail --directory . -o junitxml --output-file-path build/checkov --skip-download')
  recordIssues enabledForFailure: true, tools: [junitParser(id: 'checkov', name: 'Checkov', pattern: 'build/checkov/results_junitxml.xml')]
  archiveArtifacts artifacts: 'build/checkov/results_junitxml.xml', followSymlinks: false
  sh 'rm build/checkov/results_junitxml.xml'
}
def cloc() {
  podman('docker.io/ysebastia/cloc:2.12', 'cloc --by-file --xml --fullpath --not-match-d="(build|vendor)" --out=cloc.xml ./')
  sloccountPublish encoding: '', pattern: 'cloc.xml'
  archiveArtifacts artifacts: 'cloc.xml', followSymlinks: false
  sh 'rm cloc.xml'
}
def shellcheck(quality) {
  controle('docker.io/ysebastia/shellcheck:0.11.0-1', '/usr/local/bin/shellcheck.bash', 'shellcheck.xml', '0')
  recordIssues enabledForFailure: true, qualityGates: [[threshold: quality, type: 'TOTAL', unstable: false]], tools: [checkStyle(id: 'shellcheck', name: 'Shellcheck', pattern: 'shellcheck.xml')]
  archiveArtifacts artifacts: 'shellcheck.xml', followSymlinks: false
  sh 'rm shellcheck.xml'
}
def yamllint(quality) {
  controle('docker.io/ysebastia/yamllint:1.38.0', 'yamllint -f parsable .', 'yamllint.txt', '1')
  recordIssues enabledForFailure: true, qualityGates: [[threshold: quality, type: 'TOTAL', unstable: false]],  tools: [yamlLint(id: 'yamlLint', name: 'Yaml Lint', pattern: 'yamllint.txt')]
  archiveArtifacts artifacts: 'yamllint.txt', followSymlinks: false
  sh 'rm yamllint.txt'
}

pipeline {
  // Un agent par etape (agent unique a 2 executeurs : pas d'executeur garde
  // par le pipeline pendant les etapes paralleles).
  agent none
  options {
    ansiColor('xterm')
    buildDiscarder(logRotator(numToKeepStr: '30'))
    disableConcurrentBuilds()
  }
  environment {
    ANSIBLE_COLLECTIONS_PATH = "~/.ansible/collections/:/usr/share/ansible/collections/:../../../../../../../collections/"
    QUALITY_ANSIBLE = "3"
    QUALITY_SHELL = "2"
    QUALITY_YAML = "1"
  }
  stages {
    stage('QA') {
      parallel {
        stage ('Cloc') {
          agent { label 'podman' }
          steps {
              mineRepository()
              cloc()
          }
          post { always { cleanWs() } }
        }
        stage ('Ansible lint') {
          agent { label 'podman' }
          steps {
            ansiblelint(QUALITY_ANSIBLE)
          }
          post { always { cleanWs() } }
        }
        stage ('checkov') {
          agent { label 'podman' }
          steps {
            checkov()
          }
          post { always { cleanWs() } }
        }
        stage ('shellcheck') {
          agent { label 'podman' }
          steps {
            shellcheck(QUALITY_SHELL)
          }
          post { always { cleanWs() } }
        }
        stage ('yamllint') {
          agent { label 'podman' }
          steps {
            yamllint(QUALITY_YAML)
          }
          post { always { cleanWs() } }
        }
      }
    }
    stage('Molecule') {
      agent { label 'rhel' }
      steps {
        // Campagne complete : environ 7 h sur worker.
        timeout(time: 12, unit: 'HOURS') {
          sh 'bash ./molecule.bash'
        }
      }
      post { always { cleanWs() } }
    }
  }
}
