<html>
<body>
<center>
<%
String pa=(String)session.getAttribute("access");
if(pa!="dashboard2"){
    response.sendRedirect("login.html");
}
else{
    out.print("Welcome");
}
%>
<h1>User Panel</h1>
<table>
<tr>
<td><b><a href="attendence.html">Daily  Attendence Entry</a></b></td>
</tr>
<tr>
<td><b><a href="report.html">Attendance Report</a></b></td>
</tr>
<tr>
<td><b><a href="login.html">Back To Login</a></b></td>
</tr>
</table>
</center>
</body>
</html>