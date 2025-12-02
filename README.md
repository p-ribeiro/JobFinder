# SaaS JobFinder

A small SaaS that finds and summarizes job listings from LinkedIn and Glassdoor based on user input. The app uses AI agents to interpret user prompts, triggers scrapers on BrightData to gather listings, then uses a large language model to produce structured summaries.

Key components
- Django: web application, user auth, models and views.
- LangChain / Chat model: agent interprets prompts and calls tools to trigger scrapes and to structure results.
- BrightData: collects job listings snapshots from LinkedIn / Glassdoor.
- Celery + Redis: background processing for snapshot polling and summarization.
- Pydantic: structured schemas for LLM outputs.

Features
- Agent-driven search: user prompt -> agent decides which scrapers to call (LinkedIn/Glassdoor) and creates BrightData snapshots.
- Background processing: Celery workers fetch snapshot data, run an LLM to convert raw results into structured job listings, and persist them.
- Simple UI: start searches and review results and summaries.

Quickstart (Docker)
1. Copy .env (create at repo root) and add required variables (see below).
2. Build and start containers:
   - docker-compose up --build
4. Open http://localhost:8000

Environment variables
Create a `.env` from the provided `.env.example` with:
- BRIGHTDATA_API_KEY=your_brightdata_api_key
- OPENAI_API_KEY=your_openai_api_key

Notes
- The project contains a Dockerfile and docker-compose.yaml that start web, redis, and celery services. The Docker setup uses `uv` (uv.run) as shown in the repo.
- Celery is configured in Django settings. For local dev the project sets CELERY_TASK_ALWAYS_EAGER=True to make tasks run synchronously; disable this for real worker usage.
- BrightData snapshots are polled for readiness. Once ready, snapshot JSON is fetched and passed to the LLM for structured parsing.

Environment / secrets
- BrightData API key is required to trigger datasets and fetch snapshots.
- OpenAI API key is required to trigger the agents and summarize the data.
- Keep the BRIGHTDATA_API_KEY, OPENAI_API_KEY and Django SECRET_KEY secret and out of source control.

Database
- Default is SQLite (db.sqlite3) as configured in settings. For production, replace with a full RDBMS.

Troubleshooting
- If snapshots never become ready, verify BRIGHTDATA_API_KEY and BrightData dataset IDs in services.py.
- For Celery errors, check Redis connectivity and celery logs.
- If LLM calls fail, confirm LangChain model init and credentials for the model provider are configured in your environment (e.g., OPENAI_API_KEY if using OpenAI).

Credits
- This project is based on a tutorial by NeuralNine: https://www.youtube.com/watch?v=AscAUW0ZVo0
  Proper credit to NeuralNine for the tutorial and walkthrough.

License
- No license file included. Add a LICENSE if you intend to open-source.

