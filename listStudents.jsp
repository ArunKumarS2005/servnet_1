<%@ page import="java.util.*,com.example.Student" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Students</title>
</head>
<body>
  <center>
  <h2>Students</h2>

  <%
    List<Student> students = (List<Student>) request.getAttribute("students");
    if (students == null || students.isEmpty()) {
  %>
      <p>No students yet.</p>
  <%
    } else {
  %>
      <table border="1" cellpadding="6" cellspacing="0">
        <tr>
          <th>ID</th><th>Name</th><th>Age</th>
        </tr>
        <%
          for (Student s : students) {
        %>
            <tr>
              <td><%= s.getId() %></td>
              <td><%= s.getName() %></td>
              <td><%= s.getAge() %></td>
            </tr>
        <%
          }
        %>
      </table>
  <%
    }
  %>

  <p>
<a href="<%= request.getContextPath() %>/addStudent.jsp" style="text-decoration: none;padding: 4px;border: 1px solid black;">Add Student</a>
<a href="<%= request.getContextPath() %>/" style="text-decoration: none;padding: 4px;border: 1px solid black;">Home</a>
<a href="<%= request.getContextPath() %>/delStudent.jsp" style="text-decoration: none;padding: 4px;border: 1px solid black;">Delete</a>
<a href="<%= request.getContextPath() %>/update.jsp" style="text-decoration: none;padding: 4px;border: 1px solid black;">Update</a>

  </p>
  </center>
</body>
</html>
