# Ph-Alert-API

An open-source Ruby on Rails API that provides **real-time disaster and emergency alerts** across the Philippines.  
It aims to make typhoon, flood, earthquake, and other hazard data more **accessible for developers**, **community responders**, and **citizens**.

---

## Overview

The Philippines is one of the most disaster-prone countries in the world.  
Despite having official agencies like PAGASA and PHIVOLCS, most alert data is difficult to access programmatically.

As an active volunteer and advocate for public service, I’ve often seen how hard it is for communities and local responders to quickly access reliable information about ongoing hazards.  
During emergencies, people usually rely on scattered social media updates or delayed announcements, which can cause confusion and slow response times.  

This API aims to bridge that gap by making verified, real-time disaster and emergency data accessible through a simple API.  
Developers, local government units, and community projects can integrate it into their apps, dashboards, or SMS alert systems to spread critical information faster and more efficiently.

---

## Features (planned)

- Fetch current alerts (typhoon, flood, earthquake, volcanic, etc.)
- Filter alerts by **region**, **province**, or **severity**
- Access data on **regions, provinces, and barangays**
- Simple **REST API endpoints** returning JSON
- **Community event endpoints** (relief ops, evacuations, etc.)

---

## 🧩 API Endpoints (Planned)

| Endpoint | Method | Description |
|-----------|---------|-------------|
| `/alerts` | GET | List all current alerts |
| `/alerts/:id` | GET | Show details for a specific alert |
| `/alerts?region=Central Visayas` | GET | Filter alerts by region |
| `/events` | GET | List community events (relief drives, evacuations, etc.) |
| `/regions` | GET | List supported regions and provinces |

---

## 🛠️ Tech Stack

- **Ruby on Rails 8+ (API-only)**
- **PostgreSQL** 
- **Redis + Sidekiq** (planned)
- **ActiveModel Serializers** 
- **RSpec** 

---

## Contributing

Contributions are welcome!  
You can help by:
- Improving alert data coverage  
- Adding regions or event types  
- Writing tests or documentation  
- Reporting issues

### Steps
1. Fork this repository  
2. Create a new branch (`git checkout -b feature/new-feature`)  
3. Commit your changes (`git commit -m 'Add new feature'`)  
4. Push to your branch (`git push origin feature/new-feature`)  
5. Create a **Pull Request**

---

## Setup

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
