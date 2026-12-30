#!/bin/bash
set -e
NOCOLOR='\033[0m'
GREEN='\033[0;32m'
RED='\033[0;31m'
export DEFAULT_LOCAL_TMP=/tmp/jenkins/
export PIPX_DEFAULT_PYTHON=/usr/bin/python3.12
export PATH=$HOME/.local/bin:$PATH

# Collections of the scenarios: a directory dedicated to this repository, kept
# from one run to the next, so running the script on a workstation never touches
# ~/.ansible/collections (and its symlinks to local collections).
# The collections under test (collections/ of this repository) come after it.
REPO_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
MOLECULE_COLLECTIONS="${XDG_CACHE_HOME:-$HOME/.cache}/molecule-collections/ysebastia.base"
export ANSIBLE_COLLECTIONS_PATH="${MOLECULE_COLLECTIONS}:${REPO_ROOT}/collections"
mkdir -p "${MOLECULE_COLLECTIONS}"

env
pipx install ansible-core==2.21.6
pipx install ansible-lint==26.6.0
pipx install molecule==26.11.0
pipx inject molecule molecule-plugins[podman]==26.11.0
# Without --force, collections already present at the requested version do not
# call Galaxy (HTTP 503 on 29 and 30 Dec. 2026); only a changed version does.
# A failed install stops the script (find -exec used to hide it).
ansible-galaxy collection install -r "${REPO_ROOT}/collections/ansible_collections/ysebastia/base/requirements.yml" \
    --collections-path "${MOLECULE_COLLECTIONS}"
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
