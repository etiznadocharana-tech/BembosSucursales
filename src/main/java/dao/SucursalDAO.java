package dao;

import java.util.List;
import modelo.Sucursal;

public interface SucursalDAO {
    boolean registrar(Sucursal sucursal);
    List<Sucursal> listar();
}