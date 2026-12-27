# SDG Alignment & Societal Impact – Building a Sustainable Future

A modern, responsive, full-stack web platform built with **React**, **Tailwind CSS v4**, **Lucide Icons**, **Recharts**, and an **Express** persistent backend API to explore the 17 United Nations Sustainable Development Goals (SDGs), map project alignment, examine societal impact dimensions, and measure sustainability outcomes responsibly.

> *"Think Globally. Innovate Locally. Impact Society. Sustain the Future."*

## Key Features

1. **Interactive Homepage & Hero** – Sustainability-themed orbital 17-SDG ring, quick-launcher grid, and clear CTAs (`Explore SDGs` / `Measure Impact`).
2. **SDG Exploration (All 17 Goals)** – Official UN SDG colors, goal numbers, icons, UN 5 Ps pillar filters (`People`, `Planet`, `Prosperity`, `Peace`, `Partnership`), keyword search, and accessible detail modals with real UN target codes and initiative examples.
3. **Project SDG Alignment Tool** – Interactive form with client & server validation, keyword auto-suggestion, transparent rubric scoring (clearly labeled as a planning heuristic, not a UN certification), per-SDG contribution cards, tailored recommendations, and persistent submission history with delete support.
4. **Societal Impact Analysis** – Dedicated breakdown across 5 dimensions (`Social`, `Environmental`, `Economic`, `Technological`, `Community`) paired with a live Recharts Radar Chart.
5. **Impact Measurement Dashboard** – Interactive Recharts visualizations (stacked SDG Bar Chart, Provenance Donut, Modeled Annual Trajectory Area Chart, and UN 5 Ps progress bars) with strict provenance filtering:
   - **Sample Illustrative** – Modeled demo projects created for learning (not proven real-world outcomes).
   - **User-Provided** – Live submissions entered through the Alignment Tool.
   - **Verified Benchmarks** – Widely documented real-world initiatives cited with public source links and conservative scope notes.
6. **Sustainability Project Showcase** – Filterable gallery spanning all 7 domains (`Renewable Energy`, `Smart Agriculture`, `Affordable Healthcare`, `Quality Education`, `Waste Management`, `Clean Water Accessibility`, `Sustainable Cities`).
7. **Recommendations & Interactive Readiness Checklist** – Actionable guidance across 4 pillars plus a browser-saved 10-point readiness checklist.
8. **About, Contact & Resources** – UN 2030 Agenda overview, mission & vision, validated contact form persisted via the backend API, and official UN/World Bank links.

## Tech Stack

- **Frontend:** React 19, Vite 6, Tailwind CSS v4, Lucide React, Recharts
- **Backend:** Express 5 (`server/index.js`) with transparent SDG alignment analyzer (`server/alignment.js`)
- **Persistence:** Dependency-free atomic JSON store (`server/data/store.json`, created automatically on first run) — zero native compilation required. Easily replaceable with PostgreSQL, MongoDB, or SQLite in multi-instance production.

## Quick Start

### Option A: Double-click launcher (Windows)
Double-click [`start.bat`](./start.bat). It automatically picks up the portable Node.js LTS runtime if installed in `%LOCALAPPDATA%\Programs\nodejs\node-v26.15.1-win-x64`, installs `node_modules` if missing, and launches both servers.

### Option B: Manual commands
```powershell
# Add portable Node.js to PATH for this session (skip if Node is already in PATH)
$env:PATH = "$env:LOCALAPPDATA\Programs\nodejs\node-v26.15.1-win-x64;$env:PATH"

# Install dependencies
npm install

# Run frontend (http://localhost:5173) + backend API (http://localhost:3001) together
npm run dev:all
```

### Production Build
```powershell
npm run build
npm start   # Serves built dist/ and /api on http://localhost:3001
```

## API Endpoints

| Method | Endpoint | Description |
| --- | --- | --- |
| `GET` | `/api/health` | Server status and record counts |
| `GET` | `/api/projects` | List projects (`?source=sample\|user\|verified`, `?category=`, `?sdg=`) |
| `GET` | `/api/projects/:id` | Retrieve a single project |
| `POST` | `/api/projects` | Validate, analyze, and persist a user project submission |
| `DELETE` | `/api/projects/:id` | Delete a user-submitted project (seed & benchmark items protected) |
| `GET` | `/api/dashboard` | Aggregated metrics & chart series (`?source=all\|sample\|user\|verified`) |
| `POST` | `/api/contact` | Validate and store a contact form submission |

## Data Provenance Policy

- **Sample Data** and **User-Provided Estimates** are never presented as audited real-world outcomes.
- **Verified Benchmarks** (e.g., Grameen Shakti, Barefoot College, Aravind Eye Care) include conservative descriptions, scope notes, and public reference links; unverified numeric fields are intentionally kept at `0` and excluded from modeled projection curves.
- Heuristic alignment scores are transparent educational indicators based on problem-domain match and keyword overlap—not official United Nations certifications.
