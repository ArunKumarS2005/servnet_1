<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Update Student</title>
</head>
<body style="padding-top: 50px;">
    <center>
  <h2>Update Student</h2>

  <%
    String msg = (String) session.getAttribute("msg");
    if (msg != null) {
  %>
      <p style="color:red;"><%= msg %></p>
  <%
      session.removeAttribute("msg");
    }
  %>

<form method="post" action="<%= request.getContextPath() %>/students/update">
    <label>Id: <input type="number" name="id" min="1" required></label><br><br>
     <label>Name: <input type="text" name="name" min="1" required></label><br><br>
     <label>Age: <input type="number" name="age" min="1" required></label><br><br>
    <button type="submit">Save</button>

  </form>
  <br>
<a href="<%= request.getContextPath() %>/addStudent.jsp" style="text-decoration: none;padding: 4px;border: 1px solid black;">Add Student</a>
<a href="<%= request.getContextPath() %>/" style="text-decoration: none;padding: 4px;border: 1px solid black;">Home</a>
<a href="<%= request.getContextPath() %>/delStudent.jsp" style="text-decoration: none;padding: 4px;border: 1px solid black;">Delete</a>
</center>
</body>
</html>
