<%@ page import="java.sql.*, java.util.*" %>
<%
    String dbURL = "jdbc:mysql://localhost:3306/student_management?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    String dbUser = "root";
    String dbPass = "Vnrvjiet@123";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
    } catch (ClassNotFoundException e) {
        e.printStackTrace();
    }

    String action = request.getParameter("action");
    if ("delete".equals(action)) {
        String id = request.getParameter("id");
        if (id != null) {
            try (Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPass);
                 PreparedStatement ps = conn.prepareStatement("DELETE FROM students_jsp WHERE id=?")) {
                ps.setInt(1, Integer.parseInt(id));
                ps.executeUpdate();
            } catch (Exception e) { e.printStackTrace(); }
        }
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Management System - VNRVJIET</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
</head>
<body>
    <header class="site-header">
        <div class="header-inner">
            <div class="brand">
                <img src="images/vnrvjiet-logo.png" alt="VNRVJIET Logo" class="brand-logo" />
                <div class="brand-text">
                    <span class="brand-name">VNRVJIET</span>
                    <span class="brand-full">Vallurupalli Nageswara Rao Vignana Jyothi Institute of Engineering &amp; Technology</span>
                </div>
            </div>
            <nav class="header-nav"><span class="nav-badge">Student Portal</span></nav>
        </div>
    </header>

    <section class="hero">
        <div class="hero-content">
            <h1>Student Management System</h1>
            <p>Manage, track and organize all student records efficiently</p>
        </div>
    </section>

    <main class="main-content">
        <div class="container">
            <% 
               List<Map<String, String>> studentList = new ArrayList<>();
               try (Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPass);
                    Statement stmt = conn.createStatement();
                    ResultSet rs = stmt.executeQuery("SELECT * FROM students_jsp ORDER BY id")) {
                   while (rs.next()) {
                       Map<String, String> s = new HashMap<>();
                       s.put("id", String.valueOf(rs.getInt("id")));
                       s.put("name", rs.getString("name"));
                       s.put("email", rs.getString("email"));
                       s.put("course", rs.getString("course"));
                       studentList.add(s);
                   }
               } catch (Exception e) { e.printStackTrace(); }
            %>
            <div class="stats-bar">
                <div class="stat-card"><span class="stat-number"><%= studentList.size() %></span><span class="stat-label">Total Students</span></div>
                <div class="stat-card"><span class="stat-icon">&#128218;</span><span class="stat-label">Active Records</span></div>
                <a href="student-form.jsp" class="btn btn-primary btn-lg">&#10010; Add New Student</a>
            </div>

            <div class="table-card">
                <div class="table-header"><h2>&#127891; Student Records (MySQL Database)</h2></div>
                <div class="table-wrapper">
                    <table>
                        <thead>
                            <tr><th>ID</th><th>Name</th><th>Email</th><th>Course</th><th>Actions</th></tr>
                        </thead>
                        <tbody>
                            <% if(studentList.isEmpty()) { %>
                                <tr>
                                    <td colspan="5" class="empty-state">
                                        <div class="empty-icon">&#128218;</div>
                                        <p>No students found in Database. Click "Add New Student" to get started!</p>
                                    </td>
                                </tr>
                            <% } else {
                                for(Map<String, String> student : studentList) { %>
                                <tr>
                                    <td><span class="id-badge"><%= student.get("id") %></span></td>
                                    <td class="name-cell">
                                        <div class="avatar"><%= student.get("name").substring(0,1).toUpperCase() %></div>
                                        <%= student.get("name") %>
                                    </td>
                                    <td><span class="email-text"><%= student.get("email") %></span></td>
                                    <td><span class="course-tag"><%= student.get("course") %></span></td>
                                    <td class="actions-cell">
                                        <a href="student-form.jsp?id=<%= student.get("id") %>" class="btn btn-edit">&#9998; Edit</a>
                                        <a href="index.jsp?action=delete&id=<%= student.get("id") %>" class="btn btn-delete" onclick="return confirm('Delete this student from Database?');">&#128465; Delete</a>
                                    </td>
                                </tr>
                            <%  }
                               } %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </main>

    <footer class="site-footer">
        <div class="footer-inner">
            <div class="footer-brand">
                <img src="images/vnrvjiet-logo.png" alt="VNRVJIET" class="footer-logo" />
                <span>VNRVJIET - Autonomous Institution</span>
            </div>
            <div class="footer-info">
                <p>Bachupally, Nizampet (S.O), Hyderabad - 500 090, Telangana, India</p>
                <p>&copy; 2026 VNRVJIET. Student Management System. All rights reserved.</p>
            </div>
        </div>
    </footer>
</body>
</html>
