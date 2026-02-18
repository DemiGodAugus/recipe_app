# Project Codex Instructions

## Stack
- Rails (SQLite), Hotwire, Tailwind
- Testing: (Minitest unless this repo changes it)

## Do / Don’t
- Follow Rails conventions.
- Keep controllers small; extract services/queries when needed.
- Write tests for new behavior.
- Do not read or print secrets:
  - .env, .env.*
  - config/master.key
  - config/credentials.yml.enc
  - .kamal/secrets
  - storage/*.sqlite3
