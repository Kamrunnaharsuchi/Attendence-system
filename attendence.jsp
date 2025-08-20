<html>
<html>
<body>
<%@ page import="java.sql.*" %>
<%
String studentid=request.getParameter("studentid");
String courseid=request.getParameter("courseid");
String tid=request.getParameter("tid");
String doa=request.getParameter("doa");
String semester=request.getParameter("semester");
String present=request.getParameter("present");

String bnamei=request.getParameter("insertB");
String bnames=request.getParameter("searchB");
String bnameu=request.getParameter("updateB");
String bnamed=request.getParameter("deleteB");

if(studentid==""){studentid="x";}
if(courseid==""){courseid="x";}
if(tid==""){tid="x";}
if(doa==""){doa="x";}
if(present==""){present="x";}
if(semester==""){semester="x";}
if(bnamei==null){bnamei="x";}
if(bnames==null){bnames="x";}
if(bnameu==null){bnameu="x";}
if(bnamed==null){bnamed="x";}

try{
    
Class.forName("oracle.jdbc.driver.OracleDriver");
Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","system","a12345");
if(bnamei.equals("Insert")){
PreparedStatement ps=conn.prepareStatement("insert into attendence_128 values(?,?,?,?,?,?)");
ps.setString(1,studentid);
ps.setString(2,courseid);
ps.setString(3,tid);
ps.setString(4,doa);
ps.setString(5,semester);
ps.setString(6,present);
ps.executeQuery();
out.println("Data Inserted successfully");
}
else if(bnames.equals("Search") && studentid.length()==1)
{
Statement st=conn.createStatement();
ResultSet rs =st.executeQuery("select * from attendence_128");
while(rs.next())
{
    out.print(rs.getString(1));
    out.print(", ");
    out.print(rs.getString(2));
    out.print(", ");
    out.print(rs.getString(3));
    out.print(", ");
    out.print(rs.getString(4));
    out.print(", ");
    out.print(rs.getString(5));
    out.print(", ");
    out.print(rs.getString(6));
    out.print("<br>");
}

}
else if(bnames.equals("Search") && studentid.length()>1)
{
Statement st=conn.createStatement();
ResultSet rs =st.executeQuery("select * from attendence_128 where student_id='"+studentid+"'");
while(rs.next())
{
    out.print(rs.getString(1));
    out.print(", ");
    out.print(rs.getString(2));
    out.print(", ");
    out.print(rs.getString(3));
    out.print(", ");
    out.print(rs.getString(4));
    out.print(", ");
    out.print(rs.getString(5));
    out.print(", ");
    out.print(rs.getString(6));
    out.print("<br>");
}

}
else if(bnameu.equals("Update") && studentid.length() > 1)
{
PreparedStatement ps=conn.prepareStatement("update attendence_128 set code=?, teacher_id = ?, date_of_attendence = ?, semester = ?, present = ? where student_id='"+studentid+"'");
ps.setString(1,courseid);
ps.setString(2,tid);
ps.setString(3,doa);
ps.setString(4,semester);
ps.setString(5,present);
ps.executeUpdate();
out.print("Data Updated base  on the student Id");

}
else if(bnamed.equals("Delete") && studentid.length() >= 1){
Statement st= conn.createStatement();
ResultSet rs=st.executeQuery("Delete from attendence_128 where student_id='"+studentid+"'");
out.print("Data Deleted base on the student Id");
}
}
catch(Exception e){
out.println(e);
}
%>

<br>
<a href="attendence.html">Visit Again</a>
</body>
</html>