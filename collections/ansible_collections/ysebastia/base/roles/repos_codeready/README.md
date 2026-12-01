# repos_codeready

Configure CodeReady repository

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [codeready_repository](#codeready_repository)
  - [codeready_supported_os](#codeready_supported_os)
  - [enable_repositories_codeready](#enable_repositories_codeready)
- [Dependencies](#dependencies)
- [License](#license)
- [Author](#author)

---

## Requirements

- Minimum Ansible version: `2.1`

## Default Variables

### ansible_action

#### Default value

```YAML
ansible_action: converge
```

### codeready_repository

#### Default value

```YAML
codeready_repository: codeready-builder-for-rhel-{{ 
  ansible_facts.distribution_major_version }}-x86_64-rpms
```

### codeready_supported_os

#### Default value

```YAML
codeready_supported_os: [redhat]
```

### enable_repositories_codeready

#### Default value

```YAML
enable_repositories_codeready: false
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
