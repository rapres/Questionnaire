<%-- 
    Document   : index
    Created on : 11 avr. 2026, 18:47:24
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>


        


<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>QCM Dashboard</title>

    <!-- Font Awesome -->
    <!--link rel="stylesheet" href="css/style.css"-->
    <link rel="stylesheet" href="css/all.min.css">

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:Arial, Helvetica, sans-serif;
        }

        body{
            background:#f4f6fb;
            display:flex;
        }

        /* SIDEBAR */

        .sidebar{
            width:240px;
            height:100vh;
            background:linear-gradient(180deg,#2c3e50,#081f52);
            color:white;
            position:fixed;
            padding:25px 20px;
        }

        .logo{
            display:flex;
            align-items:center;
            gap:10px;
            margin-bottom:40px;
        }

        .logo i{
            font-size:35px;
            color:#4da3ff;
        }

        .logo h2{
            font-size:28px;
        }

        .logo p{
            font-size:13px;
            color:#cfd8ff;
        }

        .menu{
            list-style:none;
        }

        .menu li{
            margin:12px 0;
        }

        .menu a{
            display:flex;
            align-items:center;
            gap:15px;
            color:white;
            text-decoration:none;
            padding:15px;
            border-radius:12px;
            transition:0.3s;
            font-size:18px;
        }

        .menu a:hover, .menu a:active,
        .menu .active{
            background:#34495e;
        }

        .bottom-user{
            position:absolute;
            bottom:30px;
            left:20px;
            right:20px;
            background:rgba(255,255,255,0.08);
            padding:15px;
            border-radius:15px;
            display:flex;
            align-items:center;
            gap:12px;
        }

        .bottom-user img{
            width:55px;
            height:55px;
            border-radius:50%;
        }

        /* MAIN */

        .main{
            margin-left:260px;
            width:calc(100% - 260px);
            padding:25px;
        }

        /* TOPBAR */

        .topbar{
            display:flex;
            justify-content:space-between;
            align-items:center;
            margin-bottom:25px;
        }

        .search-box{
            width:40%;
            background:white;
            border-radius:12px;
            padding:12px 20px;
            display:flex;
            align-items:center;
            gap:10px;
            box-shadow:0 3px 10px rgba(0,0,0,0.05);
        }

        .search-box input{
            border:none;
            outline:none;
            width:100%;
            font-size:16px;
        }

        .top-icons{
            display:flex;
            align-items:center;
            gap:20px;
        }

        .top-icons i{
            font-size:22px;
            cursor:pointer;
            color:#333;
        }

        

        /* HERO */

        .hero{
            background:linear-gradient(90deg,#2c3e50,#3f51f3);
            border-radius:25px;
            padding:20px;
            color:white;
            display:flex;
            justify-content:space-between;
            align-items:center;
            margin-bottom:15px;
            overflow:hidden;
        }
        
        .action-card a {
            text-decoration: none;
            color: #0c1f50d7;
        }
        
        .action-card i {
            color: #0c1f50d7;
        }

        .hero-text h1{
            font-size:55px;
            margin-bottom:10px;
        }

        .hero-text p{
            font-size:20px;
            margin-bottom:25px;
            line-height:1.7;
        }

        .hero button{
            padding:15px 25px;
            border:none;
            border-radius:12px;
            background:white;
            color:#1e2dc4;
            font-size:17px;
            font-weight:bold;
            cursor:pointer;
        }

        .hero img{
            width:360px;
        }

        /* CARDS */

        .stats{
            display:grid;
            grid-template-columns:repeat(auto-fit,minmax(220px,1fr));
            gap:20px;
            margin-bottom:30px;
        }

        .card{
            background:white;
            border-radius:20px;
            padding:25px;
            box-shadow:0 4px 12px rgba(0,0,0,0.05);
            display:flex;
            align-items:center;
            gap:20px;
        }

        .card i{
            font-size:35px;
            color:white;
            padding:18px;
            border-radius:15px;
        }

        .blue{ background:#2962ff; }
        .green{ background:#00c853; }
        .orange{ background:#ff9800; }
        .purple{ background:#aa00ff; }

        .card h2{
            font-size:35px;
        }

        .card p{
            color:#666;
        }

        /* CONTENT */

        .content{
            display:grid;
            grid-template-columns:2fr 1fr;
            gap:25px;
        }

        .actions{
            background:white;
            border-radius:20px;
            margin-top: 73px;
            padding:20px;
            box-shadow:0 4px 12px rgba(0,0,0,0.05);
        }

        .actions h2{
            margin-bottom:25px;
        }

        .action-grid{
            display:grid;
            grid-template-columns:repeat(auto-fit,minmax(180px,1fr));
            gap:20px;
        }

        .action-card{
            border-radius:18px;
            padding:25px;
            color:#222;
            font-weight:bold;
        }

        .action-card i{
            font-size:35px;
            margin-bottom:15px;
        }

        .bg1{ background:#e8f0ff; }
        .bg2{ background:#e7fff0; }
        .bg3{ background:#fff7e3; }
        .bg4{ background:#ffe7f6; }

        .activity{
            display:flex;
            align-items:center;
            gap:15px;
            margin-bottom:20px;
        }

        .activity i{
            font-size:22px;
            padding:12px;
            border-radius:50%;
            color:white;
        }

        .success{ background:#00c853; }
        .info{ background:#2962ff; }
        .warning{ background:#ff9800; }

        footer{
            text-align:center;
            margin-top:30px;
            color:#777;
        }

        /* RESPONSIVE */

        @media(max-width:1100px){

            .content{
                grid-template-columns:1fr;
            }

            .hero{
                flex-direction:column;
                text-align:center;
            }

            .hero img{
                margin-top:20px;
                width:250px;
            }
        }

        @media(max-width:850px){

            .sidebar{
                width: 220px;
                height: 100vh;
                background: #2c3e50;
                color: white;
                position: fixed;
                padding-top: 20px;
            }

            .main{
                margin-left:0;
                width:100%;
            }

            .topbar{
                flex-direction:column;
                gap:20px;
            }

            .search-box{
                width:100%;
            }
        }

    </style>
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

    <!-- MAIN -->
    <div class="main">

        <!-- HERO -->
        <div class="hero">

            <div class="hero-text">

                <h1>Bienvenue dans <br>QCM SYSTEM 👋</h1>

                <p>
                    Platforme moderne de gestion
                    et d'évaluation des examens QCM.
                </p>

            </div>

            <img src="images/lampe.jpg">

        </div>

            <!-- ACTIONS -->
            <div class="actions">

                <h2>⚡ Actions rapides</h2>

                <div class="action-grid">

                    <div class="action-card bg1">
                        
                        <h3><i class="fa-solid fa-user-plus"></i><a href="addEtudiant.jsp">Ajouter Étudiant</a></h3>
                    </div>

                    <div class="action-card bg2">
                        
                        <h3><i class="fa-solid fa-file-circle-plus"></i><a href="addQcm.jsp">Créer QCM</a></h3>
                    </div>

                    <div class="action-card bg3">
                       
                        <h3><i class="fa-solid fa-rocket"></i><a href="examen.jsp">Lancer Examen</a></h3>
                    </div>

                    <div class="action-card bg4">
                        
                        <h3><a href="classement.jsp"><i class="fa-solid fa-chart-line"></i>Voir Résultats</a></h3>
                    </div>

                </div>

            </div>


        <footer>
            © 2026 QCM SYSTEM - Tous droits réservés
        </footer>

    </div>
        
</body>
</html>

