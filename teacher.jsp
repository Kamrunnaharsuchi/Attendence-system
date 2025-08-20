<html>
<html>
<body>
<%@ page import="java.sql.*" %>
<%
String did=request.getParameter("deptid");
String tname=request.getParameter("teachername");
String tid=request.getParameter("teacherid");

String bnamei=request.getParameter("insertB");
String bnames=request.getParameter("searchB");
String bnameu=request.getParameter("updateB");
String bnamed=request.getParameter("deleteB");
if(did==""){did="x";}
if(tname==""){tname="x";}
if(tid==""){tid="x";}
if(bnamei==null){bnamei="x";}
if(bnames==null){bnames="x";}
if(bnameu==null){bnameu="x";}
if(bnamed==null){bnamed="x";}

try
{
Class.forName("oracle.jdbc.driver.OracleDriver");
Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","system","a12345");
if(bnamei.equals("Insert")){
PreparedStatement ps=conn.prepareStatement("insert into teacher_128 values(?,?,?)");
ps.setString(1,tid);
ps.setString(2,tname);
ps.setString(3,did);
ps.executeQuery();
out.println("Data Inserted successfully");
}
else if(bnames.equals("Search") && tid.length()==1)
{
Statement st=conn.createStatement();
ResultSet rs =st.executeQuery("select * from teacher_128");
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
else if(bnames.equals("Search") && tid.length()>1)
{
Statement st=conn.createStatement();
ResultSet rs =st.executeQuery("select * from teacher_128 where teacher_id='"+tid+"'");
while(rs.next())
{
    out.print(rs.getString(1));
    out.print(", ");
    out.print(rs.getString(2));
    out.print("<br>");
}

}
else if(bnameu.equals("Update") && tid.length()>1 && (tname.length()>1))
{
PreparedStatement st=conn.prepareStatement("update teacher_128 set name=?, dept_id = ? where teacher_id='"+tid+"'");
st.setString(1,tname);
st.setString(2,did);
st.executeUpdate();
out.print("Data Updated base on the teacher Id");

}
else if(bnamed.equals("Delete") && tid.length() >= 1){
Statement st= conn.createStatement();
ResultSet rs=st.executeQuery("Delete from teacher_128 where teacher_id='"+tid+"'");
out.print("Data Deleted basedon the teacher Id");
}
}
catch(Exception e){
out.println(e);
}
%>

<br>
<a href="teacher.html">Visit Again</a>
</body>
</html>