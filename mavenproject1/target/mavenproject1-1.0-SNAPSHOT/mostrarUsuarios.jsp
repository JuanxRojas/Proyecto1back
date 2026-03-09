<%@page import="java.util.List"%>
<%@page import="logica.claseUsuario"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>

        <meta charset="UTF-8">
        <title>Lista de Usuarios</title>

        <link rel="stylesheet" href="Styles/stylesMostrarUsu.css">

    </head>

    <body>

        <section class="clientes-section">

            <div class="clientes-container">

                <div class="database-card">

                    <div class="database-header">
                        <h2 class="database-title">BASE DE DATOS</h2>
                    </div>

                    <table class="database-table">

                        <thead>
                            <tr>
                                <th>NOMBRE</th>
                                <th>DNI</th>
                                <th>TELÉFONO</th>
                                <th>APELLIDOS</th>
                            </tr>
                        </thead>

                        <tbody>

                            <%

                                List<claseUsuario> listaUsuarios = (List) request.getSession().getAttribute("listaUsuarios");

                                if (listaUsuarios != null) {

                                    for (claseUsuario usu : listaUsuarios) {

                            %>

                            <tr>

                                <td><%= usu.getNombre()%></td>
                                <td><%= usu.getDni()%></td>
                                <td><%= usu.getTelefono()%></td>
                                <td><%= usu.getApellidos()%></td>

                                

                            </tr>

                            <%

                                    }

                                }

                            %>

                        </tbody>

                    </table>

                </div>

            </div>

        </section>

    </body>
</html>