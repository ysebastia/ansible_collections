# kdump

Enable or remove kdump (crash kernel memory reservation included)

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [enable_base_kdump](#enable_base_kdump)
  - [kdump_enabled](#kdump_enabled)
  - [kdump_packages](#kdump_packages)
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

### enable_base_kdump

#### Default value

```YAML
enable_base_kdump: false
```

### kdump_enabled

#### Default value

```YAML
kdump_enabled: true
```

### kdump_packages

#### Default value

```YAML
kdump_packages: "{{ ['kdump-utils', 'kexec-tools'] if ansible_facts.distribution_major_version
  | int >= 10 else ['kexec-tools'] }}"
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
