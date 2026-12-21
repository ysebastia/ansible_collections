# repos_cuda

Configure NVIDIA CUDA repository (NVIDIA driver)

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [cuda_baseurl](#cuda_baseurl)
  - [cuda_keys](#cuda_keys)
  - [cuda_supported_os](#cuda_supported_os)
  - [enable_repositories_cuda](#enable_repositories_cuda)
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

### cuda_baseurl

#### Default value

```YAML
cuda_baseurl: https://developer.download.nvidia.com/compute/cuda/repos/rhel{{ 
  ansible_facts.distribution_major_version }}/x86_64
```

### cuda_keys

#### Default value

```YAML
cuda_keys:
  '9':
    id: D42D0685
    fingerprint: 610C7B14E068A878070DA4E99CD0A493D42D0685
  '10':
    id: CDF6BA43
    fingerprint: 327FC5D76A76DC2099AEF71F7ABC4241CDF6BA43
```

### cuda_supported_os

#### Default value

```YAML
cuda_supported_os: [redhat]
```

### enable_repositories_cuda

#### Default value

```YAML
enable_repositories_cuda: false
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
