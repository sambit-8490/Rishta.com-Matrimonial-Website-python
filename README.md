# 💍 Rishta.com – Matrimonial Website

Rishta.com is a Django-based matrimonial web application that allows users to create profiles, browse potential matches based on preferences, and connect through messaging. It aims to offer a seamless and user-friendly platform for individuals seeking meaningful relationships.

## 🛠️ Tech Stack

- **Frontend:** HTML, CSS (Bootstrap)
- **Backend:** Python (Django Framework)
- **Database:** SQLite
- **Static/Media Files:** WhiteNoise (static), Django media serving (uploads)
- **Deployment:** Docker + Docker Compose

## ✨ Features

- ✅ User Registration & Login (custom user model)
- ✅ Profile Creation & Editing (photo, bio, profession, education, etc.)
- ✅ Browse Profiles Based on Preferences (age, religion, gender)
- ✅ Messaging System (Conversations & Messages between users)
- ✅ Static Pages: About & Contact
- ✅ Responsive Design using Bootstrap
- ✅ Django Admin panel with custom user management

## 📂 Project Structure

```
.
├── db.sqlite3
├── first/                      # Django project config
│   ├── settings.py
│   ├── urls.py
│   ├── wsgi.py
│   └── asgi.py
├── shaadi/                     # Main app
│   ├── models.py               # CustomUser, Conversation, Message
│   ├── views.py
│   ├── urls.py
│   ├── admin.py
│   ├── forms.py
│   ├── context_processors.py
│   ├── static/shaadi/images/
│   └── templates/
│       ├── registration/       # login, register, profile
│       └── shaadi/             # base, home, about, contact, browse, inbox, chat
├── manage.py
├── requirements.txt
├── render.yaml                 # Render.com deployment config
├── Dockerfile
├── entrypoint.sh
├── docker-compose.yml
├── .dockerignore
└── README.md
```

## 🚀 Running with Docker (recommended)

### Prerequisites
- Docker
- Docker Compose

### 1. Set up persistent data folders

```bash
mkdir -p data/media
cp db.sqlite3 data/db.sqlite3   # reuse existing data, if any
```

This keeps your SQLite database and uploaded media files on the host machine, so they survive container rebuilds.

### 2. Build and start the container

```bash
docker compose up --build
```

This will:
- install dependencies
- run `collectstatic`
- run database migrations
- start the app with gunicorn on port 8000

Visit **http://localhost:8000**

### 3. Create an admin user

```bash
docker compose exec web python manage.py createsuperuser
```

Then log in at **http://localhost:8000/admin/**

### 4. Useful commands

```bash
docker compose logs -f web              # tail logs
docker compose down                     # stop
docker compose up -d                    # run in background
docker compose exec web python manage.py <command>   # any management command
```

## 🖼️ Media Files

User-uploaded files (e.g. profile pictures) are served via an explicit route in `first/urls.py`, since the app runs with `DEBUG = False` and Django's default `static()` helper only serves media when `DEBUG = True`. Uploaded files persist on the host under `data/media/`.

## ⚙️ Manual Setup (without Docker)

```bash
python -m venv venv
source venv/bin/activate        # Windows: venv\Scripts\activate
pip install -r requirements.txt
python manage.py migrate
python manage.py createsuperuser
python manage.py collectstatic --noinput
python manage.py runserver
```

## 📌 Notes

- `AUTH_USER_MODEL` is set to a custom `CustomUser` model (`shaadi.CustomUser`) with matrimonial-specific fields: gender, date of birth, religion, phone, address, bio, profession, education, and partner preferences.
- `ALLOWED_HOSTS` is currently set to `['*']` — restrict this to your actual domain(s) before any public deployment.
- The Django `SECRET_KEY` is currently hardcoded in `settings.py` — move it to an environment variable before deploying beyond local/personal use.
