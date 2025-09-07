<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8" />
  <title>Registro de Robos</title>
</head>
<body>
  <h1>Registro de Robo de Equipos</h1>

  <form action="${pageContext.request.contextPath}/registrarRobo" method="post">
    <label>Fecha de robo:</label>
    <input type="date" name="fecha" required><br><br>

    <label>Lugar de robo:</label>
    <input type="text" name="lugar" required><br><br>

    <label>Link de denuncia (Fiscalía):</label>
    <input type="url" name="denuncia" required><br><br>

    <h3>Artículos robados</h3>
    <div id="articulos"></div>
    <button type="button" onclick="agregarArticulo()">+ Agregar artículo</button><br><br>

    <input type="submit" value="Enviar registro">
  </form>

  <script>
    function agregarArticulo(){
      const cont = document.getElementById("articulos");
      const div = document.createElement("div");
      div.innerHTML = `
        <select name="tipo[]">
          <option value="">Seleccione...</option>
          <option value="GPS">GPS</option>
          <option value="ESTACION TOTAL">Estación Total</option>
          <option value="NIVEL DE PRECISIÓN">Nivel de Precisión</option>
          <option value="DRONE">Drone</option>
        </select>
        Marca: <input type="text" name="marca[]">
        Modelo: <input type="text" name="modelo[]">
        Serial: <input type="text" name="serial[]">
        <br><br>`;
      cont.appendChild(div);
    }
  </script>
</body>
</html>
