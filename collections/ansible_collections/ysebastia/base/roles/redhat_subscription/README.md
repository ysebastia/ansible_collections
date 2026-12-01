# redhat_subscription

Configure Red Hat Subscription

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [enable_repositories_redhat_subscription](#enable_repositories_redhat_subscription)
  - [redhat_force_register](#redhat_force_register)
  - [redhat_insights_disable_unregistered](#redhat_insights_disable_unregistered)
  - [redhat_pass](#redhat_pass)
  - [redhat_user](#redhat_user)
- [Dependencies](#dependencies)
- [License](#license)
- [Author](#author)

---

## Requirements

- Minimum Ansible version: `2.1`

## Default Variables

### enable_repositories_redhat_subscription

#### Default value

```YAML
enable_repositories_redhat_subscription: false
```

### redhat_force_register

#### Default value

```YAML
redhat_force_register: false
```

### redhat_insights_disable_unregistered

#### Default value

```YAML
redhat_insights_disable_unregistered: true
```

### redhat_pass

#### Default value

```YAML
redhat_pass:
```

### redhat_user

#### Default value

```YAML
redhat_user:
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
