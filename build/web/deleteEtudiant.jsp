<%-- 
    Document   : deleteEtudiant
    Created on : 11 avr. 2026, 18:54:19
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="db.DBConnection"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    </head>
    <body>
        
        <%
        Connection con = DBConnection.getConnection();
        String id = request.getParameter("num_etudiant");

        PreparedStatement ps = con.prepareStatement(
            "DELETE FROM etudiant WHERE num_etudiant=?"
        );
        ps.setString(1, id);
        ps.executeUpdate();

        response.sendRedirect("etudiant.jsp?msg=delete");
        %>

    </body>
</html>
