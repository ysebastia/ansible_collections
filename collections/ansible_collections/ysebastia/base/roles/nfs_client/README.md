# nfs_client

Configure NFS client mounts, their directories and NFSv4 UID mapping users

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [enable_base_nfs_client](#enable_base_nfs_client)
  - [nfs_client_directory](#nfs_client_directory)
  - [nfs_client_mount](#nfs_client_mount)
  - [nfs_client_mount_opts](#nfs_client_mount_opts)
  - [nfs_client_mount_state](#nfs_client_mount_state)
  - [nfs_client_usermap](#nfs_client_usermap)
- [Dependencies](#dependencies)
- [License](#license)
- [Author](#author)

---

## Requirements

- Minimum Ansible version: `2.2`

## Default Variables

### ansible_action

#### Default value

```YAML
ansible_action: converge
```

### enable_base_nfs_client

#### Default value

```YAML
enable_base_nfs_client: false
```

### nfs_client_directory

#### Default value

```YAML
nfs_client_directory: []
```

### nfs_client_mount

#### Default value

```YAML
nfs_client_mount: []
```

### nfs_client_mount_opts

#### Default value

```YAML
nfs_client_mount_opts: 
  _netdev,rw,nfsvers=4,async,nofail,x-systemd.mount-timeout=30s,x-systemd.after=network-online.target
```

### nfs_client_mount_state

#### Default value

```YAML
nfs_client_mount_state: mounted
```

### nfs_client_usermap

#### Default value

```YAML
nfs_client_usermap: []
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
