# dnf_automatic

Install and configure dnf-automatic

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [dnf_automatic_apply_updates](#dnf_automatic_apply_updates)
  - [dnf_automatic_download_updates](#dnf_automatic_download_updates)
  - [dnf_automatic_email_from](#dnf_automatic_email_from)
  - [dnf_automatic_email_host](#dnf_automatic_email_host)
  - [dnf_automatic_email_to](#dnf_automatic_email_to)
  - [dnf_automatic_emit_via](#dnf_automatic_emit_via)
  - [dnf_automatic_reboot](#dnf_automatic_reboot)
  - [dnf_automatic_upgrade_type](#dnf_automatic_upgrade_type)
  - [enable_base_dnf_automatic](#enable_base_dnf_automatic)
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

### dnf_automatic_apply_updates

#### Default value

```YAML
dnf_automatic_apply_updates: true
```

### dnf_automatic_download_updates

#### Default value

```YAML
dnf_automatic_download_updates: true
```

### dnf_automatic_email_from

#### Default value

```YAML
dnf_automatic_email_from: root@{{ ansible_facts.fqdn }}
```

### dnf_automatic_email_host

#### Default value

```YAML
dnf_automatic_email_host: localhost
```

### dnf_automatic_email_to

#### Default value

```YAML
dnf_automatic_email_to: root
```

### dnf_automatic_emit_via

#### Default value

```YAML
dnf_automatic_emit_via: email
```

### dnf_automatic_reboot

#### Default value

```YAML
dnf_automatic_reboot: never
```

### dnf_automatic_upgrade_type

#### Default value

```YAML
dnf_automatic_upgrade_type: security
```

### enable_base_dnf_automatic

#### Default value

```YAML
enable_base_dnf_automatic: false
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
