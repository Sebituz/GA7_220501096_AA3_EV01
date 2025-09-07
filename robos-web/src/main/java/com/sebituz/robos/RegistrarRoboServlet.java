package com.sebituz.robos;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name="RegistrarRoboServlet", urlPatterns={"/registrarRobo"})
public class RegistrarRoboServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // Redirige al formulario cuando se accede con GET
        req.getRequestDispatcher("/registrar-robo.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String fecha = req.getParameter("fecha");
        String lugar = req.getParameter("lugar");
        String denuncia = req.getParameter("denuncia");

        String[] tipos    = req.getParameterValues("tipo[]");
        String[] marcas   = req.getParameterValues("marca[]");
        String[] modelos  = req.getParameterValues("modelo[]");
        String[] seriales = req.getParameterValues("serial[]");

        if(fecha==null || lugar==null || denuncia==null || tipos==null){
            req.setAttribute("error", "Faltan datos obligatorios.");
        } else {
            req.setAttribute("ok", "Registro recibido con " + tipos.length + " artículo(s).");
            System.out.println("Robo registrado: " + fecha + " - " + lugar);
        }

        req.getRequestDispatcher("/registrar-robo.jsp").forward(req, resp);
    }
}
