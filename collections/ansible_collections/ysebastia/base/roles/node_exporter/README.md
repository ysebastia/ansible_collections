# node_exporter

Configure Node Exporter

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [enable_base_node_exporter](#enable_base_node_exporter)
  - [node_exporter_allowed_sources](#node_exporter_allowed_sources)
  - [node_exporter_basic_auth_users](#node_exporter_basic_auth_users)
  - [node_exporter_config_dir](#node_exporter_config_dir)
  - [node_exporter_textfile_directory](#node_exporter_textfile_directory)
  - [node_exporter_tls](#node_exporter_tls)
  - [node_exporter_tls_san](#node_exporter_tls_san)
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

### enable_base_node_exporter

#### Default value

```YAML
enable_base_node_exporter: true
```

### node_exporter_allowed_sources

#### Default value

```YAML
node_exporter_allowed_sources: []
```

### node_exporter_basic_auth_users

#### Default value

```YAML
node_exporter_basic_auth_users: {}
```

### node_exporter_config_dir

#### Default value

```YAML
node_exporter_config_dir: /etc/node_exporter
```

### node_exporter_textfile_directory

#### Default value

```YAML
node_exporter_textfile_directory: ''
```

### node_exporter_tls

#### Default value

```YAML
node_exporter_tls: false
```

### node_exporter_tls_san

#### Default value

```YAML
node_exporter_tls_san:
  - DNS:{{ inventory_hostname }}
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
