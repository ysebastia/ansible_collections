# apcupsd

Install and configure apcupsd for a USB-attached APC UPS, with metrics for node_exporter

## Table of contents

- [Requirements](#requirements)
- [Default Variables](#default-variables)
  - [ansible_action](#ansible_action)
  - [apcupsd_batterylevel](#apcupsd_batterylevel)
  - [apcupsd_device](#apcupsd_device)
  - [apcupsd_exporter](#apcupsd_exporter)
  - [apcupsd_exporter_interval](#apcupsd_exporter_interval)
  - [apcupsd_exporter_script](#apcupsd_exporter_script)
  - [apcupsd_exporter_textfile_dir](#apcupsd_exporter_textfile_dir)
  - [apcupsd_minutes](#apcupsd_minutes)
  - [apcupsd_netserver](#apcupsd_netserver)
  - [apcupsd_nisport](#apcupsd_nisport)
  - [apcupsd_onbatterydelay](#apcupsd_onbatterydelay)
  - [apcupsd_timeout](#apcupsd_timeout)
  - [apcupsd_upscable](#apcupsd_upscable)
  - [apcupsd_upstype](#apcupsd_upstype)
  - [enable_base_apcupsd](#enable_base_apcupsd)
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

### apcupsd_batterylevel

#### Default value

```YAML
apcupsd_batterylevel: 5
```

### apcupsd_device

#### Default value

```YAML
apcupsd_device: ''
```

### apcupsd_exporter

#### Default value

```YAML
apcupsd_exporter: true
```

### apcupsd_exporter_interval

#### Default value

```YAML
apcupsd_exporter_interval: 30
```

### apcupsd_exporter_script

#### Default value

```YAML
apcupsd_exporter_script: /usr/local/bin/apcupsd_to_prom.py
```

### apcupsd_exporter_textfile_dir

#### Default value

```YAML
apcupsd_exporter_textfile_dir: /var/lib/node_exporter/textfile_collector
```

### apcupsd_minutes

#### Default value

```YAML
apcupsd_minutes: 3
```

### apcupsd_netserver

#### Default value

```YAML
apcupsd_netserver: true
```

### apcupsd_nisport

#### Default value

```YAML
apcupsd_nisport: 3551
```

### apcupsd_onbatterydelay

#### Default value

```YAML
apcupsd_onbatterydelay: 6
```

### apcupsd_timeout

#### Default value

```YAML
apcupsd_timeout: 0
```

### apcupsd_upscable

#### Default value

```YAML
apcupsd_upscable: usb
```

### apcupsd_upstype

#### Default value

```YAML
apcupsd_upstype: usb
```

### enable_base_apcupsd

#### Default value

```YAML
enable_base_apcupsd: false
```

## Dependencies

None.

## License

GPL-3.0-only

## Author

Yannick Sebastia
