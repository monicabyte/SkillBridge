# SkillBridge
### Career Guidance and Skill Development Platform

SkillBridge is a Java-based web application designed to support career exploration and structured skill development. It enables users to explore career paths, receive career recommendations, monitor skill progress, and access learning roadmaps through a centralized dashboard.

## Project Overview

SkillBridge provides an integrated platform combining user authentication, career guidance, assessment history, skill development, and learning roadmaps with a MySQL-backed data management system.

## Core Features

### User Authentication
- User registration and login.
- BCrypt-based password hashing.
- Session-based authentication and logout.

### Career Guidance
- Career recommendations based on user interests, education, and work preferences.
- Support for multiple career domains.
- Career recommendation history stored in the database.

### Skill Development
- Structured skill categories.
- Individual skill progress tracking.
- Database-backed progress management.

### Learning Roadmaps
- Career-specific learning paths.
- Beginner, Intermediate, and Advanced learning levels.
- Structured learning progression.

### Assessment History
- Stores previous assessment results.
- Supports Software Development, Data Science, Cybersecurity, Web Development, and Cloud Computing.

### User Dashboard
- Centralized access to platform features.
- Career history and skill progress overview.
- Session-based access control.

## Technology Stack

| Layer | Technologies |
|---|---|
| Programming Language | Java |
| Frontend | HTML, CSS, JavaScript |
| Server-Side | Java Servlets, JSP |
| Database | MySQL |
| Database Connectivity | JDBC |
| Application Server | Apache Tomcat 10.1 |
| Build Management | Maven |
| Password Security | BCrypt |
| IDE | Visual Studio Code |

## System Architecture

- Presentation Layer: HTML, CSS, JavaScript, and JSP.
- Application Layer: Java Servlets and business logic.
- Data Access Layer: JDBC-based database operations.
- Database Layer: MySQL for persistent data storage.

## Database Configuration

Database: `skillbridge_db`

MySQL manages user accounts, career history, assessments, and skill progress.

Database credentials are maintained locally and are not included in this repository.

## Installation and Execution

### Prerequisites
- Java Development Kit
- Apache Maven
- MySQL Server
- Apache Tomcat 10.1
- Visual Studio Code

### Setup Instructions

1. Clone the repository:

   ```bash
   git clone https://github.com/monicabyte/SkillBridge.git
   ```

2. Open the project directory containing `pom.xml`.

3. Create the MySQL database:

   ```sql
   CREATE DATABASE skillbridge_db;
   ```

4. Configure the local database connection.

5. Build the application:

   ```bash
   mvn package
   ```

6. Deploy the generated WAR file to the Apache Tomcat webapps directory.

7. Start the Tomcat server.

8. Access the application:

   `http://localhost:8080/skillbridge/login.html`

## Future Enhancements

- Integration of AI-powered career recommendation models.
- Intelligent skill-gap analysis.
- Personalized learning recommendations.
- Advanced career analytics and progress reporting.

**Note:** Current career recommendations use predefined application logic. AI model integration is planned as a future enhancement.

## Developer

**Monica S**

GitHub: [monicabyte](https://github.com/monicabyte)

---

*SkillBridge | Career Guidance and Skill Development Platform*


## Application Screenshots

### Login Page
![Login Page](screenshots/login-page.png)

### Registration Page
![Registration Page](screens/register-page.png)

### Dashboard
![Dashboard](screenshots/dashboard.png)

### Career Guidance
![Career Guidance](screenshots/career-guidance.png)

![Career Guidance Details](screenshots/career-guidance-1.png)

### Skill Development
![Skill Development](screenshots/skill-development.png)

### Available Skills
![Available Skills 1](screenshots/available-skills-1.png)

![Available Skills 2](screenshots/available-skills-2.png)

![Available Skills 3](screenshots/available-skills-3.png)

![Available Skills 4](screenshots/available-skills-4.png)

### Learning Roadmap
![Learning Roadmap](screenshots/learning-roadmap.png)

### Assessment History
![Assessment History](screenshots/assessment-history.png)

### Dashboard Overview
![Dashboard Overview](screenshots/dashboard-1.png)

