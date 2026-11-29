# repos_docker_ce

Configure Docker-CE repository

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [docker_ce_key_fingerprint](#docker_ce_key_fingerprint)
  - [enable_repositories_docker_ce](#enable_repositories_docker_ce)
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

### docker_ce_key_fingerprint

#### Default value

```YAML
docker_ce_key_fingerprint: 060A61C51B558A7F742B77AAC52FEB6B621E9F35
```

### enable_repositories_docker_ce

#### Default value

```YAML
enable_repositories_docker_ce: false
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
