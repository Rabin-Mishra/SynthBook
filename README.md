# SynthBook 📖

**An Intelligent Book Recommendation System**

A modern, full-featured book recommendation platform built with **Django** and **Machine Learning**. SynthBook helps readers discover their next favorite book through personalized recommendations using Collaborative Filtering, Content-Based Filtering, and advanced techniques like Embedding Matrix and Cosine Similarity.

**Live demo:** [synthbook.onrender.com](https://synthbook.onrender.com/)

![SynthBook Homepage](screenshots/homePage.png)

---

## ✨ Project Overview

SynthBook began as our sixth-semester engineering project (**Project II**) for the **Bachelor of Engineering in Information Technology** at **Cosmos College of Management & Technology** (Affiliated to Pokhara University). It aims to solve the common problem of readers struggling to find books that match their interests by providing intelligent, personalized recommendations.

After graduating, I continued developing SynthBook independently: redesigning the interface, hardening it for production deployment, and adding a full DevOps and infrastructure-as-code setup.

### Key Features

- **Personalized Recommendations** using Collaborative Filtering (SVD/Embedding Matrix)
- **Genre-wise Book Discovery** with weighted rating system
- **Content-Based Filtering** using TF-IDF and Cosine Similarity
- **Rich Book Details** with author info, release year, synopsis, ratings, and genres
- **Beautiful Premium UI** with full-screen experience and smooth interactions
- **User Authentication** (Login, Signup, Google Sign-in)
- **Rate & Save** books for later
- **Explore & Search** extensive book collection

---

## 🖼️ Screenshots

### Homepage
![Homepage](screenshots/homePage.png)

### Explore Books
![Explore Books](screenshots/explore.png)

### Genre Books Page
![Genre Books](screenshots/genre.png)

### Book Details Modal
![Book Details](screenshots/bookdetails.png)

---

## 🛠️ Tech Stack

### Backend
- **Django** (Python Web Framework)
- **SQLite** (local development), **PostgreSQL** (production)

### Machine Learning
- **Collaborative Filtering** (SVD / FunkSVD)
- **Embedding Matrix**
- **Content-Based Filtering** (TF-IDF + Cosine Similarity)
- **IMDB Weighted Rating Formula**
- **Genre-wise Weighted Rating**

### Libraries
- Pandas, NumPy, Scikit-learn, Surprise

### Frontend
- HTML5, CSS3, JavaScript
- Bootstrap + Custom CSS

### DevOps and Infrastructure
- **Docker** (multi-stage build) and **Docker Compose**
- **Nginx** reverse proxy
- **Terraform** (AWS VPC, EC2, RDS, S3) and **Ansible**
- **GitHub Actions** CI/CD with Bandit security scanning
- Hosted on **Render**

---

## 🔧 What SynthBook Adds

SynthBook builds on the open-source [Kitabe](https://github.com/Praful932/Kitabe) project by Praful Mohanan and Prajakta Mane (MIT License), which provides the recommendation engine. SynthBook adds:

- **Redesigned interface:** new branding, templates and styling across every page
- **Authentication fix:** corrected a misspelled `AUTHENTICATION_BACKENDS` setting that prevented the django-allauth backend from loading, and updated to the current allauth middleware
- **Secure production deployment:**
  - CSRF trusted origins configured for HTTPS behind a reverse proxy
  - Host header allow-listing restricted to the project's own domains
  - All credentials (database, OAuth, email) supplied through environment variables
- **Production DevOps (2026):**
  - Multi-stage Docker build running as a non-root user, with health checks
  - Docker Compose stack with an Nginx reverse proxy
  - Terraform for AWS and Ansible configuration management
  - GitHub Actions pipeline with linting, unit tests and Bandit security scanning

---

## 📋 Project Details

**Project:** Project II (Sixth Semester), Bachelor of Engineering in Information Technology

**Submitted By:**

- Aayush Karki (200101)
- Anish Bista (200105)
- **Rabin Mishra (200128)**
- Pragya Pokharel (200123)

**Supervisor:** Mr. Ranjan Raj Aryal

**Submitted To:**
Department of IT and Computer Engineering
Cosmos College of Management & Technology
Tutepani, Lalitpur, Nepal
(2081/05/28)

---

## 🚀 How to Run Locally

```bash
# 1. Clone the repository
git clone https://github.com/Rabin-Mishra/SynthBook.git
cd SynthBook

# 2. Create virtual environment
python -m venv venv
source venv/bin/activate        # Windows: venv\Scripts\activate

# 3. Install dependencies
pip install -r requirements.txt

# 4. Apply migrations
python manage.py migrate

# 5. Create superuser (optional)
python manage.py createsuperuser

# 6. Run the server
python manage.py runserver
```

### Run with Docker

```bash
cp .env.example .env            # then edit the values
docker compose -f docker-compose.dev.yml up --build
```

---

## 📄 License

Released under the [MIT License](LICENSE).
Original Kitabe code © 2020 Praful Mohanan and Prajakta Mane. SynthBook modifications © 2024–2026 Rabin Mishra.
