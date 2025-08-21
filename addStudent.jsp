<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Add Student</title>
</head>
<body>
  <center>
  <h2>Add Student</h2>

  <%
    String msg = (String) session.getAttribute("msg");
    if (msg != null) {
  %>
      <p style="color:red;"><%= msg %></p>
  <%
      session.removeAttribute("msg");
    }
  %>

<form method="post" action="<%= request.getContextPath() %>/students/add">
    <label>Name: <input type="text" name="name" required></label><br><br>
    <label>Age: <input type="number" name="age" min="1" required></label><br><br>
    <button type="submit">Save</button>
    
  </form>
<br>
<a href="<%= request.getContextPath() %>/update.jsp" style="text-decoration: none;padding: 4px;border: 1px solid black;">Update</a>
<a href="<%= request.getContextPath() %>/" style="text-decoration: none;padding: 4px;border: 1px solid black;">Home</a>
<a href="<%= request.getContextPath() %>/delStudent.jsp" style="text-decoration: none;padding: 4px;border: 1px solid black;">Delete</a>
</center>
</body>
</html>
