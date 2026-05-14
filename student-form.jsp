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
    if ("save".equals(action)) {
        String id = request.getParameter("id");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String course = request.getParameter("course");
        
        try (Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPass)) {
            if (id == null || id.trim().isEmpty()) {
                // Insert
                try (PreparedStatement ps = conn.prepareStatement("INSERT INTO students_jsp (name, email, course) VALUES (?, ?, ?)")) {
                    ps.setString(1, name);
                    ps.setString(2, email);
                    ps.setString(3, course);
                    ps.executeUpdate();
                }
            } else {
                // Update
                try (PreparedStatement ps = conn.prepareStatement("UPDATE students_jsp SET name=?, email=?, course=? WHERE id=?")) {
                    ps.setString(1, name);
                    ps.setString(2, email);
                    ps.setString(3, course);
                    ps.setInt(4, Integer.parseInt(id));
                    ps.executeUpdate();
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        
        response.sendRedirect("index.jsp");
        return;
    }

    String editId = request.getParameter("id");
    Map<String, String> studentToEdit = null;
    if (editId != null) {
        try (Connection conn = DriverManager.getConnection(dbURL, dbUser, dbPass);
             PreparedStatement ps = conn.prepareStatement("SELECT * FROM students_jsp WHERE id=?")) {
            ps.setInt(1, Integer.parseInt(editId));
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    studentToEdit = new HashMap<>();
                    studentToEdit.put("id", String.valueOf(rs.getInt("id")));
                    studentToEdit.put("name", rs.getString("name"));
                    studentToEdit.put("email", rs.getString("email"));
                    studentToEdit.put("course", rs.getString("course"));
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= studentToEdit != null ? "Edit" : "Add" %> Student - VNRVJIET</title>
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
            <nav class="header-nav"><a href="index.jsp" class="nav-badge">&#8592; Back to List</a></nav>
        </div>
    </header>
    
    <main class="main-content">
        <div class="container">
            <div class="form-card">
                <div class="form-header">
                    <h2><%= studentToEdit != null ? "&#9998; Edit Student" : "&#10010; Add New Student" %></h2>
                    <p class="form-subtitle"><%= studentToEdit != null ? "Update the student's information in Database" : "Fill in the details to register a new student to Database" %></p>
                </div>
                <form action="student-form.jsp" method="post">
                    <input type="hidden" name="action" value="save">
                    <% if (studentToEdit != null) { %>
                        <input type="hidden" name="id" value="<%= studentToEdit.get("id") %>">
                    <% } %>
                    
                    <div class="form-group">
                        <label for="name"><span class="label-icon">&#128100;</span> Full Name</label>
                        <input type="text" id="name" name="name" value="<%= studentToEdit != null ? studentToEdit.get("name") : "" %>" placeholder="e.g. John Doe" required>
                    </div>
                    <div class="form-group">
                        <label for="email"><span class="label-icon">&#9993;</span> Email Address</label>
                        <input type="email" id="email" name="email" value="<%= studentToEdit != null ? studentToEdit.get("email") : "" %>" placeholder="e.g. john@vnrvjiet.in" required>
                    </div>
                    <div class="form-group">
                        <label for="course"><span class="label-icon">&#128218;</span> Course</label>
                        <input type="text" id="course" name="course" value="<%= studentToEdit != null ? studentToEdit.get("course") : "" %>" placeholder="e.g. Computer Science" required>
                    </div>
                    
                    <div class="form-actions">
                        <button type="submit" class="btn btn-primary btn-lg"><%= studentToEdit != null ? "&#10004; Update" : "&#10010; Add Student" %></button>
                        <a href="index.jsp" class="btn btn-secondary btn-lg">&#10006; Cancel</a>
                    </div>
                </form>
            </div>
        </div>
    </main>

    <footer class="site-footer">
        <div class="footer-inner">
            <div class="footer-brand"><img src="images/vnrvjiet-logo.png" alt="VNRVJIET" class="footer-logo" /><span>VNRVJIET - Autonomous Institution</span></div>
            <div class="footer-info"><p>Bachupally, Nizampet (S.O), Hyderabad - 500 090, Telangana, India</p><p>&copy; 2026 VNRVJIET. All rights reserved.</p></div>
        </div>
    </footer>
</body>
</html>
