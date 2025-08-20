
<html>
<body>
<%@ page import="java.sql.*" %>
<%
String did = request.getParameter("deptid");
String dname = request.getParameter("deptname");

String bnamei = request.getParameter("insertB");
String bnames = request.getParameter("searchB");
String bnameu = request.getParameter("updateB");
String bnamed = request.getParameter("deleteB");

if (did == null || did.trim().isEmpty()) { did = "x"; }
if (dname == null || dname.trim().isEmpty()) { dname = "x"; }
if (bnamei == null) { bnamei = "x"; }
if (bnames == null) { bnames = "x"; }
if (bnameu == null) { bnameu = "x"; }
if (bnamed == null) { bnamed = "x"; }

try {
    Class.forName("oracle.jdbc.driver.OracleDriver");
    Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "system", "a12345");

    if (bnamei.equals("Insert")) {
        PreparedStatement ps = conn.prepareStatement("INSERT INTO department_128 (dept_id, dept_name) VALUES (?, ?)");
        ps.setString(1, did);
        ps.setString(2, dname);
        ps.executeUpdate();
        out.println("Data Inserted Successfully");
    } else if (bnames.equals("Search")) {
        Statement st = conn.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM department_128");
        while (rs.next()) {
            out.print(rs.getString(1));
            out.print(" , ");
            out.print(rs.getString(2));
            out.print("<br>");
        }
    } else if (bnameu.equals("Update") && did.length() > 1 && dname.length() > 1) {
        PreparedStatement ps = conn.prepareStatement("UPDATE department_128 SET dept_name = ? WHERE dept_id = ?");
        ps.setString(1, dname);
        ps.setString(2, did);
        ps.executeUpdate();
        out.println("Data updated based on the Department ID.");
    } else if (bnamed.equals("Delete") && did.length() > 1) {
        PreparedStatement ps = conn.prepareStatement("DELETE FROM department_128 WHERE dept_id = ?");
        ps.setString(1, did);
        ps.executeUpdate();
        out.println("Data deleted base on the Department ID.");
    }
} catch (Exception e) {
    out.println("Error: " + e);
}
%>
</br>
<a href="department.html"> Insert Again</a>
</body>
</html>