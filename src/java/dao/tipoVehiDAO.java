/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;

// import java.sql.*;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import modelo.tipovehi;

/**
 *
 * @author wcastro
 */
public class tipoVehiDAO {
    public static boolean insertartv(tipovehi tv){
        try {            
            Connection cone = conexionLib.conectarnosBD();
            // Corregido: usando tabla 'tipos_vehiculo' y campos reales
            String SQL = "INSERT INTO tipos_vehiculo (id_tv, nombre_tipo) VALUES(?,?)";

            PreparedStatement ps = cone.prepareStatement(SQL);                        
            ps.setInt(1, tv.getIdtv());
            ps.setString(2, tv.getNomtv());
                        
            return ps.executeUpdate() > 0;             
            
        } catch (SQLException ex) {
            System.out.println("Error insertando tipo de vehículo: " + ex.getMessage());
            return false;
        }
    }
    
    public static ArrayList<tipovehi> listarTv(){        
        try {
            // Corregido: usando tabla y campos reales
            String sqlListarTv = "SELECT id_tv, nombre_tipo FROM tipos_vehiculo ORDER BY nombre_tipo";
            Connection conex = conexionLib.conectarnosBD();
            PreparedStatement st = conex.prepareStatement(sqlListarTv);
            ResultSet resultado = st.executeQuery();            
            ArrayList<tipovehi> listatv = new ArrayList<>();   //Inicializar la lista en vacia
            tipovehi TipoVehi;            
            while (resultado.next()){
                TipoVehi = new tipovehi();
                TipoVehi.setIdtv(resultado.getInt("id_tv"));
                TipoVehi.setNomtv(resultado.getString("nombre_tipo"));
                listatv.add(TipoVehi);
            }
            return listatv;
        } catch (SQLException ex) {
            System.out.println("Error listando tipos de vehículo: " + ex.getMessage());
            return null;
        }
    }
    
    //Metodo para mostrar los tipo de vehi en la vista del listado de vehiculos (listarVehi.jsp). Para cada vehi mostrar su tipo de vehi
    public static String getTipoVehi(int id) {
        // Corregido: usando tabla y campos reales
        String sql = "SELECT nombre_tipo FROM tipos_vehiculo WHERE id_tv = ?";
        try (Connection con = conexionLib.conectarnosBD();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getString("nombre_tipo");
            }
        } catch (SQLException e) {
            System.out.println("Error obteniendo tipo de vehículo: " + e.getMessage());
            e.printStackTrace();
        }
        return "";
    }

    // Método adicional para actualizar tipo de vehículo
    public static boolean actualizartv(tipovehi tv){
        try {
            Connection cone = conexionLib.conectarnosBD();
            String SQL = "UPDATE tipos_vehiculo SET nombre_tipo=? WHERE id_tv=?";
            PreparedStatement ps = cone.prepareStatement(SQL);

            ps.setString(1, tv.getNomtv());
            ps.setInt(2, tv.getIdtv());

            return ps.executeUpdate() > 0;

        } catch (SQLException ex) {
            System.out.println("Error actualizando tipo de vehículo: " + ex.getMessage());
            return false;
        }
    }

    // Método seleccionar() que usa listarTv.jsp
    public static ArrayList<tipovehi> seleccionar(){
        return listarTv(); // Reutiliza el método listarTv() existente
    }

    // Método adicional para eliminar tipo de vehículo
    public static boolean eliminartv(int idtv){
        try {
            Connection cone = conexionLib.conectarnosBD();
            String SQL = "DELETE FROM tipos_vehiculo WHERE id_tv=?";
            PreparedStatement ps = cone.prepareStatement(SQL);
            ps.setInt(1, idtv);

            return ps.executeUpdate() > 0;

        } catch (SQLException ex) {
            System.out.println("Error eliminando tipo de vehículo: " + ex.getMessage());
            return false;
        }
    }
}
