# Ph-Alert-API

**Ph-Alert-API** is an open-source Ruby on Rails API that provides **real-time disaster and emergency alerts** across the Philippines.  
It aims to make typhoon, flood, earthquake, and other hazard data more **accessible for developers**, **community responders**, and **citizens**.

---

## Overview

The Philippines is one of the most disaster-prone countries in the world.  
Despite having official agencies like PAGASA and PHIVOLCS, most alert data is difficult to access programmatically.

**Ph-Alert-API** solves this by providing a **unified, developer-friendly API** for disaster and community alerts.  
It can be used by mobile apps, civic dashboards, NGOs, or anyone building tools for resilience and disaster response.

---

## Features

- Fetch current alerts (typhoon, flood, earthquake, volcanic, etc.)
- Filter alerts by **region**, **province**, or **severity**
- Access data on **regions, provinces, and barangays**
- Simple **REST API endpoints** returning JSON
- Optional **community event endpoints** (relief ops, evacuations, etc.)
- Built with **Ruby on Rails (API mode)** for clarity and extensibility
- Cache and background jobs ready for live data fetching (future update)

---

## API Endpoints (Planned)

| Endpoint | Method | Description |
|-----------|---------|-------------|
| `/alerts` | GET | List all current alerts |
| `/alerts/:id` | GET | Show details for a specific alert |
| `/alerts?region=Central Visayas` | GET | Filter alerts by region |
| `/events` | GET | List community events (relief drives, evacuations, etc.) |
| `/regions` | GET | List supported regions and provinces |

---

## Tech Stack

- **Ruby on Rails 8+ (API-only mode)**
- **PostgreSQL** 
- **Redis + Sidekiq** *(planned)* 
- **ActiveModel Serializers**
- **RSpec**

---

## 🤝 Contributing

Contributions are welcome!  
You can help by:
- Improving alert data coverage  
- Adding regions or event types  
- Writing tests or documentation  
- Reporting issues

### Steps
1. Fork this repository  
2. Create a new branch 
3. Commit your changes 
4. Push to your branch
5. Create a **Pull Request**

---

## 📦 Setup (Development)

```bash
# Clone the repo
git clone https://github.com/yourusername/Ph-Alert-API.git
cd Ph-Alert-API

# Install dependencies
bundle install

# Set up database
rails db:create db:migrate db:seed

# Run the server
rails s
