<%-- 
    Document   : classement
    Created on : 11 avr. 2026, 19:04:05
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="db.DBConnection"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/style.css">
        <link rel="stylesheet" href="css/all.min.css">
        <title>Classement</title>
    </head>
    <body>

        <div class="sidebar">
            
            <div class="logo">
            <i class="fa-solid fa-graduation-cap"></i>

            <div>
                <h2>QCM SYSTEM</h2>
                <p>Gestion des examens</p>
            </div>
        </div>
            <ul class="menu">

            <li>
                <a href="index.jsp">
                    <i class="fa-solid fa-house"></i>
                    Accueil
                </a>
            </li>

            <li>
                <a href="etudiant.jsp">
                    <i class="fa-solid fa-users"></i>
                    Étudiants
                </a>
            </li>

            <li>
                <a href="qcm.jsp">
                    <i class="fa-solid fa-book"></i>
                    QCM
                </a>
            </li>

            <li>
                <a href="examen.jsp">
                    <i class="fa-solid fa-file-pen"></i>
                    Examens
                </a>
            </li>

<li>
                <a href="classement.jsp" class="active">
                    <i class="fa-solid fa-trophy"></i>
                    Classement
                </a>
            </li>
            
            <li>
                <a href="notes.jsp">

<i class="fa fa-chart-column"></i>
Notes

</a>
            </li>
            
        </ul>
        </div>
        
        <%
        Connection con = DBConnection.getConnection();

        String sql =
        "SELECT e.num_etudiant, et.nom, et.prenoms, SUM(e.note) as total " +
        "FROM examen e JOIN etudiant et ON e.num_etudiant = et.num_etudiant " +
        "GROUP BY e.num_etudiant, et.nom, et.prenoms ORDER BY total DESC";

        ResultSet rs = con.createStatement().executeQuery(sql);
        %>

        <div class="content">
            <div class="card">
            <h2>Classement des étudiants</h2>

                <div class="result">
                    <center><img src="images/result.jpg" alt="resultat"></center>
                    
                </div>
        <table>
            <tr>
                <th>Rang</th>
                <th>Nom</th>
                <th>Prénoms</th>
                <th>Total points</th>
            </tr>

            <%
            int r = 1;
            while(rs.next()){
            %>

            <tr>
                <td><%=r++%></td>
                <td><%=rs.getString("nom")%></td>
                <td><%=rs.getString("prenoms")%></td>
                <td><%=rs.getInt("total")%></td>
            </tr>

       
        </div>
        
            <% } %>

        </table>
        </div>

    </body>
</html>
