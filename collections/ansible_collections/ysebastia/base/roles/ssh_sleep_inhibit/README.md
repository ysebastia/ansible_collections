# ssh_sleep_inhibit

Block automatic system sleep while a remote (SSH) session is active

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [enable_base_ssh_sleep_inhibit](#enable_base_ssh_sleep_inhibit)
  - [ssh_sleep_inhibit_interval_sec](#ssh_sleep_inhibit_interval_sec)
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

### enable_base_ssh_sleep_inhibit

#### Default value

```YAML
enable_base_ssh_sleep_inhibit: false
```

### ssh_sleep_inhibit_interval_sec

#### Default value

```YAML
ssh_sleep_inhibit_interval_sec: 30
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
