<%-- 
    Document   : editQcm
    Created on : 11 avr. 2026, 18:58:40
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
        <title>Modifier une question</title>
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
        Connection con = DBConnection.getConnection();
        String id = request.getParameter("id");

        if(request.getParameter("update") != null){

        PreparedStatement ps = con.prepareStatement(
        "UPDATE qcm SET question=?,reponse1=?,reponse2=?,reponse3=?,reponse4=?,bonne_reponse=? WHERE num_quest=?"
        );

        ps.setString(1, request.getParameter("q"));
        ps.setString(2, request.getParameter("r1"));
        ps.setString(3, request.getParameter("r2"));
        ps.setString(4, request.getParameter("r3"));
        ps.setString(5, request.getParameter("r4"));
        ps.setInt(6, Integer.parseInt(request.getParameter("br")));
        /*ps.setString(7, request.getParameter("niveau"));*/
        ps.setInt(7, Integer.parseInt(id));

        ps.executeUpdate();

        response.sendRedirect("qcm.jsp");
        }

        Statement st = con.createStatement();
        ResultSet rs = st.executeQuery("SELECT * FROM qcm WHERE num_quest="+id);
        rs.next();
        %>

        <!--div class="content">
            <form method="post">
            Question:<br>
            <textarea name="q"><%=rs.getString("question")%></textarea><br>

            R1:<input name="r1" value="<%=rs.getString("reponse1")%>"><br>
            R2:<input name="r2" value="<%=rs.getString("reponse2")%>"><br>
            R3:<input name="r3" value="<%=rs.getString("reponse3")%>"><br>
            R4:<input name="r4" value="<%=rs.getString("reponse4")%>"><br>

            Bonne réponse:<input name="br" value="<%=rs.getInt("bonne_reponse")%>"><br>

            niveau: <select name="niveau" id="">
                        <option value="L1">L1</option>
                        <option value="L2">L2</option>
                        <option value="L3">L3</option>
                        <option value="M1">M1</option>
                        <option value="M2">M2</option>
                    </select>
            <button name="update">Modifier</button>
        </form>
        </div-->
        
        <div class="main">    
            <div class="form-card">

            <div class="form-title">

                <h2>Modification du question</h2>

            </div>

            <form class="form" method="post">

                
                <div class="input-box full">
                    <label>Question</label>
                    <textarea name="q"><%=rs.getString("question")%></textarea>
                </div>

                <div class="input-box">
                    <label>Réponse 1</label>
                    <input name="r1" value="<%=rs.getString("reponse1")%>">
                </div>

                <div class="input-box">
                    <label>Réponse 2</label>
                    <input name="r2" value="<%=rs.getString("reponse2")%>">
                </div>
                
                <div class="input-box">
                    <label>Réponse 3</label>
                    <input name="r3" value="<%=rs.getString("reponse3")%>">
                </div>
                
                <div class="input-box">
                    <label>Réponse 4</label>
                    <input name="r4" value="<%=rs.getString("reponse4")%>">
                </div>

                <div class="input-box">
                    <label>Bonne réponse</label>
                    <input name="br" value="<%=rs.getInt("bonne_reponse")%>">
                </div>

                <!--div class="input-box">
                    <label>Niveau</label>

                        <select name="niveau" id="">
                        <option value="L1">L1</option>
                        <option value="L2">L2</option>
                        <option value="L3">L3</option>
                        <option value="M1">M1</option>
                        <option value="M2">M2</option>
                    </select>
                </div-->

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

            <!-- BUTTONS -->

            

        </div>

    </div>

    </body>
</html>
