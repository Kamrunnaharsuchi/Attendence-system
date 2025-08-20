<html>
<html>
<body>
<%@ page import="java.sql.*" %>
<%
String studentid=request.getParameter("studentid");
String studentname=request.getParameter("studentname");
String dob=request.getParameter("dob");
String pid=request.getParameter("pid");
String cell=request.getParameter("cell");

String bnamei=request.getParameter("insertB");
String bnames=request.getParameter("searchB");
String bnameu=request.getParameter("updateB");
String bnamed=request.getParameter("deleteB");
if(studentid==""){studentid="x";}
if(studentname==""){studentname="x";}
if(dob==""){dob="x";}
if(pid==""){pid="x";}
if(cell==""){cell="x";}
if(bnamei==null){bnamei="x";}
if(bnames==null){bnames="x";}
if(bnameu==null){bnameu="x";}
if(bnamed==null){bnamed="x";}

try
{
Class.forName("oracle.jdbc.driver.OracleDriver");
Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","system","a12345");
if(bnamei.equals("Insert")){
PreparedStatement ps=conn.prepareStatement("insert into student_128 values(?,?,?,?,?)");
ps.setString(1,studentid);
ps.setString(2,studentname);
ps.setString(3,pid);
ps.setString(4,dob);
ps.setString(5,cell);
ps.executeQuery();
out.println("Data Inserted successfully");
}
else if(bnames.equals("Search") && pid.length()==1)
{
Statement st=conn.createStatement();
ResultSet rs =st.executeQuery("select * from student_128");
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
    out.print("<br>");
}

}
else if(bnames.equals("Search") && pid.length()>1)
{
Statement st=conn.createStatement();
ResultSet rs =st.executeQuery("select * from student_128 where student_id='"+pid+"'");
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
    out.print("<br>");
}

}
else if(bnameu.equals("Update") && studentid.length()>1 && (studentname.length()>1))
{
PreparedStatement st=conn.prepareStatement("update student_128 set name=?, program_id = ?, date_of_birth = ?, cell_no = ? where student_id='"+studentid+"'");
st.setString(1,studentname);
st.setString(2,pid);
st.setString(3,dob);
st.setString(4,cell);
st.executeUpdate();
out.print("Data Updated based on the student Id");

}
else if(bnamed.equals("Delete") && studentid.length() >= 1){
Statement st= conn.createStatement();
ResultSet rs=st.executeQuery("Delete from student_128 where student_id='"+studentid+"'");
out.print("Data Deleted base on the student Id");
}
}
catch(Exception e){
out.println(e);
}
%>

<br>
<a href="student.html">Visit Again</a>
</body>
</html>
