<html>
<html>
<body>
<%@ page import="java.sql.*" %>
<%
String did=request.getParameter("deptid");
String pname=request.getParameter("programname");
String pid=request.getParameter("programid");

String bnamei=request.getParameter("insertB");
String bnames=request.getParameter("searchB");
String bnameu=request.getParameter("updateB");
String bnamed=request.getParameter("deleteB");
if(did==""){did="x";}
if(pname==""){pname="x";}
if(pid==""){pid="x";}
if(bnamei==null){bnamei="x";}
if(bnames==null){bnames="x";}
if(bnameu==null){bnameu="x";}
if(bnamed==null){bnamed="x";}

try
{
Class.forName("oracle.jdbc.driver.OracleDriver");
Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","system","a12345");
if(bnamei.equals("Insert")){
PreparedStatement ps=conn.prepareStatement("insert into program values(?,?,?)");
ps.setString(1,pid);
ps.setString(2,pname);
ps.setString(3,did);
ps.executeQuery();
out.println("Data Inserted successfully");
}
else if(bnames.equals("Search") && pid.length()==1)
{
Statement st=conn.createStatement();
ResultSet rs =st.executeQuery("select * from program");
while(rs.next())
{
    out.print(rs.getString(1));
    out.print(", ");
    out.print(rs.getString(2));
    out.print("<br>");
    out.print(rs.getString(3));
    out.print("<br>");
}

}
else if(bnames.equals("Search") && pid.length()>1)
{
Statement st=conn.createStatement();
ResultSet rs =st.executeQuery("select * from program where program_id='"+pid+"'");
while(rs.next())
{
    out.print(rs.getString(1));
    out.print(", ");
    out.print(rs.getString(2));
    out.print("<br>");
}

}
else if(bnameu.equals("Update") && pid.length()>1 && (pname.length()>1))
{
PreparedStatement st=conn.prepareStatement("update program set program_name=?, dept_id = ? where program_id='"+pid+"'");
st.setString(1,pname);
st.setString(2,did);
st.executeUpdate();
out.print("Data Updated based on the program Id");

}
else if(bnamed.equals("Delete") && pid.length() >= 1){
Statement st= conn.createStatement();
ResultSet rs=st.executeQuery("Delete from program where program_id='"+pid+"'");
out.print("Data Deleted base on the program Id");
}
}
catch(Exception e){
out.println(e);
}
%>

<br>
<a href="program.html">Visit Again</a>
</body>
</html>
