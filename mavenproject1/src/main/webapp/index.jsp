<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Formulario de Prueba</title>
        <link rel="stylesheet" href="Styles/styles.css"/>
    </head>
    <%
String msg = request.getParameter("msg");

if("agregado".equals(msg)){
%>
<script>
alert("Usuario agregado con éxito");
</script>
<%
}

%>

    <body>

        <section class="clientes-section">

    <div class="clientes-container">

        <div class="clientes-header">
            <h1 class="clientes-title">⚡ GESTIÓN DE CLIENTES ⚡</h1>
            <div class="clientes-divider"></div>
        </div>

        <div class="form-card">

            <h2 class="form-title">NUEVO CLIENTE </h2>

            <form action="svUsuarios" method="POST" class="cliente-form">

                <div class="form-grid">

                    <div class="form-group">
                        <label class="form-label">DNI *</label>
                        <input type="text" name="dni" class="form-input" placeholder="12345678X" required>
                    </div>

                    <div class="form-group">
                        <label class="form-label">NOMBRE *</label>
                        <input type="text" name="nombre" class="form-input" placeholder="Juan" required>
                    </div>

                    <div class="form-group">
                        <label class="form-label">APELLIDOS *</label>
                        <input type="text" name="apellidos" class="form-input" placeholder="Pérez Gómez" required>
                    </div>

                    <div class="form-group">
                        <label class="form-label">TELÉFONO *</label>
                        <input type="text" name="telefono" class="form-input" placeholder="+66 666 666 666" required>
                    </div>

                </div>

                <div class="form-button-container">
                    <button type="submit" class="btn-agregar">+ AGREGAR</button>
                </div>

            </form>

        </div>

    </div>

</section>

      <section class="clientes-section">

    <div class="clientes-container">

        <div class="form-card">

            <h2 class="form-title">LISTA DE USUARIOS</h2>

            <p class="form-description">
                Para ver los usuarios registrados en el sistema presione el botón.
            </p>

            <form action="svUsuarios" method="GET" class="cliente-form">

                <div class="form-button-container">
                    <button type="submit" class="btn-mostrar">
                        MOSTRAR USUARIOS
                    </button>
                </div>

            </form>

        </div>

    </div>

</section>
        
        <section class="clientes-section">

    <div class="clientes-container">

        <div class="form-card">

            <h2 class="form-title">ELIMINAR USUARIO</h2>

            <p class="form-description">
                Ingrese el ID del usuario que desea eliminar
            </p>

            <form action="svEliminarUsuario" method="POST" class="cliente-form" onsubmit="return validarEliminar()">

                <div class="form-grid">

                    <div class="form-group">
                        <label class="form-label">ID USUARIO *</label>
                        <input type="text" name="id_usuario" class="form-input" placeholder="Ej: 5" required>
                    </div>

                </div>

                <div class="form-button-container">
                    <button type="submit" class="btn-eliminar">ELIMINAR</button>
                </div>

            </form>

        </div>

    </div>

</section>
        
        <section class="clientes-section">

    <div class="clientes-container">

        <div class="form-card">

            <h2 class="form-title">EDITAR USUARIO</h2>

            <p class="form-description">
                Ingrese el ID del usuario que desea editar
            </p>

            <form action="svEditarUsuario" method="GET" class="cliente-form">

                <div class="form-grid">

                    <div class="form-group">
                        <label class="form-label">ID USUARIO *</label>
                        <input type="text" name="id_usuarioEditar" class="form-input" placeholder="Ej: 3">
                    </div>

                </div>

                <div class="form-button-container">
                    <button type="submit" class="btn-editar">EDITAR</button>
                </div>

            </form>

        </div>

    </div>

</section>
        
        <script src="js/logic.js"></script>
    </body>
</html>