# repos_slack

Configure Slack repository with package signature check

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [enable_repositories_slack](#enable_repositories_slack)
  - [slack_baseurl](#slack_baseurl)
  - [slack_key_fingerprint](#slack_key_fingerprint)
  - [slack_key_url](#slack_key_url)
  - [slack_supported_os](#slack_supported_os)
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

### enable_repositories_slack

#### Default value

```YAML
enable_repositories_slack: false
```

### slack_baseurl

#### Default value

```YAML
slack_baseurl: https://packagecloud.io/slacktechnologies/slack/fedora/21/x86_64
```

### slack_key_fingerprint

#### Default value

```YAML
slack_key_fingerprint: 60E84ED21B4DB0D4F69D3BB12853479C5FE4F798
```

### slack_key_url

#### Default value

```YAML
slack_key_url: https://slack.com/gpg/slack_pubkey_20260921.gpg
```

### slack_supported_os

#### Default value

```YAML
slack_supported_os: [redhat]
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
