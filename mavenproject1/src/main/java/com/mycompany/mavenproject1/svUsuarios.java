package com.mycompany.mavenproject1;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import logica.claseUsuario;
import logica.controladora;

/**
 * 
 * @author user
 */
@WebServlet(urlPatterns = {"/svUsuarios"})
public class svUsuarios extends HttpServlet {

    //instancia de la clase controladora de manera global 
    controladora control = new controladora();

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

    //select
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<claseUsuario> listaUsuarios = new ArrayList<>();
        listaUsuarios = control.traerUsuarios();

        HttpSession misesion = request.getSession();
        misesion.setAttribute("listaUsuarios", listaUsuarios);
        response.sendRedirect("mostrarUsuarios.jsp");
    }

    //delete update entre otros
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String dni = request.getParameter("dni");
        String nombre = request.getParameter("nombre");
        String apellidos = request.getParameter("apellidos");
        String telefono = request.getParameter("telefono");
        

        claseUsuario usu = new claseUsuario();
        usu.setDni(dni);
        usu.setNombre(nombre);
        usu.setApellidos(apellidos);
        usu.setTelefono(telefono);
        
        control.crearUsuario(usu);

        // Prueba de que llegÃ³ el valor
        // System.out.println("Id es: " + id);
        response.sendRedirect("index.jsp?msg=agregado");
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}