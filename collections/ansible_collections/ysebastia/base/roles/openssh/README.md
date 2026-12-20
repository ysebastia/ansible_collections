# openssh

Configure OpenSSH

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [openssh_config](#openssh_config)
  - [openssh_config_base](#openssh_config_base)
  - [openssh_config_legacy_keys](#openssh_config_legacy_keys)
  - [openssh_config_overrides](#openssh_config_overrides)
  - [openssh_dropin](#openssh_dropin)
  - [openssh_password_authentification](#openssh_password_authentification)
  - [openssh_permit_root_login](#openssh_permit_root_login)
  - [openssh_service](#openssh_service)
- [Discovered Tags](#discovered-tags)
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

### openssh_config

#### Default value

```YAML
openssh_config: '{{ openssh_config_base | combine(openssh_config_overrides) }}'
```

### openssh_config_base

#### Default value

```YAML
openssh_config_base:
  AllowTcpForwarding: no
  GSSAPIAuthentication: no
  KbdInteractiveAuthentication: no
  ListenAddress: 0.0.0.0
  PasswordAuthentication: '{{ openssh_password_authentification }}'
  PermitRootLogin: '{{ openssh_permit_root_login }}'
  PermitUserEnvironment: no
  PrintLastLog: yes
  StrictModes: yes
  UseDNS: no
  X11Forwarding: no
```

### openssh_config_legacy_keys

#### Default value

```YAML
openssh_config_legacy_keys:
  - ChallengeResponseAuthentication
  - Ciphers
```

### openssh_config_overrides

#### Default value

```YAML
openssh_config_overrides: {}
```

### openssh_dropin

#### Default value

```YAML
openssh_dropin: /etc/ssh/sshd_config.d/01-ansible.conf
```

### openssh_password_authentification

#### Default value

```YAML
openssh_password_authentification: yes
```

### openssh_permit_root_login

#### Default value

```YAML
openssh_permit_root_login: prohibit-password
```

### openssh_service

#### Default value

```YAML
openssh_service: sshd
```

## Discovered Tags

**_security_**

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
