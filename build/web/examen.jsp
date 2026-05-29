<%@page import="java.sql.*"%>
<%@page import="db.DBConnection"%>

<!DOCTYPE html>
<html>
<head>

    <title>Passer Examen</title>

    <link rel="stylesheet" href="css/style.css">

    <link rel="stylesheet" href="css/all.min.css">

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
                <a href="examen.jsp" class="active">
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

    <div class="content">

        <div class="card" style="background: white;">

            <h2 class="title">

                <i class="fa fa-file-pen" style="color: black; margin-right: 30px;"></i>
                Passer un examen

            </h2>

            <img src="images/question.jpg" alt="Question">
            
            <form class="form" action="startExam.jsp" method="post">
                <div class="input-box">
                   
                <label>Étudiant</label>

                <select name="num_etudiant" required>

                    <option value="">
                        -- Choisir étudiant --
                    </option>

                    <%

                    Connection con = DBConnection.getConnection();

                    Statement st = con.createStatement();

                    ResultSet rs = st.executeQuery(
                    "SELECT * FROM etudiant");

                    while(rs.next()){

                    %>

                    <option value="<%=rs.getString("num_etudiant")%>">

                        <%=rs.getString("nom")%>
                        <%=rs.getString("prenoms")%>

                        (
                        <%=rs.getString("niveau")%>
                        )

                    </option>

                    <%
                    }
                    %>

                </select>
                    </div>

                    <div class="input-box">
                    <label>Année Universitaire</label>
                    <input name="annee" value="2025-2026" type="text"><!-- comment -->
                </div>
                
                <!--div class="input-box">
                <label>Matière</label>

                <select name="matiere" required>

                    <option>Programmation Java</option>
                    <option>Base de Données</option>
                    <option>Réseau</option>
                    <option>Algorithmique</option>
                    <option>Système</option>

                </select>
                </div-->

                <button class="btn btn-add" style="background: #2ecc71; color: white;">

                    <i class="fa fa-play" style="font-size: 20px;"></i>
                    Commencer Examen

                </button>

            </form>

        </div>

    </div>

</div>

</body>
</html>
