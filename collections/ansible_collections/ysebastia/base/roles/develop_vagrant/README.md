# develop_vagrant

Configure Vagrant for KVM

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [develop_vagrant_redhat_crb_repository](#develop_vagrant_redhat_crb_repository)
  - [enable_develop_vagrant](#enable_develop_vagrant)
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

### develop_vagrant_redhat_crb_repository

#### Default value

```YAML
develop_vagrant_redhat_crb_repository: >-
  codeready-builder-for-rhel-{{ ansible_facts.distribution_major_version }}-{{ ansible_facts.architecture
  }}-rpms
```

### enable_develop_vagrant

#### Default value

```YAML
enable_develop_vagrant: false
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
