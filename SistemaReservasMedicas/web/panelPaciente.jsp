<html>
<head>
    <title>Panel del Paciente - Sistema de Reservas</title>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<%
    
    if (session == null || session.getAttribute("rol") == null || !"Paciente".equals(session.getAttribute("rol"))) {
        String errorMsg = java.net.URLEncoder.encode("Acceso no autorizado", "UTF-8");
        response.sendRedirect("login.jsp?error=" + errorMsg);
        return;
    }
    String nombre = (String) session.getAttribute("nombre");
%>


<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container-fluid">
    <a class="navbar-brand" href="panelPaciente.jsp">Sistema de Reservas</a>
    <div class="collapse navbar-collapse">
      <ul class="navbar-nav ms-auto">

        <li class="nav-item">
            <a class="nav-link" href="agendarCita.jsp">Agendar Cita</a>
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
    <h2 class="mb-4">Bienvenido, <%= nombre %> (Paciente)</h2>

    <div class="card mb-3">
        <div class="card-body">
            <h5 class="card-title">Agendar nueva cita</h5>
            <p class="card-text">Selecciona la especialidad, fecha y hora para tu cita médica.</p>
            <a href="agendarCita.jsp" class="btn btn-primary">Agendar Cita</a>
        </div>
    </div>

    <div class="card mb-3">
        <div class="card-body">
            <h5 class="card-title">Historial de citas</h5>
            <p class="card-text">Consulta tus citas pasadas, futuras y canceladas.</p>
            <a href="historialCitas.jsp" class="btn btn-secondary">Ver Historial</a>
        </div>
    </div>

    <div class="text-end mt-4">
   
    <div class="text-end mt-4">
        <form action="LogoutServlet" method="post" class="d-inline">
            <button type="submit" class="btn btn-danger">Cerrar Sesión</button>
        </form>
    </div>
</div>

</body>
</html>
