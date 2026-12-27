# SkillBridge
### Career Guidance and Skill Development Platform

SkillBridge is a Java-based web application developed to support career exploration and structured skill development. The platform enables users to explore career paths, receive career recommendations, monitor skill progress, and access learning roadmaps through a centralized dashboard.

## Project Overview

The application provides an integrated environment for career guidance and skill development. It combines user authentication, career recommendations, assessment history, and learning progress tracking with a MySQL-backed data management system.

## Core Features

**1. User Authentication**
- User registration and login.
- BCrypt-based password hashing.
- Session-based authentication and logout.

**2. Career Guidance**
- Career recommendations based on user interests, educational background, and work preferences.
- Support for multiple career domains.
- Career recommendation history stored in the database.

**3. Skill Development**
- Structured skill categories.
- Individual skill progress tracking.
- Database-backed progress management.

**4. Learning Roadmaps**
- Career-specific learning paths.
- Beginner, Intermediate, and Advanced learning levels.
- Structured learning progression.

**5. Assessment History**
- Stores previous assessment results.
- Supports Software Development, Data Science, Cybersecurity, Web Development, and Cloud Computing.

**6. User Dashboard**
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
| Development Environment | Visual Studio Code |

## System Architecture

The application follows a Java web application architecture:

- Presentation Layer: HTML, CSS, JavaScript, and JSP.
- Application Layer: Java Servlets and business logic.
- Data Access Layer: JDBC-based database operations.
- Database Layer: MySQL for persistent data storage.

## Database Configuration

Database: `skillbridge_db`

The application uses MySQL to manage user accounts, career history, assessments, and skill progress.

Database credentials are maintained in local configuration and are not included in this repository.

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

4. Configure the local database connection with your MySQL credentials.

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

*Note: Current career recommendations are based on predefined application logic. AI model integration is planned as a future enhancement.*

## Developer

**Monica S**

GitHub: https://github.com/monicabyte

Project Repository: https://github.com/monicabyte/SkillBridge

---

SkillBridge | Career Guidance and Skill Development Platform