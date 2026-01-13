<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Resultados electorales</title>
</head>

<body>

<h1 style="text-align:center">Resultados electorales</h1>
<p style="text-align:center">Introduzca el número de votos de los partidos políticos</p>

<br>

<center>
<form action="grafica.jsp" method="get">

    <label for="pp">PP</label>
    <input id="pp" name="pp" type="number" min="0" value="4356023">
    <br><br>

    <label for="psoe">PSOE</label>
    <input id="psoe" name="psoe" type="number" min="0" value="7480755">
    <br><br>

    <label for="ciudadanos">Ciudadanos</label>
    <input id="ciudadanos" name="ciudadanos" type="number" min="0" value="4136600">
    <br><br>

    <label for="vox">Vox</label>
    <input id="vox" name="vox" type="number" min="0" value="2677173">
    <br><br>

    <label for="pacma">PACMA</label>
    <input id="pacma" name="pacma" type="number" min="0" value="326045">
    <br><br>

    <label for="podemos">Podemos</label>
    <input id="podemos" name="podemos" type="number" min="0" value="3732929">
    <br><br><br>

    <button type="submit">Ver gráfica</button>

</form>
</center>

</body>
</html>


 
