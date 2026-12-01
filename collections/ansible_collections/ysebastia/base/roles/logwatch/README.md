# logwatch

Configure Logwatch

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [enable_base_logwatch](#enable_base_logwatch)
  - [logwatch_detail](#logwatch_detail)
  - [logwatch_frequency](#logwatch_frequency)
  - [logwatch_mailfrom](#logwatch_mailfrom)
  - [logwatch_mailto](#logwatch_mailto)
  - [logwatch_range](#logwatch_range)
  - [logwatch_service_to_remove](#logwatch_service_to_remove)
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

### enable_base_logwatch

#### Default value

```YAML
enable_base_logwatch: true
```

### logwatch_detail

#### Default value

```YAML
logwatch_detail: Low
```

### logwatch_frequency

#### Default value

```YAML
logwatch_frequency: daily
```

### logwatch_mailfrom

#### Default value

```YAML
logwatch_mailfrom: Logwatch
```

### logwatch_mailto

#### Default value

```YAML
logwatch_mailto: root
```

### logwatch_range

#### Default value

```YAML
logwatch_range: "{{ 'between -7 days and -1 days' if logwatch_frequency == 'weekly'
  else 'yesterday' }}"
```

### logwatch_service_to_remove

#### Default value

```YAML
logwatch_service_to_remove: []
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
