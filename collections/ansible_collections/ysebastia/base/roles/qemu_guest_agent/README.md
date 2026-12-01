# qemu_guest_agent

Configure Qemu guest agent

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [enable_base_qemu_guest_agent](#enable_base_qemu_guest_agent)
  - [qemu_guest_agent_growpart](#qemu_guest_agent_growpart)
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

### enable_base_qemu_guest_agent

#### Default value

```YAML
enable_base_qemu_guest_agent: false
```

### qemu_guest_agent_growpart

#### Default value

```YAML
qemu_guest_agent_growpart: true
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
