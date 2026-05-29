<%@page import="java.sql.*"%>
<%@page import="db.DBConnection"%>

<%
Connection con = DBConnection.getConnection();
Statement st = con.createStatement();
ResultSet rs = st.executeQuery("SELECT * FROM etudiant");
%>

<h2>Passer Examen QCM</h2>

<form method="post" action="startExam.jsp">

Étudiant:
<select name="etudiant">

<% while(rs.next()){ %>
<option value="<%=rs.getString("num_etudiant")%>">
<%=rs.getString("nom")%> <%=rs.getString("prenoms")%>
</option>
<% } %>

</select>

Année universitaire:
<input name="annee" value="2025-2026">

<button>Lancer examen</button>
</form>
