<%-- 
    Document   : startExam
    Created on : 11 avr. 2026, 19:02:30
    Author     : ACER
--%>

<%@page import="java.sql.*"%>
<%@page import="db.DBConnection"%>

<%

    String etu = request.getParameter("num_etudiant");

    String matiere = request.getParameter("matiere");

    Connection con = DBConnection.getConnection();

    String niveau = "";

    Statement stNiv = con.createStatement();

    ResultSet rsNiv = stNiv.executeQuery(
    "SELECT niveau FROM etudiant WHERE num_etudiant='"+etu+"'"
    );

    if(rsNiv.next()){

        niveau = rsNiv.getString("niveau");

    }

    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery(

    "SELECT * FROM qcm WHERE niveau='"+niveau+"' ORDER BY RAND() LIMIT 10"

    );

%>

<!DOCTYPE html>
<html>

    <head>

        <title>Examen</title>

        <link rel="stylesheet" href="css/style.css">
        <link rel="stylesheet" href="css/all.min.css">

        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    </head>

    <body>
    <div class="container">
        <!-- SIDEBAR-->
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

            <div id="timer">
                ? Temps restant : 7:00
            </div>

            <div class="card">
                <form id="examForm" action="resultExam.jsp" method="post">
                    <input type="hidden" name="num_etudiant" value="<%=etu%>">
                    <input type="hidden" name="matiere" value="<%=matiere%>">
                    <%
                        int numero = 1;
                        while(rs.next()){
                    %>

                    <div class="questiion-box">

                        <h3>Question <%=numero%></h3>

                        <p><%=rs.getString("question")%></p>

                        <input type="radio" name="q<%=numero%>" value="1"> <%=rs.getString("reponse1")%> <br><br>

                        <input type="radio" name="q<%=numero%>" value="2"> <%=rs.getString("reponse2")%> <br><br>

                        <input type="radio" name="q<%=numero%>" value="3"> <%=rs.getString("reponse3")%> <br><br>

                        <input type="radio" name="q<%=numero%>" value="4"> <%=rs.getString("reponse4")%>
                    </div>

                    <input type="hidden" name="correct<%=numero%>" value="<%=rs.getString("bonne_reponse")%>">

                    <%
                        numero++;
                        }
                    %>

                    <button class="btn btn-add full">Soumettre l'examen</button>

                </form>
            </div>
        </div>
    </div>



</form>


        <script>
            let duration = 7 * 60;
            let timer = duration;
            let interval = setInterval(function(){
                let minutes = Math.floor(timer / 60);
                let seconds = timer % 60;
                minutes = minutes < 7 ? "0"+minutes : minutes;
                seconds = seconds < 7 ? "0"+seconds : seconds;
                document.getElementById("timer").innerHTML = "? Temps restant : " + minutes + ":" + seconds;
                timer--;

                if(timer < 0){
                    clearInterval(interval);
                    Swal.fire({
                        icon:'warning',
                        title:'Temps écoulé',
                        text:'Votre examen sera soumis automatiquement'
                    }).then(()=>{
                        document.getElementById("examForm").submit();
                    });
                }
            },1000);

        </script>

    
    </body>
</html>