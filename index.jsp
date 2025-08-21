<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Student App</title>
</head>
<style>
  div{
    display: flex;
    justify-content: center;
    align-items: center;
  }
</style>
<body>
  <center>
    <h2 style="padding-top: 40px;">Student App</h2>
  </center>
  
<div >
<button type="button" id="btnView">View</button>
<button type="button" id="btnAdd">Add</button>
<button type="button" id="btnDelete">Delete</button>
<button type="button" id="update">update</button>
</div>
  <script>
    document.getElementById('btnView').addEventListener('click', function () {
      window.location.href = '<%= request.getContextPath() %>/students';
    });

    document.getElementById('btnAdd').addEventListener('click', function () {
      window.location.href = '<%= request.getContextPath() %>/addStudent.jsp';
    });

    document.getElementById('btnDelete').addEventListener('click', function () {
      window.location.href = '<%= request.getContextPath() %>/delStudent.jsp';
    });
    document.getElementById('update').addEventListener('click',function(){
      window.location.href='<%=request.getContextPath() %>/update.jsp';
    });
  </script>
</body>
</html>