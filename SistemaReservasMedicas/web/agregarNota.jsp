<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    int idCita = Integer.parseInt(request.getParameter("id_cita"));
%>

<!DOCTYPE html>
<html>
<head>
    <title>Agregar Nota Médica</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<div class="container mt-5">
    <h2>Agregar Nota Médica</h2>

    <form action="AgregarNotaServlet" method="post">
        <input type="hidden" name="id_cita" value="<%= idCita %>">

        <div class="mb-3">
            <label class="form-label">Nota Médica</label>
            <textarea name="nota" class="form-control" rows="5" required></textarea>
        </div>

        <button type="submit" class="btn btn-primary w-100">Guardar Nota</button>
    </form>

    <div class="text-center mt-3">
        <a href="historialCitas.jsp">Volver</a>
    </div>
</div>

</body>
</html>
