<%-- 
    Document   : grafica
    Created on : 13 ene 2026, 4:29:34 p. m.
    Author     : estudiante
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Resultados electorales</title>

    <!-- Enlace al CSS -->
    <link rel="stylesheet" href="estilos.css">

    <!-- Librería para la gráfica -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>

<body>

<%
    int pp = Integer.parseInt(request.getParameter("pp"));
    int psoe = Integer.parseInt(request.getParameter("psoe"));
    int ciudadanos = Integer.parseInt(request.getParameter("ciudadanos"));
    int vox = Integer.parseInt(request.getParameter("vox"));
    int pacma = Integer.parseInt(request.getParameter("pacma"));
    int podemos = Integer.parseInt(request.getParameter("podemos"));

    int total = pp + psoe + ciudadanos + vox + pacma + podemos;

    double ppP = pp * 100.0 / total;
    double psoeP = psoe * 100.0 / total;
    double ciudadanosP = ciudadanos * 100.0 / total;
    double voxP = vox * 100.0 / total;
    double pacmaP = pacma * 100.0 / total;
    double podemosP = podemos * 100.0 / total;
%>

<h1>Resultados electorales</h1>

<canvas id="grafica" width="400" height="400"></canvas>

<script>
    const ctx = document.getElementById('grafica');

    new Chart(ctx, {
        type: 'pie',
        data: {
            labels: ['PP', 'PSOE', 'Ciudadanos', 'Vox', 'PACMA', 'Podemos'],
            datasets: [{
                data: [
                    <%=pp%>, <%=psoe%>, <%=ciudadanos%>,
                    <%=vox%>, <%=pacma%>, <%=podemos%>
                ],
                backgroundColor: [
                    '#1f4fd8',
                    '#ff2d2d',
                    '#ff7043',
                    '#7cb342',
                    '#ffd54f',
                    '#6a1b9a'
                ]
            }]
        }
    });
</script>

<br>

<table border="1">
    <tr>
        <th></th>
        <th>PP</th>
        <th>PSOE</th>
        <th>Ciudadanos</th>
        <th>Vox</th>
        <th>PACMA</th>
        <th>Podemos</th>
        <th>TOTAL</th>
    </tr>
    <tr>
        <th>Votos</th>
        <td><%=pp%></td>
        <td><%=psoe%></td>
        <td><%=ciudadanos%></td>
        <td><%=vox%></td>
        <td><%=pacma%></td>
        <td><%=podemos%></td>
        <td><%=total%></td>
    </tr>
    <tr>
        <th>Porcentaje</th>
        <td><%=String.format("%.2f", ppP)%></td>
        <td><%=String.format("%.2f", psoeP)%></td>
        <td><%=String.format("%.2f", ciudadanosP)%></td>
        <td><%=String.format("%.2f", voxP)%></td>
        <td><%=String.format("%.2f", pacmaP)%></td>
        <td><%=String.format("%.2f", podemosP)%></td>
        <td>100</td>
    </tr>
</t

