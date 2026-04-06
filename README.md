# Wazuh SIEM Infrastructure with ProcessTreeViewer Plugin

> Bachelor's thesis project — Security Information and Event Management (SIEM) system based on Wazuh with a custom OpenSearch Dashboards plugin for interactive process tree visualization.

## Overview

This repository contains the infrastructure configuration, deployment scripts, and test suite for a Wazuh-based SIEM system deployed on **Yandex Cloud**. The setup consists of a central Wazuh server and two monitored agents, integrated with OpenSearch for log storage and a custom **ProcessTreeViewer** plugin for security event analysis.

### Key Components

- **Wazuh Server** — Manager, Indexer, and OpenSearch Dashboards on a single node
- **Wazuh Agents (x2)** — Endpoint monitoring with `auditd`-based process event collection
- **OpenSearch + OpenSearch Dashboards** — Log indexing and visualization
- **Filebeat** — Event shipping from agents to OpenSearch
- **ProcessTreeViewer Plugin** — Custom OpenSearch Dashboards plugin for interactive process tree visualization

## Architecture

```
┌──────────────────────────────────────────────────────────┐
│                    Yandex Cloud                          │
│                                                          │
│  ┌───────────────┐    ┌───────────────┐                  │
│  │  Wazuh Agent1 │    │  Wazuh Agent2 │                  │
│  │  10.129.0.30  │    │  10.129.0.23  │                  │
│  │               │    │               │                  │
│  │  - auditd     │    │  - auditd     │                  │
│  │  - wazuh-agent│    │  - wazuh-agent│                  │
│  └──────┬────────┘    └──────┬────────┘                  │
│         │  port 1514 (TCP)   │                           │
│         └────────┬───────────┘                           │
│                  ▼                                       │
│  ┌───────────────────────────┐                           │
│  │      Wazuh Server         │                           │
│  │      10.129.0.13          │                           │
│  │                           │                           │
│  │  - Wazuh Manager          │                           │
│  │  - OpenSearch (:9200)     │                           │
│  │  - Filebeat               │                           │
│  │  - OpenSearch Dashboards  │                           │
│  │    (:5601)                │                           │
│  │    └─ ProcessTreeViewer   │                           │
│  └───────────────────────────┘                           │
└──────────────────────────────────────────────────────────┘
```

## System Requirements

| Component       | OS            | CPU  | RAM  | Disk |
|-----------------|---------------|------|------|------|
| Wazuh Server    | Ubuntu 24.04  | 8    | 8 GB | 50 GB|
| Wazuh Agent 1   | Ubuntu 24.04  | 2    | 4 GB | 40 GB|
| Wazuh Agent 2   | Ubuntu 24.04  | 2    | 4 GB | 40 GB|

## Repository Structure

```
.
├── wazuh-server/                         # Server-side configurations
│   ├── var-ossec-etc-ossec.conf          # Wazuh Manager main config
│   ├── wazuh-server-opensearch.yml       # OpenSearch configuration
│   ├── wazuh-server-opensearch.service   # OpenSearch systemd service
│   ├── wazuh-server-opensearch-dashboards.service  # Dashboards systemd service
│   ├── wazuh-server-filebeat.yml         # Filebeat pipeline config
│   ├── wazuh-server-filebeat.service     # Filebeat systemd service
│   ├── wazuh-server-local-rules.xml      # Custom Wazuh detection rules
│   ├── wazuh-server-preexec-opensearch.txt       # OpenSearch pre-setup script
│   ├── wazuh-server-install-plugin.sh    # Plugin installation script
│   └── wazuh-server-uninstall-plugin.sh  # Plugin uninstallation script
│
├── wazuh-agent1/                         # Agent 1 configurations
│   ├── var-ossec-etc-ossec.conf          # Wazuh Agent config
│   └── wazuh-agent1-auditd-rules.txt     # Auditd monitoring rules
│
├── wazuh-agent2/                         # Agent 2 configurations
│   ├── var-ossec-etc-ossec.conf          # Wazuh Agent config
│   └── wazuh-agent2-auditd-rules.txt     # Auditd monitoring rules
│
├── test-scripts/                         # Security event test scripts
│   ├── green-test-script.sh              # Safe system info collection
│   ├── yellow-test-script.sh             # Reconnaissance simulation
│   ├── red-test-script.sh                # Privilege escalation simulation
│   ├── process-tree-hierarchy-test.sh    # Deep process tree test
│   ├── process-branching-test.sh         # Wide branching test
│   ├── process-chain-test.sh             # Sequential chain test
│   ├── process-time-filter-test.sh       # Time-based filtering test
│   └── process-user-color-test.sh        # User color coding test
│
├── GENERAL_INFRASTRUCTURE_RUS.md             # Infrastructure documentation (RU)
├── GENERAL_INFRASTRUCTURE_ENG.md             # Infrastructure documentation (EN)
└── plugin-frontend.png                   # Plugin UI screenshot
```

## Data Flow

1. **Collection** — `auditd` on each agent captures process execution events (`execve` syscalls, file access, etc.)
2. **Transport** — Wazuh Agent sends events to Wazuh Manager (port 1514, TCP, AES-encrypted)
3. **Processing** — Wazuh Manager applies detection rules and forwards alerts
4. **Indexing** — Filebeat ships processed alerts to OpenSearch (port 9200, HTTPS)
5. **Visualization** — OpenSearch Dashboards with ProcessTreeViewer plugin renders interactive process trees

## Test Scripts

The `test-scripts/` directory contains scripts for validating the monitoring pipeline:

| Script              | Severity | Purpose                                    |
|---------------------|----------|--------------------------------------------|
| `green-test-script.sh`   | Low      | System info collection (uptime, disk, users) |
| `yellow-test-script.sh`  | Medium   | Reconnaissance simulation (passwd reads, netstat) |
| `red-test-script.sh`     | High     | Attack simulation (shadow read, /tmp exec, sudo) |
| `process-tree-*.sh`      | Info     | ProcessTreeViewer plugin functionality tests |

Scripts can be scheduled via `cron` for continuous testing:

```bash
# /etc/crontab example
*/5 * * * * root /path/to/test-scripts/green-test-script.sh
```

## Plugin Access

After deployment, the ProcessTreeViewer is available at:

```
http://<WAZUH_SERVER_EXTERNAL_IP>:5601/app/processTreeViewer
```

## Custom Detection Rules

Located in `wazuh-server/wazuh-server-local-rules.xml`:

- **Rule 100001** — SSH authentication failure alerts (from specific IPs)
- **Rule 100002** — Auditd process creation detection (`execve` syscall tracking)
- Compliance mappings: PCI DSS, GDPR

## References

- [Wazuh Documentation](https://documentation.wazuh.com/current/)
- [OpenSearch Documentation](https://docs.opensearch.org/latest/)
- [Yandex Cloud](https://cloud.yandex.com/)

## License

This project is part of a bachelor's thesis. Configuration files are provided for educational and reference purposes.
