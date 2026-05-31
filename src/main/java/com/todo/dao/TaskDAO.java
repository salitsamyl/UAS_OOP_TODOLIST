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
    
    // method untuk menampilkan task
    public List<Task> getAllTasks() {

    List<Task> list = new ArrayList<>();

    try {

        String sql = "SELECT * FROM tasks ORDER BY id DESC LIMIT 4";

        Connection conn = Koneksi.getConnection();

        PreparedStatement pst = conn.prepareStatement(sql);

        ResultSet rs = pst.executeQuery();

        while (rs.next()) {

            Task task = new Task();

            task.setId(rs.getInt("id"));
            task.setJudul(rs.getString("judul"));
            task.setDeadline(rs.getString("deadline"));
            task.setStatus(rs.getString("status"));

            list.add(task);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return list;
}
    
    // method untuk menghitung total task
    public int getTotalTask() {

    int total = 0;

    try {

        Connection conn =
                Koneksi.getConnection();

        String sql =
                "SELECT COUNT(*) FROM tasks";

        PreparedStatement pst =
                conn.prepareStatement(sql);

        ResultSet rs =
                pst.executeQuery();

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

        PreparedStatement pst =
                conn.prepareStatement(sql);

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

        String sql =
        "SELECT * FROM tasks WHERE id=?";

        Connection conn =
                Koneksi.getConnection();

        PreparedStatement pst =
                conn.prepareStatement(sql);

        pst.setInt(1, id);

        ResultSet rs = pst.executeQuery();

        if(rs.next()){

            task.setId(rs.getInt("id"));
            task.setJudul(rs.getString("judul"));
            task.setDeadline(rs.getString("deadline"));
            task.setStatus(rs.getString("status"));
        }

    }catch(Exception e){
        e.printStackTrace();
    }

    return task;
}
    
    // method untuk mengubah data task
    public void updateTask(Task task){

    try{

        String sql =
        "UPDATE tasks SET judul=?, deadline=?, status=? WHERE id=?";

        Connection conn =
                Koneksi.getConnection();

        PreparedStatement pst =
                conn.prepareStatement(sql);

        pst.setString(1, task.getJudul());
        pst.setString(2, task.getDeadline());
        pst.setString(3, task.getStatus());
        pst.setInt(4, task.getId());

        pst.executeUpdate();

    }catch(Exception e){
        e.printStackTrace();
    }
}
    
    // method untuk menghitung deadline hari ini
    public int getDeadlineToday(){

    int total = 0;

    try{

        String sql =
        "SELECT COUNT(*) FROM tasks WHERE deadline = CURDATE()";

        Connection conn =
                Koneksi.getConnection();

        PreparedStatement pst =
                conn.prepareStatement(sql);

        ResultSet rs =
                pst.executeQuery();

        if(rs.next()){

            total = rs.getInt(1);
        }

    }catch(Exception e){
        e.printStackTrace();
    }

    return total;
}
    
    // method untuk menghitung jumlah task pending
    public int getPendingTask(){

    int total = 0;

    try{

        String sql =
        "SELECT COUNT(*) FROM tasks WHERE status='Pending'";

        Connection conn =
                Koneksi.getConnection();

        PreparedStatement pst =
                conn.prepareStatement(sql);

        ResultSet rs =
                pst.executeQuery();

        if(rs.next()){

            total = rs.getInt(1);
        }

    }catch(Exception e){
        e.printStackTrace();
    }

    return total;
}
    
    // method untuk menghitung jumlah task pending
    public int getSelesaiTask(){

    int total = 0;

    try{

        String sql =
        "SELECT COUNT(*) FROM tasks WHERE status='Selesai'";

        Connection conn =
                Koneksi.getConnection();

        PreparedStatement pst =
                conn.prepareStatement(sql);

        ResultSet rs =
                pst.executeQuery();

        if(rs.next()){

            total = rs.getInt(1);
        }

    }catch(Exception e){
        e.printStackTrace();
    }

    return total;
}
    
    // method untuk mencari task berdasarkan judul
    public List<Task> searchTask(String keyword){

    List<Task> list = new ArrayList<>();

    try{

        String sql =
        "SELECT * FROM tasks WHERE judul LIKE ? OR status LIKE ?";

        Connection conn =
                Koneksi.getConnection();

        PreparedStatement pst =
                conn.prepareStatement(sql);

        pst.setString(1, "%" + keyword + "%");
        pst.setString(2, "%" + keyword + "%");

        ResultSet rs =
                pst.executeQuery();

        while(rs.next()){

            Task task = new Task();

            task.setId(rs.getInt("id"));
            task.setJudul(rs.getString("judul"));
            task.setDeadline(rs.getString("deadline"));
            task.setStatus(rs.getString("status"));

            list.add(task);
        }

    }catch(Exception e){
        e.printStackTrace();
    }

    return list;
}
    
    // method untuk mencari task berdasarkan keyword dan status
public List<Task> filterTask(String keyword, String status){

    List<Task> list = new ArrayList<>();

    try{

        String sql =
        "SELECT * FROM tasks WHERE judul LIKE ?";

        if(status != null && !status.isEmpty()){

            sql += " AND status=?";
        }

        Connection conn =
                Koneksi.getConnection();

        PreparedStatement pst =
                conn.prepareStatement(sql);

        pst.setString(1, "%" + keyword + "%");

        if(status != null && !status.isEmpty()){

            pst.setString(2, status);
        }

        ResultSet rs =
                pst.executeQuery();

        while(rs.next()){

            Task task = new Task();

            task.setId(rs.getInt("id"));
            task.setJudul(rs.getString("judul"));
            task.setDeadline(rs.getString("deadline"));
            task.setStatus(rs.getString("status"));

            list.add(task);
        }

    }catch(Exception e){
        e.printStackTrace();
    }

    return list;
}
}
