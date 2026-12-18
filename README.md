# Pond Management System

A web application for aquaculture (shrimp/fish) farmers to manage ponds, record daily water quality and feeding, get alerts, and track production performance.

Course project for **Advanced Server Side Programming (ASP) Lab**, VIT-AP University.

## Problem Statement
Many small aquaculture farms record pond data on paper or in scattered notebooks. That makes it hard to spot water-quality problems early or to know a pond's real feed cost and profitability. This system puts all pond records in one place and turns them into alerts and reports.

## Pages
| # | Page | Purpose |
|---|------|---------|
| 1 | Login / Register | Authentication with owner and worker roles |
| 2 | Dashboard | All ponds at a glance, alerts (low DO, missed feeding) |
| 3 | Pond Details | Stocking info, water-quality logs, feed entries |
| 4 | Reports | Feed conversion ratio (FCR), cost per kg, growth trends |
| 5 | Admin / Settings | Manage ponds, workers and alert thresholds |

## Database Operations
- **Create:** register users, add ponds, log water quality, feed and harvests
- **Read:** dashboards, pond history, reports
- **Update:** edit pond details, alert thresholds, user roles
- **Delete:** remove ponds, incorrect log entries, workers

Draft schema: [`database/schema.sql`](database/schema.sql)

## Server-Side Concepts Applied (planned)
- Server-side routing and request handling
- Form handling and input validation
- Sessions, cookies and authentication
- Role-based access control
- Database connectivity and CRUD operations
- REST API endpoints
- Error handling

## Project Structure
```
pond-management-system/
├── pages/          # Page templates (placeholders for now)
├── css/            # Stylesheets
├── database/       # Schema and seed data
└── README.md
```

## Status
Proposal stage. Pages are placeholders and will be implemented step by step during the lab sessions.
