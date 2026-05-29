<%-- 
    Document   : editEtudiant
    Created on : 11 avr. 2026, 18:53:12
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="db.DBConnection"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/style.css">
        <link rel="stylesheet" href="css/all.min.css">
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <title>Modifier l'etudiant</title>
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
        
        <%
        Connection con = DBConnection.getConnection();
        String id = request.getParameter("id");

        if(request.getParameter("update") != null){
            PreparedStatement ps = con.prepareStatement(
                "UPDATE etudiant SET nom=?, prenoms=?, niveau=?, adr_email=? WHERE num_etudiant=?"
            );

            ps.setString(1, request.getParameter("nom"));
            ps.setString(2, request.getParameter("prenoms"));
            ps.setString(3, request.getParameter("niveau"));
            ps.setString(4, request.getParameter("email"));
            ps.setString(5, id);

            ps.executeUpdate();
            response.sendRedirect("etudiant.jsp");
        }

        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM etudiant WHERE num_etudiant='"+id+"'");
        rs.next();
        %>

        <!--div class="content">
            <form method="post">
            Nom: <input name="nom" value="<%=rs.getString("nom")%>"><br>
            Prénoms: <input name="prenoms" value="<%=rs.getString("prenoms")%>"><br>

            Niveau:
            <select name="niveau">
                <option><%=rs.getString("niveau")%></option>
                <option>L1</option><option>L2</option><option>L3</option><option>M1</option><option>M2</option>
            </select><br>

            Email: <input name="email" value="<%=rs.getString("adr_email")%>"><br>

            <button name="update">Modifier</button>
        </form>
        </div-->
        
        <div class="main">

        <!-- TOPBAR -->

        <div class="topbar">

            <h1>Modifier un étudiant</h1>

        </div>

        <!-- FORM -->

        <div class="form-card">

            <div class="form-title">

                <h2>Formulaire modification étudiant</h2>

            </div>

            <form class="form" method="post">
                <div class="input-box">
                    <label>Numéro</label>
                    <input name="num_etudiant" value="<%=rs.getString("num_etudiant")%>" readonly>
                </div>
                
                <div class="input-box">
                    <label>Nom</label>
                    <input name="nom" value="<%=rs.getString("nom")%>" required>
                </div>

                <div class="input-box">
                    <label>Prénom(s)</label>
                    <input name="prenoms" value="<%=rs.getString("prenoms")%>" required>
                </div>
                
                 <div class="input-box">
                    <label>Email</label>
                    <input type="email" name="email" value="<%=rs.getString("adr_email")%>" required>
                </div>

                <div class="input-box">
                    <label>Niveau</label>

                    <select name="niveau">
                <option><%=rs.getString("niveau")%></option>
                <option>L1</option><option>L2</option><option>L3</option><option>M1</option><option>M2</option>
            </select>
                </div>

                <div class="buttons">

                    <button name="update" class="btn btn-save">
                    <i class="fa-solid fa-floppy-disk"></i>
                    Enregistrer
                </button>

                <button class="btn btn-reset">
                    <i class="fa-solid fa-rotate-left"></i>
                    Réinitialiser
                </button>

            </div>

                            </form>
        </div>


            <!-- BUTTONS -->

            

    </div>


    </body>
</html>
