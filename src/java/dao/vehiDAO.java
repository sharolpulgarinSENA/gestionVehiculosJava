/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import modelo.vehi;

/**
 *
 * @author wcastro
 */
public class vehiDAO {
    //Metodo Insert
    public static boolean insertarvehi(vehi v){
        try {            
            Connection cone = conexionLib.conectarnosBD();             
            // Corregido: usando tabla 'vehiculos' y campos reales de la BD
            String SQL = "INSERT INTO vehiculos (placa_vehi, marca_vehi, ref_vehi, modelo_vehi, id_tv) VALUES(?,?,?,?,?)";
            PreparedStatement ps = cone.prepareStatement(SQL);
                        
            ps.setString(1, v.getPlacavehi());
            ps.setString(2, v.getMarcavehi());
            ps.setString(3, v.getRefvehi());
            ps.setString(4, v.getModelovehi());
            ps.setInt(5, v.getId_tv());            
                        
            if (ps.executeUpdate() > 0){
                return true;
            } else{
                return false;
            }             
            
        } catch (SQLException ex) {
            System.out.println("Error insertando vehículo: " + ex.getMessage());
            return false;
        }
    }
    
    //Metodo listar
    public static List<vehi> listarV() {
        List<vehi> lista = new ArrayList<>();
        // Corregido: usando tabla 'vehiculos' y campos reales
        String sql = "SELECT placa_vehi, marca_vehi, ref_vehi, modelo_vehi, id_tv FROM vehiculos ORDER BY placa_vehi";

        try (Connection con = conexionLib.conectarnosBD();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                vehi v = new vehi();
                v.setPlacavehi(rs.getString("placa_vehi"));
                v.setMarcavehi(rs.getString("marca_vehi"));
                v.setRefvehi(rs.getString("ref_vehi"));
                v.setModelovehi(rs.getString("modelo_vehi"));
                v.setId_tv(rs.getInt("id_tv"));
                lista.add(v);
            }
        } catch (SQLException e) {
            System.out.println("Error listando vehículos: " + e.getMessage());
            e.printStackTrace();
        }
        return lista;
    }

    //Metodo Update
    public static boolean actualizarvehi(vehi v){
        try {            
            Connection cone = conexionLib.conectarnosBD();
            // Corregido: usando tabla y campos reales
            String SQL = "UPDATE vehiculos SET " +
                "marca_vehi=?, " +
                "ref_vehi=?, " +
                "modelo_vehi=?, " +
                "id_tv=? " +
                "WHERE placa_vehi=?";
            PreparedStatement ps = cone.prepareStatement(SQL);
                        
            ps.setString(1, v.getMarcavehi());
            ps.setString(2, v.getRefvehi());
            ps.setString(3, v.getModelovehi());
            ps.setInt(4, v.getId_tv());
            ps.setString(5, v.getPlacavehi());

            if (ps.executeUpdate() > 0){
                return true;
            } else{
                return false;
            }             
            
        } catch (SQLException ex) {
            System.out.println("Error actualizando vehículo: " + ex.getMessage());
            return false;
        }
    }
    
    //Metodo Eliminar
    public static boolean eliminarvehi(vehi v){
        try {            
            Connection cone = conexionLib.conectarnosBD();
            // Corregido: usando tabla y campo real
            String SQL = "DELETE FROM vehiculos WHERE placa_vehi=?";
            PreparedStatement ps = cone.prepareStatement(SQL);
            ps.setString(1, v.getPlacavehi());
                        
            if (ps.executeUpdate() > 0){
                return true;
            } else{
                return false;
            }             
            
        } catch (SQLException ex) {
            System.out.println("Error eliminando vehículo: " + ex.getMessage());
            return false;
        }
    }
    
    //Metodo EliminarUno
    public static boolean eliminarvehiuno(String placavehi){
        try {
            Connection cone = conexionLib.conectarnosBD();
            // Corregido: usando PreparedStatement correctamente para evitar inyección SQL
            String SQL = "DELETE FROM vehiculos WHERE placa_vehi=?";
            PreparedStatement ps = cone.prepareStatement(SQL);
            ps.setString(1, placavehi);

            if (ps.executeUpdate() > 0){
                return true;
            } else{
                return false;
            }             
            
        } catch (SQLException ex) {
            System.out.println("Error eliminando vehículo: " + ex.getMessage());
            return false;
        }        
    }
}
