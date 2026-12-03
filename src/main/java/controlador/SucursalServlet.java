package controlador;

import dao.SucursalDAO;
import dao.SucursalDAOImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;
import java.util.List;
import modelo.Sucursal;

@WebServlet("/SucursalServlet")
public class SucursalServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private final SucursalDAO sucursalDAO = new SucursalDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        cargarListaYRedirigir(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");

        String accion = request.getParameter("accion");
        if (!"registrar".equals(accion)) {
            cargarListaYRedirigir(request, response);
            return;
        }

        String nombre = obtenerLimpio(request.getParameter("nombre"));
        String region = obtenerLimpio(request.getParameter("region"));
        String provincia = obtenerLimpio(request.getParameter("provincia"));
        String distrito = obtenerLimpio(request.getParameter("distrito"));
        String direccion = obtenerLimpio(request.getParameter("direccion"));
        String gerente = obtenerLimpio(request.getParameter("gerente"));
        String dniGerente = obtenerLimpio(request.getParameter("dniGerente"));
        String estadoParam = obtenerLimpio(request.getParameter("estado"));

        if (nombre.isEmpty() || region.isEmpty() || provincia.isEmpty()
                || distrito.isEmpty() || direccion.isEmpty()
                || gerente.isEmpty() || dniGerente.isEmpty() || estadoParam.isEmpty()) {
            request.setAttribute("mensajeError", "Todos los campos son requeridos.");
            cargarListaYRedirigir(request, response);
            return;
        }

        if (!dniGerente.matches("\\d{8}")) {
            request.setAttribute("mensajeError", "El DNI del gerente debe tener 8 dígitos numéricos.");
            cargarListaYRedirigir(request, response);
            return;
        }

        if (!"true".equalsIgnoreCase(estadoParam) && !"false".equalsIgnoreCase(estadoParam)) {
            request.setAttribute("mensajeError", "El estado debe ser true (abierto) o false (cerrado).");
            cargarListaYRedirigir(request, response);
            return;
        }

        boolean estado = Boolean.parseBoolean(estadoParam); // true o false
        Date fechaActual = Date.valueOf(LocalDate.now());

        Sucursal nuevaSucursal = new Sucursal(
                nombre, region, provincia, distrito,
                direccion, fechaActual, gerente, dniGerente, estado
        );

        boolean registrado = sucursalDAO.registrar(nuevaSucursal);
        if (registrado) {
            request.setAttribute("mensajeExito", "Sucursal registrada correctamente con fecha " + fechaActual + ".");
        } else {
            request.setAttribute("mensajeError", "No se pudo registrar la sucursal. Revisa la conexión con MySQL.");
        }

        cargarListaYRedirigir(request, response);
    }

    private void cargarListaYRedirigir(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Sucursal> listaSucursales = sucursalDAO.listar();
        request.setAttribute("listaSucursales", listaSucursales);
        request.getRequestDispatcher("sucursales.jsp").forward(request, response);
    }

    private String obtenerLimpio(String valor) {
        return valor == null ? "" : valor.trim();
    }
}