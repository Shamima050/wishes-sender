
# WishesSender (v2.0)

**A Smart Special-Day Reminder and AI Wish Generation System**

WishesSender is a full-stack, database-driven web application designed to help individuals and businesses remember important occasions (birthdays, anniversaries, and cultural/religious festivals) and respond with personalized, AI-crafted messages[cite: 1]. 

> **Version 2.0 Release Note:** Version 1 (previously hosted locally via Docker) has expired and been upgraded to **Version 2.0**. The exact existing MySQL database schema, constraints, views, and seed data have been seamlessly migrated to a managed cloud database on **Aiven** via a live connection link without altering the underlying database structure, paired with live cloud deployments on **Vercel** (Frontend) and **Render** (Backend).

---

## Live Deployment & Demo Credentials

* **Live Application (Frontend):** [https://wishes-sender-resources.vercel.app](https://wishes-sender-resources.vercel.app)
* **Backend API Hosting:** Render
* **Managed Database Hosting:** Aiven (MySQL)

### Admin Demo Credentials
Use the following credentials to explore both standard user features and administrative controls:
* **Email:** `admin@wishes.com`
* **Password:** `admin123`

---

## System Architecture & Tech Stack

WishesSender follows a three-tier architecture where a responsive browser client communicates with a Spring Boot REST API over JSON, backed by a normalized MySQL relational database[cite: 1].

| Layer | Technology | Hosting / Environment | Role & Responsibilities |
| :--- | :--- | :--- | :--- |
| **Frontend** | HTML5, CSS3, Vanilla JavaScript (`fetch`) | **Vercel** | 12-page glassmorphism UI with shared sidebar navigation and mobile responsiveness[cite: 1] |
| **Backend** | Java, Spring Boot (`JdbcTemplate`) | **Render** | REST controllers, BCrypt authentication, session management, and automated scheduler[cite: 1] |
| **Database** | MySQL 8.0+ | **Aiven** *(Migrated from Docker)* | Relational tables, foreign keys, `CHECK` constraints, indexes, and analytical SQL views[cite: 1] |
| **AI Engine** | Google Gemini API | Google AI Studio | Generates tailored wishes based on tone, language, and interests (with template fallback)[cite: 1] |

---

## Key Features & Modules

### User Features
1. **Authentication & Session Security:** Secure user registration and login using BCrypt password hashing and session-based access control[cite: 1].
2. **Home Dashboard:** Real-time counters (connections, saved events, upcoming 30-day events, wishes sent), an upcoming occasions list, and recent sent wishes[cite: 1].
3. **People & Connection Management:** Store detailed profiles for family, friends, partners, colleagues, clients, and customers—including date of birth, gender, religion, interests, and favorite dishes—with countdown rings and multi-criteria filtering[cite: 1].
4. **Automated Event & Festival Management:** Automatically generates birthday events from dates of birth and recommends religious/regional festivals (e.g., Eid al-Fitr, Eid al-Adha, Durga Puja, Diwali, Christmas, Buddha Purnima, Pohela Boishakh) for one-click assignment[cite: 1].
5. **Automated Reminder Scheduler:** A background cron job runs every minute (`INSERT IGNORE ... SELECT` over `v_event_next`) to generate in-app notifications both on the event date and a user-configured number of days in advance[cite: 1].
6. **AI Wish Studio:** Integrates with the Google Gemini API to generate customized wishes across multiple tones (*Formal, Emotional, Funny, Romantic*) and languages[cite: 1]. Includes a live preview, inline editing, clipboard copy, wish history tracking, and automatic fallback to `wish_templates` if AI is disabled or offline[cite: 1].
7. **Budget-Matched Gift Suggestions:** Recommends curated gift ideas matched to a connection's interests, occasion type, and price range[cite: 1].
8. **Insights & Reporting:** Visualizes *Connections by Relation*, *Wishes by Event Type*, and *Events per Month* powered directly by SQL views, complete with **CSV Export** and **Print / PDF** support[cite: 1].
9. **Privacy & Notification Settings:** Granular controls allowing users to toggle AI generation, restrict sharing personal details (interests/dishes) with the AI model, and customize reminder lead times (0–30 days)[cite: 1].

### Admin Features
10. **Admin Dashboard & Oversight:** Platform-wide metrics (total users, connections, events, wishes) alongside user management (`Admin People`) and global connection oversight (`Admin Connections`)[cite: 1].

---

## Database Schema & Migration Details

### Cloud Migration (Docker ➡️ Aiven)
* **Previous Setup (v1):** Hosted locally inside a **Docker** container and managed via MySQL Workbench[cite: 1].
* **Current Setup (v2):** Migrated live to **Aiven for MySQL**. All tables, primary/foreign key cascades, unique constraints, `CHECK` constraints, indexes, and SQL views remain 100% intact and unmodified.

### Entity-Relationship Diagram
![Database Schema Diagram](diagram.png)

### Core Tables & Views
* **Tables:** `users`, `connections`, `events`, `festivals`, `notifications`, `wishes`, `wish_templates`, `gifts`[cite: 1, 2]
* **SQL Views:**
  * `v_event_next` — Dynamically calculates each event's upcoming annual occurrence and days remaining[cite: 1].
  * `v_connections_by_relation` — Aggregates connection counts grouped by relationship category[cite: 1].
  * `v_wishes_by_event_type` — Summarizes generated and sent wishes by occasion type[cite: 1].
  * `v_events_per_month` — Tracks seasonal event distribution across the calendar year[cite: 1].

---

## Environment Variables & Local Setup

If you wish to run the backend locally against the Aiven database or your own MySQL instance, configure the following environment variables:

```env
# Aiven MySQL Connection
SPRING_DATASOURCE_URL=jdbc:mysql://<AIVEN_HOST>:<AIVEN_PORT>/<DATABASE_NAME>?sslMode=REQUIRED
SPRING_DATASOURCE_USERNAME=<AIVEN_USERNAME>
SPRING_DATASOURCE_PASSWORD=<AIVEN_PASSWORD>

# Google Gemini AI Integration
GEMINI_API_KEY=<YOUR_GOOGLE_AI_STUDIO_KEY>

```

### Running Locally

1. **Clone the repository:**
```bash
git clone [https://github.com/](https://github.com/)<your-username>/WishesSender.git
cd WishesSender
```


2. **Backend (Spring Boot):**
Ensure JDK 8+ and Maven are installed, set your environment variables, and run:
```bash
./mvnw spring-boot:run
```


3. **Frontend:**
Update the API base URL in your frontend configuration to point to `http://localhost:8080` (or your Render backend URL) and serve the static files via Live Server or any static web server.
---

## Author & Academic Context

* **Developer:** Shamima Gaffar (ID: `241-115-050`)


* **Course:** CSE 224 – Database Management System Lab


* **Instructor:** Golam Mostofa Naeem
