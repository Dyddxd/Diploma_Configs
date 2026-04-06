# Wazuh SIEM Infrastructure Description

## Deployment Architecture
The infrastructure is deployed in Yandex Cloud and consists of the following components:
1. Wazuh Server (Manager + Indexer + Dashboard).
2. Wazuh Agents.

All three virtual machines are located in the same shared network.

## Network Configuration
To ensure connection stability when linking agents to the server, static IP addresses were used in a dedicated subnet. This prevents connection drops when agent virtual machines are restarted (avoiding dynamic address changes).

## Event Collection and Processing
* Data Source: `auditd` is installed on agents to collect security events.
* Transportation: `Filebeat` is used for event delivery. It reads data and sends it to the OpenSearch index.
* Visualization: OpenSearch Dashboards is deployed on the Wazuh server, connected to the Wazuh index for event display.

## Testing
To verify the operation of rules and event collection, test scripts were deployed on agents, executed via the task scheduler (`cron`).

## System Requirements
Wazuh Server
* OS: Ubuntu 24.04
* RAM: 8 GB
* SSD: 50 GB
* CPU: 8 cores
* Internal IPv4: 10.129.0.13
* External IPv4: random from Yandex Cloud

Wazuh Agent 1
* OS: Ubuntu 24.04
* RAM: 4 GB
* SSD: 40 GB
* CPU: 2 cores
* Internal IPv4: 10.129.0.30
* External IPv4: random from Yandex Cloud

Wazuh Agent 2
* OS: Ubuntu 24.04
* RAM: 4 GB
* SSD: 40 GB
* CPU: 2 cores
* Internal IPv4: 10.129.0.23
* External IPv4: random from Yandex Cloud

## Access to Virtual Hosts
```
ssh -i ~/.ssh/id_<private key> username@<External IPv4>
```

## Access to Plugin Testing:
URL: `http://<External IPv4 of Wazuh Server>:5601/app/processTreeViewer`

## Plugin Frontend
![Working Plugin](plugin-frontend.png)
