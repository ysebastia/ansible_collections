# develop_python

Python tools installed with the distribution pipx

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [develop_python_all_apps](#develop_python_all_apps)
  - [develop_python_packages](#develop_python_packages)
  - [develop_python_pipx_apps](#develop_python_pipx_apps)
  - [develop_python_pipx_apps_extra](#develop_python_pipx_apps_extra)
  - [develop_python_pipx_bin](#develop_python_pipx_bin)
  - [develop_python_pipx_python](#develop_python_pipx_python)
  - [develop_python_pipx_state](#develop_python_pipx_state)
  - [develop_python_pipx_user](#develop_python_pipx_user)
  - [develop_python_supported](#develop_python_supported)
  - [enable_develop_python](#enable_develop_python)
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

### develop_python_all_apps

#### Default value

```YAML
develop_python_all_apps: '{{ develop_python_pipx_apps + develop_python_pipx_apps_extra
  }}'
```

### develop_python_packages

#### Default value

```YAML
develop_python_packages:
  - pipx
  - python3-packaging
```

### develop_python_pipx_apps

#### Default value

```YAML
develop_python_pipx_apps:
  - name: ansible-core
    inject:
      - ansible-doctor
    inject_apps: true
  - name: ansible-builder
  - name: ansible-lint
  - name: molecule
    inject:
      - molecule-plugins[podman]
  - name: yamllint
```

### develop_python_pipx_apps_extra

#### Default value

```YAML
develop_python_pipx_apps_extra: []
```

### develop_python_pipx_bin

#### Default value

```YAML
develop_python_pipx_bin: /usr/bin/pipx
```

### develop_python_pipx_python

#### Default value

```YAML
develop_python_pipx_python: ''
```

### develop_python_pipx_state

#### Default value

```YAML
develop_python_pipx_state: latest
```

### develop_python_pipx_user

#### Default value

```YAML
develop_python_pipx_user: "{{ ansible_user | default('root') }}"
```

### develop_python_supported

#### Default value

```YAML
develop_python_supported: "{{ not (ansible_facts.os_family == 'RedHat' and ansible_facts.distribution_major_version
  == '9') }}"
```

### enable_develop_python

#### Default value

```YAML
enable_develop_python: false
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
