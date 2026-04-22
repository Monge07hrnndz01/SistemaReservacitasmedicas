<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Panel del Médico - Sistema de Reservas</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<%
    
    if (session == null || session.getAttribute("rol") == null || !"Medico".equals(session.getAttribute("rol"))) {
        String errorMsg = java.net.URLEncoder.encode("Acceso no autorizado", "UTF-8");
        response.sendRedirect("login.jsp?error=" + errorMsg);
        return;
    }
    String nombre = (String) session.getAttribute("nombre");
%>


<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container-fluid">
    <a class="navbar-brand" href="panelMedico.jsp">Sistema de Reservas</a>
    <div class="collapse navbar-collapse">
      <ul class="navbar-nav ms-auto">

        <li class="nav-item">
            <a class="nav-link" href="definirHorarios.jsp">Definir Horarios</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="gestionarCitas.jsp">Gestionar Citas</a>
        </li>

        <li class="nav-item">
            <a class="nav-link" href="historialCitas.jsp">Historial</a>
        </li>

       
        <li class="nav-item">
            <a class="nav-link" href="notificaciones.jsp">Notificaciones</a>
        </li>

      </ul>
    </div>
  </div>
</nav>

<div class="container mt-5">
    <h2 class="mb-4">Bienvenido, Dr(a). <%= nombre %> (Médico)</h2>

    <div class="card mb-3">
        <div class="card-body">
            <h5 class="card-title">Definir horarios de atención</h5>
            <p class="card-text">Configura tus bloques de tiempo disponibles para citas.</p>
            <a href="definirHorarios.jsp" class="btn btn-primary">Definir Horarios</a>
        </div>
    </div>

    <div class="card mb-3">
        <div class="card-body">
            <h5 class="card-title">Gestionar citas</h5>
            <p class="card-text">Visualiza las citas solicitadas y acepta, rechaza o reprograma según sea necesario.</p>
            <a href="gestionarCitas.jsp" class="btn btn-secondary">Gestionar Citas</a>
        </div>
    </div>

    <div class="card mb-3">
        <div class="card-body">
            <h5 class="card-title">Historial de pacientes</h5>
            <p class="card-text">Accede al historial de consultas de tus pacientes y agrega notas médicas.</p>
            <a href="historialCitas.jsp" class="btn btn-info">Ver Historial</a>
        </div>
    </div>

    
    <div class="text-end mt-4">
        <form action="LogoutServlet" method="post" class="d-inline">
            <button type="submit" class="btn btn-danger">Cerrar Sesión</button>
        </form>
    </div>
</div>

</body>
</html>
