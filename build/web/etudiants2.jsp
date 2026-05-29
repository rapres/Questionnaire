<%-- 
    Document   : etudiant
    Created on : 11 avr. 2026, 18:49:13
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="db.DBConnection"%>

    <%
        Connection con = DBConnection.getConnection();
        /*if(con == null){
            out.println("Connexion échoué !");
            return;
        }
        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM etudiant");
                
                while (rs.next()){
                    out.println("Num: " + rs.getString("num_etudiant") + " <br>");
                }*/
        String niveau = request.getParameter("niveau");
        String search = request.getParameter("search");
        if (niveau == null) niveau = "";
        if (search == null) search = "";
    %>

    <!DOCTYPE html>
    <html>
        <head>
            <link rel="stylesheet" href="css/style.css">
        </head>
    <body>

        <div class="sidebar">
            <a href="index.jsp">Accueil</a>
        </div>
        
        <div class="sidebar">
            <h3 style="text-align:center;">Gestion QCM</h3>
            <a href="index.jsp">Accueil</a>
            <a href="etudiant.jsp">Étudiants</a>
            <a href="qcm.jsp">QCM</a>
            <a href="examen.jsp">Examen</a>
            <a href="classement.jsp">Classement</a>
        </div>

        <div class="content">
            <div class="card">

            <h2>Liste Étudiants</h2>

            <form method="get">
                <input type="text" name="search" placeholder="Nom ou numéro" value="<%=search%>">
                <select name="niveau">
                    <option value="">Tous niveaux</option>
                    <option value="L1"<%=niveau.equals("L1")?"selected":""%>">L1</option>
                    <option value="L2"<%=niveau.equals("L2")?"selected":""%>">L2</option>
                    <option value="L3"<%=niveau.equals("L3")?"selected":""%>">L3</option>
                    <option value="M1"<%=niveau.equals("M1")?"selected":""%>">M1</option>
                    <option value="M2"<%=niveau.equals("M2")?"selected":""%>">M2</option>
                </select>
                <button class="btn btn-add">Filtrer</button>
            </form>

            <br>

            <a href="addEtudiant.jsp" class="btn btn-add">Ajouter Etudiant</a>

            <%
                // COMPTER L'EFFECTIF TOTAL
                int total = 0;
                
                String sqlCount = "SELECT COUNT(*) FROM etudiant WHERE 1=1";

                if (!search.equals("")) {
                    sqlCount += " AND (nom LIKE '%"+search+"%' OR num_etudiant LIKE '%"+search+"%')";
                }
                if (!niveau.equals("")) {
                    sqlCount += " AND niveau='"+niveau+"'";
                }

                Statement stCount = con.createStatement();
                ResultSet rsCount = stCount.executeQuery(sqlCount);
                
                if (rsCount.next()){
                    total = rsCount.getInt(1);
                }
                %>
                
                <h3>
                    Total des étudiants
                    <% if(niveau.equals("")) { %>
                        (Tous niveaux)
                    <% } else { %>
                        en <%=niveau%>
                    <% } %>
                    : <%=total%>
                </h3>
                
                <%
                // Recherche ET REQUETE PRINCIPALE
                String sql = "SELECT * FROM etudiant WHERE 1=1";
                
                if (!search.equals("")) {
                    sql += " AND (nom LIKE '%"+search+"%' OR num_etudiant LIKE '%"+search+"%')";
                }
                if (!niveau.equals("")) {
                    sql += " AND niveau='"+niveau+"'";
                }

                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery(sqlCount);
                %>
                
            <table border="1">
                <tr>
                    <th>Num</th><th>Nom</th><th>Prénoms</th><th>Niveau</th><th>Email</th><th>Actions</th>
                </tr>

                <%--
                Statement stCon = con.createStatement();
                ResultSet rsCon = stCon.executeQuery("SELECT * FROM etudiant WHERE niveau=?");
                rsCon.setString(1, niveau);

                while (rsCon.next()){
                --%>
                
                <%
                    if(!rs.isBeforeFirst()){
                %>
                
                <tr>
                    <td colspan="6" style="text-align: center;">Aucune étudiant trouvé</td>
                </tr>
                
                <%
                    } else {
                while(rs.next()){
                %>
                
                <tr>
                    <td><%=rs.getString("num_etudiant")%></td>
                    <td><%=rs.getString("nom")%></td>
                    <td><%=rs.getString("prenoms")%></td>
                    <td><%=rs.getString("niveau")%></td>
                    <td><%=rs.getString("adr_email")%></td>

                    <td>
                        <a class="btn btn-edit" href="editEtudiant.jsp?id=<%=rs.getString("num_etudiant")%>">Modifier</a>

                        <a class="btn btn-delete" 
                        href="deleteEtudiant.jsp?id=<%=rs.getString("num_etudiant")%>"
                        onclick="return confirm('Confirmer suppression ?')">
                        Supprimer
                        </a>
                    </td>
                </tr>

                <% 
                    }
                    }
                %>

            </table>

        </div>
        </div>

        </body>
    </html>

