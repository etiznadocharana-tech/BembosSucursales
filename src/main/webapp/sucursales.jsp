<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.time.LocalDate, modelo.Sucursal" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bembos - Gestión Nacional de Sucursales</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-danger shadow-sm mb-4">
    <div class="container">
        <span class="navbar-brand fw-bold mb-0 h1">Bembos | Gestión Nacional de Sucursales</span>
        <span class="text-white small">Fecha del sistema: <%= LocalDate.now() %></span>
    </div>
</nav>

<div class="container pb-5">

    <% String mensajeExito = (String) request.getAttribute("mensajeExito"); %>
    <% String mensajeError = (String) request.getAttribute("mensajeError"); %>

    <% if (mensajeExito != null) { %>
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <%= mensajeExito %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>

    <% if (mensajeError != null) { %>
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <%= mensajeError %>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    <% } %>

    <div class="card shadow-sm mb-4">
        <div class="card-header bg-white fw-bold text-danger">
            Registrar Nueva Sucursal
        </div>
        <div class="card-body">
            <form action="SucursalServlet" method="post" class="row g-3 needs-validation" novalidate>
                <input type="hidden" name="accion" value="registrar">

                <div class="col-md-6">
                    <label for="nombre" class="form-label">Nombre de la sucursal *</label>
                    <input type="text" class="form-control" id="nombre" name="nombre" required
                           placeholder="Ej. Bembos MegaPlaza">
                    <div class="invalid-feedback">Ingrese el nombre de la sucursal.</div>
                </div>

                <div class="col-md-6">
                    <label for="region" class="form-label">Región de la sucursal *</label>
                    <input type="text" class="form-control" id="region" name="region" required
                           placeholder="Ej. Lima">
                    <div class="invalid-feedback">Ingrese la región de la sucursal.</div>
                </div>

                <div class="col-md-4">
                    <label for="provincia" class="form-label">Provincia de la sucursal *</label>
                    <input type="text" class="form-control" id="provincia" name="provincia" required
                           placeholder="Ej. Lima">
                    <div class="invalid-feedback">Ingrese la provincia de la sucursal.</div>
                </div>

                <div class="col-md-4">
                    <label for="distrito" class="form-label">Distrito de la sucursal *</label>
                    <input type="text" class="form-control" id="distrito" name="distrito" required
                           placeholder="Ej. Independencia">
                    <div class="invalid-feedback">Ingrese el distrito de la sucursal.</div>
                </div>

                <div class="col-md-4">
                    <label for="fechaRegistro" class="form-label">Fecha de registro (Sistema) *</label>
                    <input type="date" class="form-control" id="fechaRegistro" name="fechaRegistro"
                           value="<%= LocalDate.now() %>" readonly required>
                </div>

                <div class="col-md-12">
                    <label for="direccion" class="form-label">Dirección de la sucursal *</label>
                    <input type="text" class="form-control" id="direccion" name="direccion" required
                           placeholder="Ej. Av. Alfredo Mendiola 3698">
                    <div class="invalid-feedback">Ingrese la dirección de la sucursal.</div>
                </div>

                <div class="col-md-5">
                    <label for="gerente" class="form-label">Gerente asignado en la sucursal *</label>
                    <input type="text" class="form-control" id="gerente" name="gerente" required
                           placeholder="Nombres y apellidos">
                    <div class="invalid-feedback">Ingrese el gerente asignado.</div>
                </div>

                <div class="col-md-4">
                    <label for="dniGerente" class="form-label">DNI del gerente asignado *</label>
                    <input type="text" class="form-control" id="dniGerente" name="dniGerente"
                           pattern="\d{8}" maxlength="8" required placeholder="8 dígitos">
                    <div class="invalid-feedback">Ingrese un DNI válido de 8 dígitos.</div>
                </div>

                <div class="col-md-3">
                    <label for="estado" class="form-label">Estado de sucursal *</label>
                    <select class="form-select" id="estado" name="estado" required>
                        <option value="true" selected>Abierto</option>
                        <option value="false">Cerrado</option>
                    </select>
                </div>

                <div class="col-12 text-end">
                    <button type="reset" class="btn btn-outline-secondary me-2">Limpiar</button>
                    <button type="submit" class="btn btn-danger px-4">Registrar Sucursal</button>
                </div>
            </form>
        </div>
    </div>

    <div class="card shadow-sm">
        <div class="card-header bg-white fw-bold">
            Sucursales Registradas
        </div>
        <div class="card-body table-responsive">
            <table class="table table-striped table-hover align-middle mb-0">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Nombre</th>
                        <th>Región</th>
                        <th>Provincia</th>
                        <th>Distrito</th>
                        <th>Dirección</th>
                        <th>Fecha Registro</th>
                        <th>Gerente</th>
                        <th>DNI Gerente</th>
                        <th>Estado</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    Object attrLista = request.getAttribute("listaSucursales");
                    List<Sucursal> lista = null;
                    if (attrLista instanceof List<?>) {
                        @SuppressWarnings("unchecked")
                        List<Sucursal> temp = (List<Sucursal>) attrLista;
                        lista = temp;
                    }
                    if (lista != null && !lista.isEmpty()) {
                        for (Sucursal s : lista) {
                %>
                    <tr>
                        <td><%= s.getIdSucursal() %></td>
                        <td class="fw-semibold"><%= s.getNombre() %></td>
                        <td><%= s.getRegion() %></td>
                        <td><%= s.getProvincia() %></td>
                        <td><%= s.getDistrito() %></td>
                        <td><%= s.getDireccion() %></td>
                        <td><%= s.getFechaRegistro() %></td>
                        <td><%= s.getGerente() %></td>
                        <td><%= s.getDniGerente() %></td>
                        <td>
                            <% if (s.isEstado()) { %>
                                <span class="badge bg-success">Abierto</span>
                            <% } else { %>
                                <span class="badge bg-secondary">Cerrado</span>
                            <% } %>
                        </td>
                    </tr>
                <%
                        }
                    } else {
                %>
                    <tr>
                        <td colspan="10" class="text-center text-muted py-4">
                            No hay sucursales registradas todavía.
                        </td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    (() => {
        'use strict';
        const forms = document.querySelectorAll('.needs-validation');
        Array.from(forms).forEach(form => {
            form.addEventListener('submit', event => {
                if (!form.checkValidity()) {
                    event.preventDefault();
                    event.stopPropagation();
                }
                form.classList.add('was-validated');
            }, false);
        });
    })();
</script>
</body>
</html>