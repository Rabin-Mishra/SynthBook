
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
- **IMDb Weighted Rating Formula**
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

SynthBook builds on the open-source project Kitabe by Praful Mohanan and Prajakta Mane (MIT License), which provides the recommendation engine. SynthBook adds:

- **Redesigned interface:** New branding, templates, and styling across every page.

- **Django backend enhancements:**
  - Structured the server-side application around Django's Model-View-Template (MVT) architecture.
  - Implemented URL routing through Django's URL dispatcher, mapping incoming HTTP requests to their corresponding application views.
  - Organized backend business logic in `views.py` to handle user requests, retrieve book information, and coordinate recommendation operations.
  - Utilized Django Models and the Object-Relational Mapper (ORM) for database queries and management of book and user-related records.
  - Integrated database operations with application workflows to support book retrieval, user interactions, ratings, and saved books.
  - Implemented dynamic response generation using Django templates to render backend data and deliver responses to the frontend.
  - Integrated recommendation mechanisms with Django views to serve genre-wise, popularity-based, and personalized book recommendations.

- **Authentication fix:** Corrected a misspelled `AUTHENTICATION_BACKENDS` setting that prevented the django-allauth backend from loading, and updated to the current allauth middleware.

- **Secure production deployment:**
  - CSRF trusted origins configured for HTTPS behind a reverse proxy.
  - Host header allow-listing restricted to the project's own domains.
  - All credentials (database, OAuth, email) supplied through environment variables.

- **Production DevOps (2026):**
  - Multi-stage Docker build running as a non-root user, with health checks.
  - Docker Compose stack with an Nginx reverse proxy.
  - Terraform for AWS infrastructure provisioning (VPC, EC2, RDS, S3).
  - Ansible for configuration management.
  - GitHub Actions pipeline with linting, unit tests, and Bandit security scanning.

### Django Backend Workflow

SynthBook follows Django's request-response lifecycle to connect the frontend, application logic, recommendation engine, and database.

The backend request-response workflow consists of:

1. **User Request:** Users interact with the web application to explore books, search for titles, or request recommendations.
2. **Django Application:** The incoming HTTP request is received by the Django application.
3. **URL Resolver:** Django's URL resolver identifies the matching URL pattern and forwards the request to the appropriate view.
4. **URL Configuration (`urls.py`):** Maps application endpoints to their corresponding view functions.
5. **Views (`views.py`):** Processes application logic, retrieves relevant information, and invokes recommendation mechanisms when required.
6. **Models (`models.py`):** Django ORM provides the interface for querying and modifying database records.
7. **Database:** Stores application data, including book information, user-related records, ratings, and other relevant data.
8. **Response Generation:** The view either returns an HTTP response directly or renders a Django template with the required context data.
9. **Frontend Response:** The generated response is delivered to the web application and displayed to the user.

This workflow separates request routing, application logic, data management, and presentation, making the backend easier to maintain and extend.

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
