package com.example.module3.dao;

import com.example.module3.model.MatBang;
import com.example.module3.util.DBContext;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class MatBangDAO {
    private static final String SELECT_ALL = "SELECT * FROM mat_bang ORDER BY dien_tich ASC";
    private static final String INSERT = "INSERT INTO mat_bang (ma_mat_bang, dien_tich, trang_thai, tang, loai_mat_bang, mo_ta_chi_tiet, gia_cho_thue, ngay_bat_dau, ngay_ket_thuc) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
    private static final String DELETE = "DELETE FROM mat_bang WHERE ma_mat_bang = ?";
    private static final String SEARCH = "SELECT * FROM mat_bang WHERE loai_mat_bang LIKE ? AND gia_cho_thue <= ? AND tang LIKE ? ORDER BY dien_tich ASC";
    private static final String FIND_BY_ID = "SELECT * FROM mat_bang WHERE ma_mat_bang = ?";

    public List<MatBang> getAll() {
        List<MatBang> list = new ArrayList<>();
        try (Connection conn = DBContext.getConnection(); PreparedStatement ps = conn.prepareStatement(SELECT_ALL)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapResultSetToMatBang(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public void add(MatBang mb) throws SQLException {
        try (Connection conn = DBContext.getConnection(); PreparedStatement ps = conn.prepareStatement(INSERT)) {
            ps.setString(1, mb.getMaMatBang());
            ps.setDouble(2, mb.getDienTich());
            ps.setString(3, mb.getTrangThai());
            ps.setInt(4, mb.getTang());
            ps.setString(5, mb.getLoaiMatBang());
            ps.setString(6, mb.getMoTaChiTiet());
            ps.setDouble(7, mb.getGiaChoThue());
            ps.setDate(8, Date.valueOf(mb.getNgayBatDau()));
            ps.setDate(9, Date.valueOf(mb.getNgayKetThuc()));
            ps.executeUpdate();
        }
    }

    public boolean delete(String id) {
        try (Connection conn = DBContext.getConnection(); PreparedStatement ps = conn.prepareStatement(DELETE)) {
            ps.setString(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<MatBang> search(String loai, double giaMax, String tang) {
        List<MatBang> list = new ArrayList<>();
        String sql = "SELECT * FROM mat_bang WHERE 1=1";
        if (loai != null && !loai.isEmpty())
            sql += " AND loai_mat_bang = ?";
        if (giaMax > 0)
            sql += " AND gia_cho_thue <= ?";
        if (tang != null && !tang.isEmpty())
            sql += " AND tang = ?";
        sql += " ORDER BY dien_tich ASC";

        try (Connection conn = DBContext.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)) {
            int paramIndex = 1;
            if (loai != null && !loai.isEmpty())
                ps.setString(paramIndex++, loai);
            if (giaMax > 0)
                ps.setDouble(paramIndex++, giaMax);
            if (tang != null && !tang.isEmpty())
                ps.setInt(paramIndex++, Integer.parseInt(tang));

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapResultSetToMatBang(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean isIdExists(String id) {
        try (Connection conn = DBContext.getConnection(); PreparedStatement ps = conn.prepareStatement(FIND_BY_ID)) {
            ps.setString(1, id);
            ResultSet rs = ps.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    private MatBang mapResultSetToMatBang(ResultSet rs) throws SQLException {
        return new MatBang(
                rs.getString("ma_mat_bang"),
                rs.getDouble("dien_tich"),
                rs.getString("trang_thai"),
                rs.getInt("tang"),
                rs.getString("loai_mat_bang"),
                rs.getString("mo_ta_chi_tiet"),
                rs.getDouble("gia_cho_thue"),
                rs.getDate("ngay_bat_dau").toLocalDate(),
                rs.getDate("ngay_ket_thuc").toLocalDate());
    }
}
