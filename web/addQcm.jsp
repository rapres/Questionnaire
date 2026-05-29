<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="db.DBConnection"%>
<%@page import="java.sql.*"%>

<!DOCTYPE html>

<html>

<head>
    <title>Ajouter QCM</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
</head>

<body>
<div class="container">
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
                <a href="etudiant.jsp">
                    <i class="fa-solid fa-users"></i>
                    Étudiants
                </a>
            </li>

            <li>
                <a href="qcm.jsp" class="active">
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
                "INSERT INTO qcm (question, reponse1, reponse2, reponse3, reponse4, bonne_reponse) VALUES (?,?,?,?,?,?)"
            );

            ps.setString(1, request.getParameter("question"));
            ps.setString(2, request.getParameter("reponse1"));
            ps.setString(3, request.getParameter("reponse2"));
            ps.setString(4, request.getParameter("reponse3"));
            ps.setString(5, request.getParameter("reponse4"));
            ps.setString(6, request.getParameter("bonne_reponse"));

            ps.executeUpdate();
            response.sendRedirect("qcm.jsp?success=add");
        }
        %>
        
    <!-- CONTENT -->

    <div class="content">
            <!--h2 class="title">
                <i class="fa fa-plus-circle"></i>
                Ajouter une Question QCM
            </h2-->

            <!--form action="addQcm.jsp" method="post">

                <label>
                    Question
                </label><br>

                <textarea name="question" placeholder="Entrer la question..." required></textarea><br><br>

                <label>
                    Réponse 1
                </label><br>

                <input type="text" name="reponse1" placeholder="Réponse 1" required><br><br>    

                <label>Réponse 2</label><br>

                <input type="text" name="reponse2" placeholder="Réponse 2" required><br><br>    

                <label>Réponse 3</label><br>

                <input type="text" name="reponse3" placeholder="Réponse 3" required><br><br>    

                <label>Réponse 4</label><br>

                <input type="text" name="reponse4" placeholder="Réponse 4" required><br><br>    

                <label>Bonne Réponse</label><br>

                <select name="bonne_reponse"required>
                    <option value="1">Réponse 1</option>
                    <option value="2">Réponse 2</option>
                    <option value="3">Réponse 3</option>
                    <option value="4">Réponse 4</option>
                </select><br><br>    

                <label>Niveau</label><br>

                <select name="niveau"required>
                    <option>L1</option>
                    <option>L2</option>
                    <option>L3</option>
                    <option>M1</option>
                    <option>M2</option>
                </select><br><br>    

                <button name="save" class="btn btn-add">
                    <i class="fa fa-save"></i>
                    Ajouter la Question
                </button>

                <a href="qcm.jsp" class="btn btn-delete">
                    <i class="fa fa-arrow-left"></i>
                    Retour
                </a>

            </form-->

        </div>

    </div>

</div>


    <!-- MAIN -->

    <div class="main">

        <!-- TOPBAR -->

        <div class="topbar">

            <h1>Ajouter une question</h1>

        </div>

        <!-- FORM -->

        <div class="form-card">

            <div class="form-title">

                <h2>Formulaire d'ajout de question</h2>

            </div>

            <form class="form" action="addQcm.jsp" method="post">
                
                <div class="input-box full">
                    <label>Question</label>
                    <textarea name="question" placeholder="Entrer la question..." required></textarea>
                </div>

                <div class="input-box">
                    <label>Réponse 1</label>
                    <input type="text" name="reponse1" placeholder="Réponse 1" required>
                </div>

                <div class="input-box">
                    <label>Réponse 2</label>
                    <input type="text" name="reponse2" placeholder="Réponse 2" required>
                </div>
                
                <div class="input-box">
                    <label>Réponse 3</label>
                    <input type="text" name="reponse3" placeholder="Réponse 3" required>
                </div>

                <div class="input-box">
                    <label>Réponse 4</label>
                    <input type="text" name="reponse4" placeholder="Réponse 4" required>
                </div>

                <div class="input-box">
                    <label>Bonne réponse</label>

                    <select name="bonne_reponse" required>
                        <option value="1">Réponse 1</option>
                        <option value="2">Réponse 2</option>
                        <option value="3">Réponse 3</option>
                        <option value="4">Réponse 4</option>
                    </select>
                </div>

                <!--div class="input-box">
                    <label>Niveau</label>

                    <select name="niveau" required>
                        <option value="L1">L1</option>
                        <option value="L2">L2</option>
                        <option value="L3">L3</option>
                        <option value="M1">M1</option>
                        <option value="M2">M2</option>
                    </select>
                </div-->

            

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

        
</body>

</html>
