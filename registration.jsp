<html>

<body>
    <%@ page import="java.sql.*" %>
        <% 
        String vuname=request.getParameter("username"); 
        String vpassword=request.getParameter("password"); 
        String vfullname=request.getParameter("fullname"); 
        String vdeptid=request.getParameter("deptid");
         String vsignup=request.getParameter("signupB"); 
         try
         {
             Class.forName("oracle.jdbc.driver.OracleDriver"); 
         Connection conn=DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","system","a12345");

            if(vsignup.equals("Sign Up"))
            {
                 PreparedStatement ps=conn.prepareStatement("insert into registration values(?,?,?,?)"); 
            ps.setString(1,vuname);
             ps.setString(2,vpassword);
              ps.setString(3,vfullname);
            ps.setString(4,vdeptid);
             ps.executeQuery();
              out.print("Registration completed  Successfully"); 
              out.print("<BR>");

            }
            else{
out.print("Registration notcompleted");
            }
            }
            catch(Exception e){
            out.println("Fill up all field for registration");
            out.print("<BR>");
            out.println("or please change your user name");
            out.print("<BR>");
            out.println("or please select depertment id properly");
            out.print("<BR>");
            out.println(e);
            }
            %>
        <a href="registration.html">Back</a>
</body>

</html>