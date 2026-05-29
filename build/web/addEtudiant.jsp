<%-- 
    Document   : addEtudiant
    Created on : 11 avr. 2026, 18:51:52
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="db.DBConnection"%>
<%@page import="java.sql.*"%>

<%--response.sendRedirect("nav.jsp");--%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="css/style.css">
        <link rel="stylesheet" href="css/all.min.css">
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <title>Ajouter une nouvelle etudiant</title>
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
        if(request.getParameter("save") != null){
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO etudiant VALUES (?,?,?,?,?)"
            );

            ps.setString(1, request.getParameter("num"));
            ps.setString(2, request.getParameter("nom"));
            ps.setString(3, request.getParameter("prenoms"));
            ps.setString(4, request.getParameter("niveau"));
            ps.setString(5, request.getParameter("email"));

            ps.executeUpdate();
            response.sendRedirect("etudiant.jsp?msg=success");
        }
        %>
        
        <%
            String success = "";
            if(request.getMethod().equalsIgnoreCase("POST")) {
                try {
                    success = "ok";
                } catch(Exception e) {
                    out.println(e.getMessage());
                }
            }
        %>

    <!-- MAIN -->

    <div class="main">

        <!-- TOPBAR -->

        <div class="topbar">
            <h1>Ajouter un étudiant</h1>
        </div>

        <!-- FORM -->

        <div class="form-card">

            <div class="form-title">

                <i class="fa-solid fa-user-plus" style="background: blue; height: 60px; width: 60px; border-radius: 50%;"></i>

                <h2>Formulaire d'ajout étudiant</h2>

            </div>

            <form class="form" action="addEtudiant.jsp" method="post">
                
                <div class="input-box">
                    <label>Numéro</label>
                    <input type="text" placeholder="Entrer le numéro" name="num" maxlength="10" oninput="this.value = this.value.replace(/[^A-Za-z0-9\s]/g, '').toUpperCase()" style="text-transform: uppercase;" required>
                </div>

                <div class="input-box">
                    <label>Nom</label>
                    <input type="text" placeholder="Entrer le nom" name="nom" pattern="[A-Za-zÀ-ÿ\s]+" oninput="this.value = this.value.replace(/[^A-Za-zÀ-ÿ\s]/g, '')" style="text-transform: uppercase;" required>
                </div>
                
                <div class="input-box">
                    <label>Prénom(s)</label>
                    <input type="text" placeholder="Entrer le prénom(s)" name="prenoms" pattern="[A-Za-zÀ-ÿ\s]+" oninput="this.value = this.value.replace(/[^A-Za-zÀ-ÿ\s]/g, '')" required>
                </div>

                <div class="input-box">
                    <label>Email</label>
                    <input type="email" placeholder="Entrer l'email" name="email" required>
                </div>

                <div class="input-box">
                    <label>Niveau</label>

                    <select name="niveau" required>
                        <option>L1</option>
                        <option>L2</option>
                        <option>L3</option>
                        <option>M1</option>
                        <option>M2</option>
                    </select>
                </div>

            <!-- BUTTONS -->

            <div class="buttons">

                <button name="save" class="btn btn-save">
                    <i class="fa-solid fa-floppy-disk"></i>
                    Enregistrer
                </button>

                <button type="reset" class="btn btn-reset">
                    <i class="fa-solid fa-rotate-left"></i>
                    Réinitialiser
                </button>

            </div>

            </form>
        </div>

    </div>
<% if(success.equals("ok")) { %>
    <script>

                Swal.fire({

                icon:'success',
                title: 'Succès',
                text:'Etudiant ajouté avec succès',
                confirmButtonColor: "#1e90ff"
                });

            </script>
<% } %>
    </body>
</html>
