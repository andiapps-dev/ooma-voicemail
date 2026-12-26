---
slug: ooma-voicemail
order: 40
name: "Ooma Voicemail Checker"
title: "Ooma voicemail notifications by email or push | andiApps"
description: "Get notified of new Ooma voicemails by email, Discord, ntfy or 100+ services, with the MP3 attached. A free self-hosted daemon, no plan upgrade needed."
heading: "Ooma voicemail notifications, with the MP3 attached"
lead: "A small self-hosted daemon that signs in to your Ooma account, downloads new voicemails and tells you as soon as it finds one."
card: "A daemon that logs into your Ooma account, downloads new voicemails as MP3s and notifies you the moment one arrives, over email, Discord, ntfy or 100+ services via Apprise. One static binary, no Python."
kind: "Notifications"
color: green
tags: ["Ooma", "Go", "Docker", "Apprise", "Self-Hosted"]
command: "docker pull ghcr.io/andiapps-dev/ooma-voicemail"
os: "Linux"
category: UtilitiesApplication
docker: true
---
## Why it exists

Ooma's own [voicemail notifications](https://www.ooma.com/home-phone-service/resources/features/voicemail-notifications/) need the Premier plan. On the Basic plan you have to open the app or web portal to find out you have a message. This checks for you.

## What it does

- Checks on an interval you set (every 15 minutes by default) and downloads voicemails it has not seen.
- Notifies through [Apprise URLs](https://github.com/caronc/apprise/wiki): email, Discord, Telegram, ntfy, Pushover, Matrix and many more, with the MP3 attached.
- One static binary or a small Docker image. No Python and no database.

## Install with Docker Compose

```
git clone https://github.com/andiapps-dev/ooma-voicemail.git
cd ooma-voicemail
cp .env.example .env
# edit .env: set OOMA_USER, OOMA_PASS and APPRISE_URLS
docker compose up -d
```

MP3s are saved in `./data`.

## Before you rely on it

Ooma has no public voicemail API, so this reads the web portal's pages. It was last verified working in December 2025, and a change to Ooma's site can break it. If it stops finding messages, please [open an issue](https://github.com/andiapps-dev/ooma-voicemail/issues).

Not affiliated with, endorsed by or sponsored by Ooma, Inc. It uses your own credentials on your own account, but automated access may still fall outside Ooma's Terms of Service. Use at your own discretion.

Free and open source under the MIT license.
