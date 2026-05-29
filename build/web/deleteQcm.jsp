<%-- 
    Document   : deleteQcm
    Created on : 11 avr. 2026, 18:59:49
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
        String id = request.getParameter("id");

        PreparedStatement ps = con.prepareStatement(
        "DELETE FROM qcm WHERE num_quest=?"
        );

        ps.setInt(1, Integer.parseInt(id));
        ps.executeUpdate();

        response.sendRedirect("qcm.jsp");
        %>

    </body>
</html>
