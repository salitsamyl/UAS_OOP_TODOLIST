/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.todo.dao;

import com.todo.koneksi.Koneksi;
import com.todo.model.User;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;


/**
 *
 * @author salit
 */
public class UserDAO {

    Connection conn;

    public UserDAO() {
        conn = Koneksi.getConnection();
    }

    // REGISTER
    public String register(User user) {

        try {

            // CEK EMAIL
            String checkEmail =
                    "SELECT * FROM users WHERE email=?";

            PreparedStatement checkPs =
                    conn.prepareStatement(checkEmail);

            checkPs.setString(1, user.getEmail());

            ResultSet rs =
                    checkPs.executeQuery();

            if (rs.next()) {

                return "EMAIL_EXISTS";
            }

            // INSERT USER
            String sql =
                    "INSERT INTO users(username,password,name,email) VALUES(?,?,?,?)";

            PreparedStatement ps =
                    conn.prepareStatement(sql);

            ps.setString(1, user.getUsername());
            ps.setString(2, user.getPassword());
            ps.setString(3, user.getName());
            ps.setString(4, user.getEmail());

            ps.executeUpdate();

            return "SUCCESS";

        } catch (Exception e) {

            e.printStackTrace();
            return "FAILED";
        }
    }

    // LOGIN
    public User login(String email, String password) {

    User user = null;

    try {

        String sql =
                "SELECT * FROM users WHERE email=? AND password=?";

        PreparedStatement ps =
                conn.prepareStatement(sql);

        ps.setString(1, email);
        ps.setString(2, password);

        ResultSet rs =
                ps.executeQuery();

        if (rs.next()) {

            user = new User();

            user.setId(rs.getInt("id"));
            user.setUsername(rs.getString("username"));
            user.setName(rs.getString("name"));
            user.setEmail(rs.getString("email"));
            user.setPassword(rs.getString("password"));
        }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return user;
    }
}