# SkillLink 🚀
**A Professional Peer-to-Peer Skill Sharing Platform for Engineers**

SkillLink is a high-performance web application designed for students to collaborate, trade expertise, and bridge the gap between learning and teaching. Built with a focus on relational data and a premium user experience.

## 🌌 Midnight Pro Aesthetic
SkillLink features a custom-engineered **Midnight Pro** dark theme. Leveraging **Glassmorphism** and a slate-blue color palette, it provides a modern, distraction-free environment for developers and engineers.

## 🚀 Key Features
- **Secure User Journey:** Robust session-based authentication (Login/Register/Logout).
- **Relational Networking:** A full Request-Response lifecycle allowing users to send, accept, and manage collaboration requests.
- **Dynamic Skill Management:** - List skills you are **Offering** (to teach) or **Wanting** (to learn).
    - Intelligent **Custom Skill Engine** that expands the global database based on user input.
- **Professional Dashboard:** Real-time tracking of active collaborators and pending networking opportunities.
- **Discovery Engine:** Advanced SQL-based search to find peers by specific engineering skills.

## 🛠️ Tech Stack
- **Backend:** Java (Servlets & JSP)
- **Database:** MySQL (Relational Schema)
- **Frontend:** HTML5, CSS3, Bootstrap 5 (Custom Dark Theme), Bootstrap Icons
- **Server:** Apache Tomcat 10+
- **Architecture:** Model-View-Controller (MVC) logic

## 📂 Project Structure
- `src/main/java`: Backend Servlets and DB Connection logic.
- `src/main/webapp`: JSP files for the aesthetic dark-mode UI.
- `WEB-INF`: Secure configuration and deployment descriptor.

## 🔧 Setup Instructions
1. Clone this repository.
2. Create a database named `skilllinkdb` in MySQL.
3. Run the SQL scripts provided in the documentation to set up the `users`, `skills`, and `connections` tables.
4. Update `DBConnection.java` with your local MySQL credentials.
5. Run on an Apache Tomcat server.

---
**Developed by Atif Shaikh** *Electronics & Telecommunication Engineering Student*
