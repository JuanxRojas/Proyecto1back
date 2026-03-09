<%@page import="logica.claseUsuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

    <head>
        <meta charset="UTF-8">
        <title>Editar Usuario</title>

        <link rel="stylesheet" href="Styles/stylesEditarUsu.css">

    </head>

    <body>

        <%
            claseUsuario usu = (claseUsuario) request.getSession().getAttribute("usuEditar");
        %>

        <section class="clientes-section">

            <div class="clientes-container">

                <div class="form-card">

                    <div class="form-header">
                        <h2 class="form-title">✏ EDITAR CLIENTE</h2>
                        <p class="form-description">
                            Modifique los datos del cliente seleccionado
                        </p>
                    </div>

                    <form action="svEditarUsuario" method="POST" class="cliente-form">

                        <div class="form-grid">

                            <div class="form-group">
                                <label class="form-label">DNI *</label>
                                <input 
                                    type="text" 
                                    name="dni" 
                                    class="form-input"
                                    value="<%=usu.getDni()%>"
                                    >
                            </div>

                            <div class="form-group">
                                <label class="form-label">NOMBRE *</label>
                                <input 
                                    type="text" 
                                    name="nombre" 
                                    class="form-input"
                                    value="<%=usu.getNombre()%>"
                                    >
                            </div>

                            <div class="form-group">
                                <label class="form-label">APELLIDOS *</label>
                                <input 
                                    type="text" 
                                    name="apellidos" 
                                    class="form-input"
                                    value="<%=usu.getApellidos()%>"
                                    >
                            </div>

                            <div class="form-group">
                                <label class="form-label">TELÉFONO *</label>
                                <input 
                                    type="text" 
                                    name="telefono" 
                                    class="form-input"
                                    value="<%=usu.getTelefono()%>"
                                    >
                            </div>

                        </div>

                        <div class="form-button-container">

                            <button type="submit" class="btn-actualizar">
                                ACTUALIZAR DATOS
                            </button>

                        </div>

                    </form>

                </div>

            </div>

        </section>

    </body>

</html>