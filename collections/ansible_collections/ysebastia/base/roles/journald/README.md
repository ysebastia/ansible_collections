# journald

Configure systemd-journald storage

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [enable_base_journald](#enable_base_journald)
  - [journald_storage](#journald_storage)
  - [journald_system_max_use](#journald_system_max_use)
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

### enable_base_journald

#### Default value

```YAML
enable_base_journald: false
```

### journald_storage

#### Default value

```YAML
journald_storage: persistent
```

### journald_system_max_use

#### Default value

```YAML
journald_system_max_use: 500M
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
