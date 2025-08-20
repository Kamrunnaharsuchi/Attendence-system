<html>

<body>
    <%@ page import="java.sql.*" %>
<%
String blogin=request.getParameter("loginB");
String vusername=request.getParameter("username");
String vpassword=request.getParameter("password");
String vs="";
try{
    Class.forName("oracle.jdbc.driver.OracleDriver");
Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","system","a12345");
 if(blogin.equals("Login") && vusername.length()>1)
{
Statement st=conn.createStatement();
ResultSet rs =st.executeQuery("select * from registration where username='"+vusername+"'"+"and password='"+vpassword+"'");
while(rs.next())
{
   
   String check=rs.getString(1);
   if(check.equals("admin")){
    vs="dashboard1";
    session.setAttribute("access",vs);
   response.sendRedirect("dashboard1.jsp");
   }
  else{
    vs="dashboard2";
    session.setAttribute("access",vs);
    response.sendRedirect("dashboard2.jsp");
  }  
}

}
else{
  out.print("llll");
}
}
catch(Exception e){
out.print(e);
}
%>
</body>
</html>
