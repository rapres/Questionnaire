<%-- 
    Document   : qcm
    Created on : 11 avr. 2026, 18:55:14
    Author     : ACER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="db.DBConnection"%>
<!DOCTYPE html>

    <%
    Connection con = DBConnection.getConnection();
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM qcm ORDER BY num_quest DESC");
    %>

    
<html>
    <head>
        <link rel="stylesheet" href="css/style.css">
        <link rel="stylesheet" href="css/all.min.css">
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

    <div class="content">

        <div class="card">
        <h2>Gestion QCM</h2>

        <a class="btn btn-add" href="addQcm.jsp" style="text-decoration: none; color: white;"><i class="fa-solid fa-plus" style="font-size:25px;"></i> Ajouter question</a>

        <!--button class="btn btn-add" onclick="openModal()">
            <i class="fa-solid fa-plus"></i> Ajouter QCM
        </button-->
        
        
        <br><br>

        <table>
            <tr>
                <th style="height: 5%; width: 0%;">Question</th>
                <th style="height: 5%; width: 8%;">R1</th>
                <th style="height: 5%; width: 8%;">R2</th>
                <th style="height: 5%; width: 8%;">R3</th>
                <th style="height: 5%; width: 8%;">R4</th>
                <!--th style="height: 5%; width: 0%;">Bonne reponse</th-->
                <!--th style="height: 5%; width: 0%;">Niveau</th-->
                <th style="height: 5%; width: 20%;">Actions</th>
            </tr>

            <%
            while(rs.next()){
            %>

            <tr>
                <td><%=rs.getString("question")%></td>
                <td><%=rs.getString("reponse1")%></td>
                <td><%=rs.getString("reponse2")%></td>
                <td><%=rs.getString("reponse3")%></td>
                <td><%=rs.getString("reponse4")%></td>
                <!--td><%=rs.getString("bonne_reponse")%></td-->
                <!--td><%=rs.getString("niveau")%></td-->

                <td>
                    <a class="btn edit" href="editQcm.jsp?id=<%=rs.getInt("num_quest")%>"><i class="fa-solid fa-pen-to-square" style="color: #1e90ff; font-size: 25px;"></i></a>

                    <a class="btn delete"
                    href="deleteQcm.jsp?id=<%=rs.getInt("num_quest")%>"
                    onclick="return confirm('Voulez-vous supprimer cette question ?')">
                        <i class="fa-solid fa-trash" style="color: #e74c3c; font-size: 25px;"></i>
                    </a>
                </td>
            </tr>

            <% } %>

        </table>

    </div>
    </div>

            <div class="modal" id="qcmModal">
                <div class="modal-content">
                    <span class="close" onclick="closeModal()">&times;</span>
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

                <div class="input-box">
                    <label>Niveau</label>

                    <select name="niveau" required>
                        <option value="L1">L1</option>
                        <option value="L2">L2</option>
                        <option value="L3">L3</option>
                        <option value="M1">M1</option>
                        <option value="M2">M2</option>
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
            </div>
            
                <%
                    String success = request.getParameter("success");
                    if(success != null){
                    if(success.equals("add")){
    %>
    
    
    
            <script>
                
                Swal.fire({
                    icon: 'success',
                    title: 'Succès',
                    text: 'Question ajoutée avec succès',
                    confirmButtonColor: '#2563eb'
                });
                
                function openModal() {
                    document.getElementById("qcmModal").style.display="flex";
                }

                function closeModal() {
                    document.getElementById("qcmModal").style.display="none";
                }
                
                window.onclick = function(event) {
                    let modal = document.getElementById("qcmModal");
                    if(event.target == modal) {
                        closeModal();
                    }
                }
            </script>
            
            <%
        }
    }
    %>
    </body>
</html>
