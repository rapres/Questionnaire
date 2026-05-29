<%@page import="java.sql.*"%>
<%@page import="db.DBConnection"%>

<%@page import="jakarta.mail.*"%>
<%@page import="jakarta.mail.internet.*"%>
<%@page import="java.util.Properties"%>

<%

    String etu = request.getParameter("num_etudiant");
    /*String matiere = request.getParameter("matiere");*/

    int note = 0;

    for(int i=1; i<=10; i++){

        String rep = request.getParameter("q"+i);
        String correct =
        request.getParameter("correct"+i);

        if(rep != null && rep.equals(correct)){
            note++;
        }
    }

    Connection con = DBConnection.getConnection();

    String annee = "2025-2026";

    PreparedStatement ps = con.prepareStatement("INSERT INTO examen(num_etudiant,annee_univ,note) VALUES(?,?,?)");

    ps.setString(1, etu);

    ps.setString(2, annee);

    ps.setInt(3, note);

    /*ps.setString(4, matiere);*/

    ps.executeUpdate();

    String nomEtudiant = "";

    String email = "";

    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery("SELECT * FROM etudiant WHERE num_etudiant='"+etu+"'");

    if(rs.next()){

        nomEtudiant =
        rs.getString("nom")+" "+
        rs.getString("prenoms");

        email =
        rs.getString("adr_email");

    }

    /*int totalMatiere = 0;

    Statement st2 = con.createStatement();

    ResultSet rs2 = st2.executeQuery(

    "SELECT SUM(note) as total FROM examen WHERE num_etudiant='"+etu+"' AND matiere='"+matiere+"'"

    );

    if(rs2.next()){

        totalMatiere = rs2.getInt("total");

    }*/

    try{
        String from = "manampisoaanjaratianapriscila@gmail.com";
        String password = "evqscxzowfokhuju";
        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        Session mailSession = Session.getInstance(
        props,

        new Authenticator(){
            protected PasswordAuthentication
            getPasswordAuthentication(){
            return new PasswordAuthentication(
            from,
            password
            );
            }
        }
        );
        Message message =
        new MimeMessage(mailSession);
        message.setFrom(new InternetAddress(from));
        message.setRecipients(
        Message.RecipientType.TO,
        InternetAddress.parse(email)
        );
        message.setSubject("Résultat Examen QCM");

        String contenu =
        "Bonjour "+nomEtudiant+",\n\n"+ "Nous vous informons que votre examen QCM a été corrigé avec succès.\n\n" + 
        "Détails du résultat:\n" + "Année Universitaire : " + annee + "\n" + 
        "Note obtenue : "+note+"/10\n"+
        "Merci pour votre participation.\n\n"+
        "Administration QCM SYSTEM";

        message.setText(contenu);

        Transport.send(message);

    }catch(Exception e){
        out.println("Email non envoyer. Vérifier votre connection.");
    }
%>

<!DOCTYPE html>

<html>

<head>
<title>Résultat</title>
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
                    <a href="index.jsp" class="active">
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
                <a href="notes.jsp">

<i class="fa fa-chart-column"></i>
Notes

</a>
            </li>
            
        </ul>

            </ul>
        </div>

    <div class="content">

        <div class="card">

            <h2 class="title">Résultat Examen</h2>

            <script>

                Swal.fire({

                icon:'success',
                title:'Examen soumis',
                text:'Votre examen a été enregistré avec succès'
                });

            </script>

            <h3>Étudiant :<%=nomEtudiant%></h3>

            <br>

            <!--h3>Matière : <!--%=matiere%></h3>

            <br-->

            <h2>Note : <%=note%>/10</h2>

            <br>

            <!--h3>Total obtenu dans cette matière : <!--%=totalMatiere%--></h3><br><br-->

            <a href="classement.jsp" class="btn btn-add" style="color:white;">Voir Classement</a>

        </div>

    </div>

</body>

</html>
