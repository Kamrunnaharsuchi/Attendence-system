<html>
<body>
<center>
<%
String pa=(String)session.getAttribute("access");
if(pa!="dashboard1"){
    response.sendRedirect("login.html");
}
else{
    out.print("Welcome");
}
%>
<h1>Admin Panel</h1>
<table>
<tr>
<td><b><a href="department.html">Department Information</a></b></td>
</tr>
<tr>
<td><b><a href="program.html">Program Information</a></b></td>
</tr>
<tr>
<td><b><a href="course.html">Course Information</a></b></td>
</tr>
<tr>
<td><b><a href="teacher.html">Teacher Information</a></b></td>
</tr>
<tr>
<td><b><a href="student.html">Student Information</a></b></td>
</tr>
<tr>
<td><b><a href="login.html">Back To Login</a></b></td>
</tr>
</table>
</center>
</body>
</html>
