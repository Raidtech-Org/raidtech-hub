# ⚡ RAIDTECH HUB

### Your self-hosted services, unified.

<p align="center">
  <img src="public/img/icon.png" width="110" alt="Raidtech Hub">
</p>

<p align="center">
  <strong>One interface. One ecosystem. Full control.</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/RAIDTECH-HUB-8B5CF6?style=for-the-badge">
  <img src="https://img.shields.io/badge/SELF--HOSTED-YES-22C55E?style=for-the-badge">
  <img src="https://img.shields.io/badge/DOCKER-SUPPORTED-2496ED?style=for-the-badge&logo=docker&logoColor=white">
  <img src="https://img.shields.io/badge/LICENSE-MIT-green?style=for-the-badge">
</p>

<img width="1852" height="1034" alt="image" src="https://github.com/user-attachments/assets/c3fa445c-9b5a-4a73-a997-02b817b19e4c" />

---

## 🚀 About

**Raidtech Hub** is a customized self-hosted dashboard developed as part of the Raidtech ecosystem.

It provides a centralized interface to access services, manage applications and monitor infrastructure, while bringing the Raidtech project roadmap directly into the Hub.

Built around simplicity, customization and control, Raidtech Hub brings together essential tools for managing a self-hosted environment.

## ✨ Features

| Feature | Description |
|---|---|
| 🏠 Dashboard | Centralized access to services |
| ⚙️ Administration | Manage and configure applications |
| 📊 Monitoring | Uptime Kuma integration |
| 🔄 Synchronization | Synchronize managed monitors with the public status page |
| 🔐 Authentication | Authentik integration through OpenID Connect |
| 🧭 Roadmap | Browse public project updates, upcoming features and released changes |
| 💬 Community feedback | Vote on feedback items and react to roadmap entries |
| 🔔 Release notifications | Get an in-app indicator when new roadmap items are released |
| 🖼️ Image viewer | Open roadmap images in an enlarged viewer |
| 🎨 Custom UI | Personalized interface, styles and visual components |
| 🧩 Integrations | Connected services within the Raidtech ecosystem |

## 🔗 Integrations

### Uptime Kuma

Raidtech Hub integrates directly with Uptime Kuma through Socket.IO.

Implemented capabilities:

- Create monitoring instances for managed services.
- Update existing monitor names and URLs.
- Remove monitors managed by Raidtech Hub.
- Synchronize monitors with the Raidtech public status page.
- Preserve existing status page groups and monitor memberships.
- Reuse existing monitors when possible.

### Authentik

Authentication is handled through OpenID Connect (OIDC), using `openid-client`.

The integration provides centralized authentication through an Authentik identity provider.

### Raidtech Roadmap

The Hub displays public roadmap entries from the Raidtech ecosystem through the [Raidtech Roadmap](https://roadmap.raidtech.xyz/).

Implemented capabilities:

- Browse public entries by status: Released, Feedback Status and Upcoming.
- Open an entry to view its details, tags, dates and content.
- Vote on entries in the Feedback Status category.
- React to other roadmap entries with predefined reactions.
- See reaction counts and the current user's interaction state.
- Display a notification indicator when new entries are released.
- Enlarge roadmap images in an integrated image viewer.
- Retrieve roadmap data through a Hub API proxy with short-lived caching.

Roadmap voting and reactions are available without requiring a Hub account. The Hub proxy applies origin validation, rate limits and cooldowns to write actions.

## 🛠️ Technology Stack

| Component | Technology |
|---|---|
| Runtime | Node.js 26 |
| Frontend build | Vite 5 |
| Backend | Express 5 |
| Authentication | OpenID Connect |
| Monitoring communication | Socket.IO Client |
| HTTP security | Helmet |
| Session management | Express Session |
| Deployment | Docker |
| Version control | Git / GitHub |

## 🏗️ Architecture

```text
                   USER
                     |
                     v
             +---------------+
             |  RAIDTECH HUB |
             |               |
             |  Dashboard    |
             |  Backend API  |
             |  Roadmap UI   |
             +-------+-------+
                     |
       +-------------+-------------+
       |             |             |
       v             v             v
 +-----------+ +-----------+ +----------------+
 | Authentik  | | Uptime    | | Raidtech       |
 | OIDC      | | Kuma      | | Roadmap API    |
 +-----------+ +-----+-----+ +----------------+
                     |
                     v
             +---------------+
             | Raidtech      |
             | Status Page   |
             +---------------+
```

## 📦 Installation

### Requirements

- Docker
- Git
- An Authentik instance for OIDC authentication
- An Uptime Kuma instance for monitoring integration

### Clone the repository

```bash
git clone https://github.com/raidoudou/raidtech-hub.git
cd raidtech-hub
```

### Build the custom Docker image

```bash
docker build -t raidtech-hub:latest .
```

### Prepare the configuration

Create the persistent configuration directory:

```bash
mkdir -p config
```

The default configuration is provided in `public/config/config.json`.

At startup, `entrypoint.sh` copies the default configuration into the application directory without overwriting files that already exist.

### Configure environment variables

Create a local `.env` file containing the required settings:

```dotenv
OIDC_ISSUER=
OIDC_CLIENT_ID=
OIDC_CLIENT_SECRET=
OIDC_REDIRECT_URI=
SESSION_SECRET=

KUMA_URL=
KUMA_USERNAME=
KUMA_PASSWORD=
```

Fill in the values for your own environment.

**Never commit this file or share its contents.**

### Run the container

```bash
docker run -d \
  --name raidtech-hub \
  --restart unless-stopped \
  -p 4173:4173 \
  -v "$(pwd)/config:/app/dist/config" \
  --env-file .env \
  raidtech-hub:latest
```

The application listens on port **4173**.

## 🔐 Configuration Reference

### Authentication

| Variable | Description |
|---|---|
| `OIDC_ISSUER` | Authentik OpenID Connect issuer URL |
| `OIDC_CLIENT_ID` | OIDC application client ID |
| `OIDC_CLIENT_SECRET` | OIDC client secret |
| `OIDC_REDIRECT_URI` | Authentication callback URL |
| `SESSION_SECRET` | Express session signing secret |

All five variables are required for OIDC initialization.

### Uptime Kuma

| Variable | Description |
|---|---|
| `KUMA_URL` | Uptime Kuma instance URL |
| `KUMA_USERNAME` | Uptime Kuma username |
| `KUMA_PASSWORD` | Uptime Kuma password |

The monitoring integration requires these three variables.

### Configuration files

The application reads its configuration from:

```text
/app/dist/config/config.json
```

The Docker image provides a default configuration through:

```text
public/config/config.json
```

For persistent configuration, mount a host directory at `/app/dist/config`.

## 🐳 Docker Details

The custom Docker image:

1. Uses Node.js 26 Alpine.
2. Installs dependencies with `npm ci`.
3. Builds the frontend with Vite.
4. Initializes the configuration directory.
5. Starts the Express backend.

The container exposes port `4173`.

### Health check

The Docker image includes a health check against:

```text
http://127.0.0.1:4173/api/health
```

## 💾 Backup & Version Control

Raidtech Hub is developed in the open and its source code is available in this public GitHub repository.

**Repository:** [raidoudou/raidtech-hub](https://github.com/raidoudou/raidtech-hub)

Git is used to track changes and preserve the development history.

Sensitive configuration, environment files and local runtime data are excluded through `.gitignore`.

## 📄 License

Raidtech Hub is distributed under the [MIT License](LICENSE).

## 🧭 Project Vision

Raidtech Hub is part of the wider **Raidtech ecosystem**.

The objective is to create a unified environment for accessing, managing and monitoring self-hosted applications.

A centralized experience, designed around infrastructure ownership and flexibility.

---

<p align="center">
  <strong>RAIDTECH</strong>
  <br>
  <sub>Built for self-hosting. Designed for control.</sub>
</p>
