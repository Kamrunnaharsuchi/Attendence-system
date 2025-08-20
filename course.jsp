<html>
<html>
<body>
<%@ page import="java.sql.*" %>
<%
String pid=request.getParameter("pid");
String cname=request.getParameter("coursename");
String cid=request.getParameter("courseid");

String bnamei=request.getParameter("insertB");
String bnames=request.getParameter("searchB");
String bnameu=request.getParameter("updateB");
String bnamed=request.getParameter("deleteB");
if(pid==""){pid="x";}
if(cname==""){cname="x";}
if(cid==""){cid="x";}
if(bnamei==null){bnamei="x";}
if(bnames==null){bnames="x";}
if(bnameu==null){bnameu="x";}
if(bnamed==null){bnamed="x";}

try
{
Class.forName("oracle.jdbc.driver.OracleDriver");
Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","system","a12345");
if(bnamei.equals("Insert")){
PreparedStatement ps=conn.prepareStatement("insert into course_128 values(?,?,?)");
ps.setString(1,cid);
ps.setString(2,cname);
ps.setString(3,pid);
ps.executeQuery();
out.println("Data Inserted successfully");
}
else if(bnames.equals("Search") && cid.length()==1)
{
Statement st=conn.createStatement();
ResultSet rs =st.executeQuery("select * from course_128");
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
else if(bnames.equals("Search") && cid.length()>1)
{
Statement st=conn.createStatement();
ResultSet rs =st.executeQuery("select * from course_128 where code='"+cid+"'");
while(rs.next())
{
    out.print(rs.getString(1));
    out.print(", ");
    out.print(rs.getString(2));
    out.print("<br>");
}

}
else if(bnameu.equals("Update") && cid.length()>1 && (cname.length()>1))
{
PreparedStatement st=conn.prepareStatement("update course_128 set title=?, program_id = ? where code='"+cid+"'");
st.setString(1,cname);
st.setString(2,pid);
st.executeUpdate();
out.print("Data Updated based on the course Id");

}
else if(bnamed.equals("Delete") && cid.length() >= 1){
Statement st= conn.createStatement();
ResultSet rs=st.executeQuery("Delete from course_128 where code='"+cid+"'");
out.print("Data Deleted base on the course Id");
}
}
catch(Exception e){
out.println(e);
}
%>

<br>
<a href="course.html">Visit Again</a>
</body>
</html>
