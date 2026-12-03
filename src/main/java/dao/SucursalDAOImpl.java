package dao;

import conexion.ConexionBD;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import modelo.Sucursal;

public class SucursalDAOImpl implements SucursalDAO {

    @Override
    public boolean registrar(Sucursal s) {
        String sql = "INSERT INTO sucursales "
                   + "(nombre, region, provincia, distrito, direccion, fecha_registro, gerente, dni_gerente, estado) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection cn = ConexionBD.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, s.getNombre());
            ps.setString(2, s.getRegion());
            ps.setString(3, s.getProvincia());
            ps.setString(4, s.getDistrito());
            ps.setString(5, s.getDireccion());
            ps.setDate(6, s.getFechaRegistro());
            ps.setString(7, s.getGerente());
            ps.setString(8, s.getDniGerente());
            ps.setString(9, String.valueOf(s.isEstado())); // guarda "true" o "false" en VARCHAR(20)

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public List<Sucursal> listar() {
        List<Sucursal> lista = new ArrayList<>();
        String sql = "SELECT id_sucursal, nombre, region, provincia, distrito, direccion, "
                   + "fecha_registro, gerente, dni_gerente, estado "
                   + "FROM sucursales ORDER BY id_sucursal DESC";

        try (Connection cn = ConexionBD.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Sucursal s = new Sucursal();
                s.setIdSucursal(rs.getInt("id_sucursal"));
                s.setNombre(rs.getString("nombre"));
                s.setRegion(rs.getString("region"));
                s.setProvincia(rs.getString("provincia"));
                s.setDistrito(rs.getString("distrito"));
                s.setDireccion(rs.getString("direccion"));
                s.setFechaRegistro(rs.getDate("fecha_registro"));
                s.setGerente(rs.getString("gerente"));
                s.setDniGerente(rs.getString("dni_gerente"));

                String estadoBD = rs.getString("estado");
                boolean estadoBool = "true".equalsIgnoreCase(estadoBD)
                                  || "1".equals(estadoBD)
                                  || "abierto".equalsIgnoreCase(estadoBD);
                s.setEstado(estadoBool);

                lista.add(s);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return lista;
    }
}