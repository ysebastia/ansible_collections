# kvm_manager

Configure virt-manager

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [enable_kvm_manager](#enable_kvm_manager)
  - [kvm_manager_flatpak_app](#kvm_manager_flatpak_app)
  - [kvm_manager_flatpak_remote](#kvm_manager_flatpak_remote)
  - [kvm_manager_flatpak_remote_url](#kvm_manager_flatpak_remote_url)
  - [kvm_manager_https_proxy](#kvm_manager_https_proxy)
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

### enable_kvm_manager

#### Default value

```YAML
enable_kvm_manager: false
```

### kvm_manager_flatpak_app

#### Default value

```YAML
kvm_manager_flatpak_app: org.virt_manager.virt-manager
```

### kvm_manager_flatpak_remote

#### Default value

```YAML
kvm_manager_flatpak_remote: flathub
```

### kvm_manager_flatpak_remote_url

#### Default value

```YAML
kvm_manager_flatpak_remote_url: https://dl.flathub.org/repo/flathub.flatpakrepo
```

### kvm_manager_https_proxy

#### Default value

```YAML
kvm_manager_https_proxy: ''
```

## Discovered Tags

**_molecule-notest_**

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
