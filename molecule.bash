#!/bin/bash
set -e
NOCOLOR='\033[0m'
GREEN='\033[0;32m'
RED='\033[0;31m'
export DEFAULT_LOCAL_TMP=/tmp/jenkins/
export PIPX_DEFAULT_PYTHON=/usr/bin/python3.12
export PATH=$HOME/.local/bin:$PATH

# Collections installed for this run only: a dedicated temporary directory,
# removed on exit, so running the script on a workstation never touches
# ~/.ansible/collections (and its symlinks to local collections).
# The collections under test (collections/ of this repository) come after it.
MOLECULE_COLLECTIONS=$(mktemp -d "${TMPDIR:-/tmp}/molecule-collections.XXXXXX")
trap 'rm -rf "${MOLECULE_COLLECTIONS}"' EXIT
REPO_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
export ANSIBLE_COLLECTIONS_PATH="${MOLECULE_COLLECTIONS}:${REPO_ROOT}/collections"

env
pipx install ansible-core==2.21.6
pipx install ansible-lint==26.6.0
pipx install molecule==26.11.0
pipx inject molecule molecule-plugins[podman]==26.11.0
find . -name requirements.yml -exec ansible-galaxy collection install --force -r {} --ignore-certs --collections-path "${MOLECULE_COLLECTIONS}" \;
ansible-galaxy collection list

# Every scenario runs even when one fails, so a single CI run lists them all;
# the script still fails at the end if any scenario failed.
failed=()
while IFS= read -r -d '' line <&3; do
    dir_role=$(dirname "${line}")
    scenario=$(echo "${dir_role}" | awk -F '/' '{print $NF}')
    echo -e "| ${GREEN}Test ${dir_role}${NOCOLOR}"
    pushd "${dir_role}/../../" > /dev/null || exit 2
    molecule test -s "${scenario}" || failed+=("${scenario}")
    popd > /dev/null || exit 2
done 3< <(find . -name molecule.yml -print0)

if [ "${#failed[@]}" -gt 0 ]; then
    echo -e "| ${RED}${#failed[@]} failed scenario(s): ${failed[*]}${NOCOLOR}"
    exit 1
fi
exit 0
