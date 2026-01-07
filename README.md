# newsora
NewsOra 🗞️

A modern Flutter news application built using RSS feeds, focused on real-time global news, clean UI, and reliability.
No paid APIs. No fake “live” claims. Just solid engineering.

Features
Core

🌍 Country-based news feeds (US, India, World)

🗂 Category-wise feeds (General, Technology, etc.)

🖼 Article images on feed

Supports <media:thumbnail>

Supports <media:content>

📄 Article detail page with image, title, source, publish date

🔄 Pull-to-refresh

User & App State

🔐 Email & password authentication (local – SharedPreferences)

♻️ Persistent login (auto-login after app restart)

🌗 Light / Dark theme toggle

🔖 Bookmark articles

📶 Offline reading (cached articles)

Architecture

Clean separation of:

Models

Services

Providers

UI

RSS parsing with safe XML handling (no crashes on malformed feeds)

Provider-based state management

Tech Stack

Flutter (Dart)

Provider – state management

http – RSS fetching

xml / webfeed – RSS parsing

shared_preferences – auth + theme persistence

cached_network_image – efficient image loading
