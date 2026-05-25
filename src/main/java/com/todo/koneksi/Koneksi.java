/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.todo.koneksi;

import java.sql.Connection;
import java.sql.DriverManager;

/**
 *
 * @author Acer
 */
public class Koneksi {
     private static Connection koneksi;

    public static Connection getConnection() {

        try {

            String url = "jdbc:mysql://localhost:3306/todo_list";
            String user = "root";
            String password = "";

            Class.forName("com.mysql.cj.jdbc.Driver");

            koneksi = DriverManager.getConnection(url, user, password);

            System.out.println("Koneksi berhasil!");

        } catch (Exception e) {

            System.out.println("Koneksi gagal!");
            e.printStackTrace();
        }

        return koneksi;
    }
}
