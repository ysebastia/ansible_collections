# docker_service

Install Docker service

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [docker_service_containerd_snapshotter](#docker_service_containerd_snapshotter)
  - [enable_docker_service](#enable_docker_service)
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

### docker_service_containerd_snapshotter

#### Default value

```YAML
docker_service_containerd_snapshotter: false
```

### enable_docker_service

#### Default value

```YAML
enable_docker_service: true
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
