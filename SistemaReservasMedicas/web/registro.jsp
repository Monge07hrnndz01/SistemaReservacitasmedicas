<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Registro de Usuario - Sistema de Reservas</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
    <script>
        
        function toggleEspecialidad() {
            var rol = document.getElementById("rol").value;
            var espDiv = document.getElementById("especialidadDiv");
            var espInput = document.getElementById("especialidad");

            if (rol === "Medico") {
                espDiv.style.display = "block";
                espInput.required = true; 
            } else {
                espDiv.style.display = "none";
                espInput.required = false;
                espInput.value = "";
            }
        }
    </script>
</head>
<body class="bg-light">

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <h2 class="text-center mb-4">Registro de Usuario</h2>

            
            <%
                String error = request.getParameter("error");
                String msg = request.getParameter("msg");
                if (error != null && !error.isEmpty()) {
            %>
                <div class="alert alert-danger"><%= error %></div>
            <%
                }
                if (msg != null && !msg.isEmpty()) {
            %>
                <div class="alert alert-success"><%= msg %></div>
            <%
                }
            %>

          
            <form action="RegistroUsuarioServlet" method="post" accept-charset="UTF-8">
                
                <div class="mb-3">
                    <label for="nombre" class="form-label">Nombre completo</label>
                    <input type="text" class="form-control" id="nombre" name="nombre" 
                           required minlength="3">
                </div>

                <div class="mb-3">
                    <label for="correo" class="form-label">Correo electrónico</label>
                    <input type="email" class="form-control" id="correo" name="correo" 
                           required>
                </div>

                <div class="mb-3">
                    <label for="contrasena" class="form-label">Contraseña</label>
                    <input type="password" class="form-control" id="contrasena" name="contrasena" 
                           required minlength="6">
                </div>

                <div class="mb-3">
                    <label for="rol" class="form-label">Rol</label>
                    <select class="form-select" id="rol" name="rol" onchange="toggleEspecialidad()" required>
                        <option value="">Seleccione...</option>
                        <option value="Paciente">Paciente</option>
                        <option value="Medico">Médico</option>
                    </select>
                </div>

                <div class="mb-3" id="especialidadDiv" style="display:none;">
                    <label for="especialidad" class="form-label">Especialidad (solo médicos)</label>
                    <input type="text" class="form-control" id="especialidad" name="especialidad">
                </div>

                <div class="mb-3">
                    <label for="telefono" class="form-label">Teléfono</label>
                    <input type="tel" class="form-control" id="telefono" name="telefono"
                           pattern="[0-9]{8}" placeholder="Ej: 88888888">
                </div>

                <div class="mb-3">
                    <label for="direccion" class="form-label">Dirección</label>
                    <textarea class="form-control" id="direccion" name="direccion" 
                              minlength="5"></textarea>
                </div>

                <button type="submit" class="btn btn-success w-100">Registrarse</button>
            </form>

            <div class="text-center mt-3">
                <a href="login.jsp">¿Ya tienes cuenta? Inicia sesión aquí</a>
            </div>
        </div>
    </div>
</div>

</body>
</html>
