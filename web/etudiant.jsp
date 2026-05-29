<%-- 
    Document   : etudiants
    Created on : 11 avr. 2026, 23:11:28
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="db.DBConnection"%>

<%
Connection con = DBConnection.getConnection();

String niveau = request.getParameter("niveau");
String search = request.getParameter("search");

if (niveau == null) niveau = "";
if (search == null) search = "";
%>

<!DOCTYPE html>
<html>
<head>
    <title>Gestion Étudiants</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>

<body>

<!-- SIDEBAR -->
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
                <a href="etudiant.jsp" class="active">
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
                <a href="notes.jsp">

<i class="fa fa-chart-column"></i>
Notes

</a>
            </li>
            
        </ul>
            
        </ul>
</div>

<!-- CONTENT -->
<div class="content">
    
    <!--%
        String msg = request.getParameter("msg");
        if(msg != null){
            if(msg.equals("success")){
    %>
            <div class="alert-success">Opération réussie</div-->
    <!--%
                }
                else if(msg.equals("delete")){
    %>
            <div class="alert alert-warning">Etudiant supprimé</div>
    <!--%
                }
                else if(msg.equals("error")){
    %>
            <div class="alert alert-error">Erreur lors de l'opération</div>
    <!--%
            }
        }
    %-->
    <div class="card">

    <h2>Liste des Étudiants</h2>

    <!-- FORM RECHERCHE -->
    <form class="form" method="get">
        

        <div class="input-box">
                    <input type="text" name="search" placeholder="Recherche un nom ou numéro"
               value="<%=search%>">
                </div>

                <div class="input-box">

                    <select name="niveau">
            <option value="">Tous niveaux</option>
            <option value="L1" <%=niveau.equals("L1")?"selected":""%>>L1</option>
            <option value="L2" <%=niveau.equals("L2")?"selected":""%>>L2</option>
            <option value="L3" <%=niveau.equals("L3")?"selected":""%>>L3</option>
            <option value="M1" <%=niveau.equals("M1")?"selected":""%>>M1</option>
            <option value="M2" <%=niveau.equals("M2")?"selected":""%>>M2</option>
        </select>
                </div>
        

        <button class="btn btn-add">Filtrer</button>
    </form>

    <br>

    <a href="addEtudiant.jsp" class="btn btn-add" style="text-decoration: none; color:white;"><i class="fa fa-plus" style="font-size: 25px;"></i> Ajouter Étudiant</a>
    <br><br>

    <hr>

    <%
    /* ==========================
       CALCUL EFFECTIF TOTAL
    ========================== */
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

    if(rsCount.next()){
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

    <hr>

    <%
    /* ==========================
       REQUETE PRINCIPALE
    ========================== */
    String sql = "SELECT * FROM etudiant WHERE 1=1";

    if (!search.equals("")) {
        sql += " AND (nom LIKE '%"+search+"%' OR num_etudiant LIKE '%"+search+"%')";
    }
    if (!niveau.equals("")) {
        sql += " AND niveau='"+niveau+"'";
    }

    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery(sql);
    %>

    <table>
        <!--script>
            
                Swal.fire({

                icon:'success',
                title:'Enregistrement etudiant',
                text:'Ajout de nouvel etudiant enregistré avec succès'
                });

            </script-->
    <tr>
        <th>Num</th>
        <th>Nom</th>
        <th>Prénoms</th>
        <th>Niveau</th>
        <th>Email</th>
        <th>Actions</th>
    </tr>

    <%
    if(!rs.isBeforeFirst()){
    %>
    <tr>
        <td colspan="6" style="text-align:center;">Aucun étudiant trouvé</td>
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
            <a class="btn edit"
               href="editEtudiant.jsp?id=<%=rs.getString("num_etudiant")%>">
               <i class="fa-solid fa-pen-to-square" style="color: #1e90ff; font-size: 25px;"></i>
            </a>

            <a class="btn delete"
               href="deleteEtudiant.jsp?id=<%=rs.getString("num_etudiant")%>"
               onclick="return confirm('Voulez-vous supprimer cette etudiant?')">
               <i class="fa-solid fa-trash" style="color: #e74c3c; font-size: 25px;"></i>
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

<script>
            function confirmDelete(event, url){
                event.preventDefault();

                Swall.fire({
                    title: 'Supprimer ?',
                    text: "Cette action est irréversible !",
                    icon: 'warning',
                    showCancelButton: true,
                    confirmButtonText: 'Oui, supprimer',
                    cancelButtonText: 'Annuler'
                })then((result) => {
                    if(result.isConfirmed){
                        window.location.href = url;
                    }
                });
            }
        </script>

</body>
</html>