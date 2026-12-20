# develop_python

Python tools installed with pipx

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [develop_python_all_apps](#develop_python_all_apps)
  - [develop_python_el9](#develop_python_el9)
  - [develop_python_interpreter](#develop_python_interpreter)
  - [develop_python_packages](#develop_python_packages)
  - [develop_python_pipx_apps](#develop_python_pipx_apps)
  - [develop_python_pipx_apps_extra](#develop_python_pipx_apps_extra)
  - [develop_python_pipx_bin](#develop_python_pipx_bin)
  - [develop_python_pipx_python](#develop_python_pipx_python)
  - [develop_python_pipx_state](#develop_python_pipx_state)
  - [develop_python_pipx_user](#develop_python_pipx_user)
  - [develop_python_pipx_venv](#develop_python_pipx_venv)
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

### develop_python_el9

#### Default value

```YAML
develop_python_el9: "{{ ansible_facts.os_family == 'RedHat' and ansible_facts.distribution_major_version
  == '9' }}"
```

### develop_python_interpreter

#### Default value

```YAML
develop_python_interpreter: >-
  {{ develop_python_pipx_python
     or ('/usr/bin/python3.12' if develop_python_el9 | bool else '/usr/bin/python3')
  }}
```

### develop_python_packages

#### Default value

```YAML
develop_python_packages: >-
  {{ ['python3-packaging']
     + (['python3.12', 'python3.12-pip'] if develop_python_el9 | bool
        else (['python3-venv'] if ansible_facts.os_family == 'Debian' else ['python3',
  'python3-pip'])) }}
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
develop_python_pipx_bin: '{{ develop_python_pipx_venv }}/bin/pipx'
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

### develop_python_pipx_venv

#### Default value

```YAML
develop_python_pipx_venv: ~/.local/share/pipx-venv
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
