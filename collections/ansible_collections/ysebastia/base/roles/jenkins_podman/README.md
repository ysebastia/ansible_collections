# jenkins_podman

Configure podman agent

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [enable_jenkins_podman](#enable_jenkins_podman)
  - [jenkins_podman_no_proxy](#jenkins_podman_no_proxy)
  - [jenkins_podman_proxy](#jenkins_podman_proxy)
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

### enable_jenkins_podman

#### Default value

```YAML
enable_jenkins_podman: false
```

### jenkins_podman_no_proxy

#### Default value

```YAML
jenkins_podman_no_proxy: localhost,127.0.0.1
```

### jenkins_podman_proxy

#### Default value

```YAML
jenkins_podman_proxy: ''
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
