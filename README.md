# Projeto de Automação de Infraestrutura com Ansible e Docker

Este projeto demonstra a automação de provisionamento de servidores Linux, deploy de aplicações web containerizadas, rotinas de atualização de pacotes e monitoramento básico utilizando Ansible e Docker.

## Sumário

- [Funcionalidades](#funcionalidades)
- [Estrutura do Projeto](#estrutura-do-projeto)
- [Pré-requisitos](#pré-requisitos)
- [Como Usar](#como-usar)
- [Aplicação Demo](#aplicação-demo)
- [Monitoramento](#monitoramento)
- [Considerações Finais](#considerações-finais)

## Funcionalidades

- **Provisionamento Automático de Servidores Linux**: Instalação do Docker e suas dependências em servidores Linux.
- **Deploy Automatizado de Aplicação Web Containerizada**: Deploy de uma aplicação Flask/Python dentro de um container Docker.
- **Rotina de Atualização Periódica**: Playbooks Ansible para manter os pacotes do sistema atualizados.
- **Monitoramento Básico**: Script Bash executado via Ansible para coletar informações básicas do sistema e dos containers Docker.

## Estrutura do Projeto

```
infra-automation/
├── ansible/
│   ├── ansible.cfg
│   ├── inventory/
│   │   └── hosts
│   ├── playbooks/
│   │   └── main.yml
│   └── roles/
│       ├── app_deploy/
│       │   ├── tasks/
│       │   │   └── main.yml
│       │   └── files/
│       ├── common/
│       │   └── tasks/
│       │       └── main.yml
│       └── docker/
│           └── tasks/
│               └── main.yml
├── app/
│   └── flask_app/
│       ├── app.py
│       ├── Dockerfile
│       └── requirements.txt
├── scripts/
│   └── monitor.sh
└── README.md
└── todo.md
```

## Pré-requisitos

Para executar este projeto, você precisará ter o seguinte instalado em sua máquina local (máquina de controle Ansible):

- **Git**: Para clonar o repositório.
- **Ansible**: Versão 2.10 ou superior.
- **Python 3** e **pip**: Para as dependências do Ansible e módulos Python.
- **Docker** e **Docker Compose**: Para construir e executar a aplicação demo localmente (opcional, para testes).

## Como Usar

### 1. Clonar o Repositório

```bash
git clone https://github.com/seu-usuario/infra-automation.git
cd infra-automation
```

### 2. Configurar o Ambiente Ansible

É altamente recomendável usar um ambiente virtual Python para o Ansible:

```bash
python3 -m venv ansible/venv
source ansible/venv/bin/activate
pip install ansible
ansible-galaxy collection install community.docker
```

### 3. Configurar o Inventário do Ansible

Edite o arquivo `ansible/inventory/hosts` para incluir os servidores que você deseja provisionar. Por padrão, ele está configurado para `localhost` para testes locais.

```ini
[webservers]
localhost ansible_connection=local ansible_python_interpreter=/usr/bin/python3

# Exemplo para servidores remotos:
# [servers]
# server1 ansible_host=your_server_ip_or_hostname
# server2 ansible_host=your_server_ip_or_hostname
```

### 4. Executar o Playbook Principal

Este playbook irá provisionar o Docker, suas dependências e deployar a aplicação Flask.

```bash
ansible-playbook -i ansible/inventory/hosts ansible/playbooks/main.yml
```

## Aplicação Demo

A aplicação demo é um simples aplicativo Flask/Python containerizado. Após o deploy bem-sucedido, ele estará acessível na porta 80 do servidor provisionado (ou `localhost` se você estiver testando localmente).

- **`app/flask_app/app.py`**: O código-fonte da aplicação Flask.
- **`app/flask_app/Dockerfile`**: O Dockerfile para construir a imagem da aplicação.
- **`app/flask_app/requirements.txt`**: Dependências Python da aplicação.

## Monitoramento

O playbook `main.yml` inclui uma tarefa para executar o script `scripts/monitor.sh` no servidor remoto. Este script coleta informações básicas do sistema e dos containers Docker. A saída será exibida no console do Ansible.

## Considerações Finais

Este projeto serve como um ponto de partida para automação de infraestrutura com Ansible e Docker. Para ambientes de produção, considere:

- **Variáveis Ansible**: Utilizar arquivos de variáveis (`group_vars`, `host_vars`) para gerenciar configurações específicas de ambiente.
- **Vault Ansible**: Para proteger informações sensíveis como senhas e chaves.
- **CI/CD**: Integrar este projeto em um pipeline de CI/CD para automação contínua.
- **Testes mais robustos**: Implementar testes de integração e ponta a ponta para garantir a funcionalidade da aplicação e da infraestrutura.

---



