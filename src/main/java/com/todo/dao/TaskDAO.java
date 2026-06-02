/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.todo.dao;
import com.todo.koneksi.Koneksi;
import com.todo.model.Task;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import java.util.ArrayList;
import java.util.List;
/**
 *
 * @author Acer
 */
public class TaskDAO {
    
    // METHOD UNTUK MENAMPILKAN TASK BERDASARKAN USER
    public List<Task> getTasksByUserId(int userId) {

        List<Task> list = new ArrayList<>();

        try {
            // Ditambahkan WHERE user_id = ?
            String sql = "SELECT * FROM tasks WHERE user_id = ? ORDER BY id DESC LIMIT 6";

            Connection conn = Koneksi.getConnection();
            PreparedStatement pst = conn.prepareStatement(sql);
            
            pst.setInt(1, userId); // Bind data userId

            ResultSet rs = pst.executeQuery();

            while (rs.next()) {
                Task task = new Task();

                task.setId(rs.getInt("id"));
                task.setJudul(rs.getString("judul"));
                task.setDeadline(rs.getString("deadline"));
                task.setStatus(rs.getString("status"));
                task.setUserId(rs.getInt("user_id"));

                list.add(task);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    
    // METHOD UNTUK MENGHITUNG TOTAL TASK PER USER
    public int getTotalTask(int userId) {

        int total = 0;

        try {
            Connection conn = Koneksi.getConnection();
            // Ditambahkan WHERE user_id = ?
            String sql = "SELECT COUNT(*) FROM tasks WHERE user_id = ?";

            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setInt(1, userId);

            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                total = rs.getInt(1);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return total;
    }
    
    // method untuk menghapus task berdasarkan id
    public void deleteTask(int id){

        try{
            String sql = "DELETE FROM tasks WHERE id=?";

            Connection conn = Koneksi.getConnection();
            PreparedStatement pst = conn.prepareStatement(sql);

            pst.setInt(1, id);
            pst.executeUpdate();

        }catch(Exception e){
            e.printStackTrace();
        }
    }
    
    // method untuk mengambil data task berdasarkan id
    public Task getTaskById(int id){

        Task task = new Task();

        try{
            String sql = "SELECT * FROM tasks WHERE id=?";

            Connection conn = Koneksi.getConnection();
            PreparedStatement pst = conn.prepareStatement(sql);

            pst.setInt(1, id);

            ResultSet rs = pst.executeQuery();

            if(rs.next()){
                task.setId(rs.getInt("id"));
                task.setJudul(rs.getString("judul"));
                task.setDeadline(rs.getString("deadline"));
                task.setStatus(rs.getString("status"));
                task.setUserId(rs.getInt("user_id"));
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return task;
    }
    
    // method untuk mengubah data task
    public void updateTask(Task task){

        try{
            String sql = "UPDATE tasks SET judul=?, deadline=?, status=? WHERE id=?";

            Connection conn = Koneksi.getConnection();
            PreparedStatement pst = conn.prepareStatement(sql);

            pst.setString(1, task.getJudul());
            pst.setString(2, task.getDeadline());
            pst.setString(3, task.getStatus());
            pst.setInt(4, task.getId());

            pst.executeUpdate();

        }catch(Exception e){
            e.printStackTrace();
        }
    }
    
    // METHOD UNTUK MENGHITUNG DEADLINE HARI INI PER USER
    public int getDeadlineToday(int userId){

        int total = 0;

        try{
            // Ditambahkan WHERE deadline = CURDATE() AND user_id = ?
            String sql = "SELECT COUNT(*) FROM tasks WHERE deadline = CURDATE() AND user_id = ?";

            Connection conn = Koneksi.getConnection();
            PreparedStatement pst = conn.prepareStatement(sql);
            
            pst.setInt(1, userId);

            ResultSet rs = pst.executeQuery();

            if(rs.next()){
                total = rs.getInt(1);
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return total;
    }
    
    // METHOD UNTUK MENGHITUNG JUMLAH TASK PENDING PER USER
    public int getPendingTask(int userId){

        int total = 0;

        try{
            // Ditambahkan AND user_id = ?
            String sql = "SELECT COUNT(*) FROM tasks WHERE status='Pending' AND user_id = ?";

            Connection conn = Koneksi.getConnection();
            PreparedStatement pst = conn.prepareStatement(sql);
            
            pst.setInt(1, userId);

            ResultSet rs = pst.executeQuery();

            if(rs.next()){
                total = rs.getInt(1);
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return total;
    }
    
    // METHOD UNTUK MENGHITUNG JUMLAH TASK SELESAI PER USER
    public int getSelesaiTask(int userId){

        int total = 0;

        try{
            // Ditambahkan AND user_id = ?
            String sql = "SELECT COUNT(*) FROM tasks WHERE status='Selesai' AND user_id = ?";

            Connection conn = Koneksi.getConnection();
            PreparedStatement pst = conn.prepareStatement(sql);
            
            pst.setInt(1, userId);

            ResultSet rs = pst.executeQuery();

            if(rs.next()){
                total = rs.getInt(1);
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return total;
    }
    
    // METHOD UNTUK MENCARI TASK BERDASARKAN JUDUL DAN USER ID
    public List<Task> searchTask(String keyword, int userId){

        List<Task> list = new ArrayList<>();

        try{
            // Menggunakan tanda kurung agar filter keyword tidak merusak filter user_id
            String sql = "SELECT * FROM tasks WHERE (judul LIKE ? OR status LIKE ?) AND user_id = ?";

            Connection conn = Koneksi.getConnection();
            PreparedStatement pst = conn.prepareStatement(sql);

            pst.setString(1, "%" + keyword + "%");
            pst.setString(2, "%" + keyword + "%");
            pst.setInt(3, userId);

            ResultSet rs = pst.executeQuery();

            while(rs.next()){
                Task task = new Task();

                task.setId(rs.getInt("id"));
                task.setJudul(rs.getString("judul"));
                task.setDeadline(rs.getString("deadline"));
                task.setStatus(rs.getString("status"));
                task.setUserId(rs.getInt("user_id"));

                list.add(task);
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return list;
    }
    
    // METHOD UNTUK FILTER TASK BERDASARKAN KEYWORD, STATUS, DAN USER ID
    public List<Task> filterTask(String keyword, String status, int userId){

        List<Task> list = new ArrayList<>();

        try{
            String sql = "SELECT * FROM tasks WHERE judul LIKE ? AND user_id = ?";

            if(status != null && !status.isEmpty()){
                sql += " AND status=?";
            }

            Connection conn = Koneksi.getConnection();
            PreparedStatement pst = conn.prepareStatement(sql);

            pst.setString(1, "%" + keyword + "%");
            pst.setInt(2, userId);

            if(status != null && !status.isEmpty()){
                pst.setString(3, status);
            }

            ResultSet rs = pst.executeQuery();

            while(rs.next()){
                Task task = new Task();

                task.setId(rs.getInt("id"));
                task.setJudul(rs.getString("judul"));
                task.setDeadline(rs.getString("deadline"));
                task.setStatus(rs.getString("status"));
                task.setUserId(rs.getInt("user_id"));

                list.add(task);
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return list;
    }
}