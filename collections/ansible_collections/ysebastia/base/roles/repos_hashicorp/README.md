# repos_hashicorp

Configure Hashicorp repository

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [enable_repositories_hashicorp](#enable_repositories_hashicorp)
  - [hashicorp_key_fingerprints](#hashicorp_key_fingerprints)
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

### enable_repositories_hashicorp

#### Default value

```YAML
enable_repositories_hashicorp: false
```

### hashicorp_key_fingerprints

#### Default value

```YAML
hashicorp_key_fingerprints:
  - D55C0D1AC78A8D8126CB631CFC9CA96ACA026560
  - 798AEC654E5C15428C8E42EEAA16FCBCA621E701
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
