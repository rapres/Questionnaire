<%-- 
    Document   : notes.jsp
    Created on : 27 mai 2026, 12:00:38
    Author     : ACER
--%>

<%@page import="java.sql.*"%>
<%@page import="db.DBConnection"%>

<%

Connection con = DBConnection.getConnection();

Statement st = con.createStatement();

ResultSet rs = st.executeQuery(

"SELECT e.num_etudiant,e.nom,e.prenoms,e.niveau," +

"x.matiere,x.note,x.annee_univ,x.date_exam " +

"FROM examen x " +

"INNER JOIN etudiant e " +

"ON x.num_etudiant=e.num_etudiant " +

"ORDER BY x.date_exam DESC"

);

%>

<!DOCTYPE html>

<html>

<head>

<title>Liste des Notes</title>

<link rel="stylesheet"
href="css/style.css">

<link rel="stylesheet"
href="css/all.min.css">

</head>

<body>

<div class="container">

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
                <a href="classement.jsp">
                    <i class="fa-solid fa-trophy"></i>
                    Classement
                </a>
            </li>
            
            <li>
                <a href="notes.jsp" class="active">

<i class="fa fa-chart-column"></i>
Notes

</a>
            </li>
            
        </ul>

</div>

<div class="content">

<div class="card">

<h2 class="title">

<i class="fa fa-chart-column"></i>

Liste des Notes des Étudiants

</h2>

<div class="table-container">

<table>

<tr>

<th>Numéro</th>

<th>Nom</th>

<th>Prénoms</th>

<th>Niveau</th>

<th>Note</th>

<th>Année</th>

<th>Date</th>

</tr>

<%

int i = 1;

while(rs.next()){

%>

<tr>

<td>

<%=rs.getString("num_etudiant")%>

</td>

<td>

<%=rs.getString("nom")%>

</td>

<td>

<%=rs.getString("prenoms")%>

</td>

<td>

<%=rs.getString("niveau")%>

</td>

<td>

<%

int note = rs.getInt("note");

if(note >= 8){

%>

<span style="color:green;font-weight:bold;">

<%=note%>/10

</span>

<%

}else if(note >=5){

%>

<span style="color:orange;font-weight:bold;">

<%=note%>/10

</span>

<%

}else{

%>

<span style="color:red;font-weight:bold;">

<%=note%>/10

</span>

<%

}

%>

</td>

<td>

<%=rs.getString("annee_univ")%>

</td>

<td>

<%=rs.getString("date_exam")%>

</td>

</tr>

<%

i++;

}

%>

</table>

</div>

</div>

</div>

</div>

</body>

</html>
