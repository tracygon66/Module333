package com.example.module3.controller;

import com.example.module3.dao.MatBangDAO;
import com.example.module3.model.MatBang;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;
import java.time.Period;
import java.util.List;

@WebServlet(name = "MatBangServlet", urlPatterns = { "/mat-bang" })
public class MatBangServlet extends HttpServlet {
    private MatBangDAO dao = new MatBangDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null)
            action = "list";

        switch (action) {
            case "add":
                showAddForm(request, response);
                break;
            case "delete":
                deleteMatBang(request, response);
                break;
            case "search":
                searchMatBang(request, response);
                break;
            default:
                listMatBang(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("add".equals(action)) {
            addMatBang(request, response);
        }
    }

    private void listMatBang(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<MatBang> list = dao.getAll();
        request.setAttribute("list", list);
        request.getRequestDispatcher("mat-bang/list.jsp").forward(request, response);
    }

    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("mat-bang/add.jsp").forward(request, response);
    }

    private void addMatBang(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String ma = request.getParameter("maMatBang");
        double dienTich = Double.parseDouble(request.getParameter("dienTich"));
        String trangThai = request.getParameter("trangThai");
        int tang = Integer.parseInt(request.getParameter("tang"));
        String loai = request.getParameter("loaiMatBang");
        String moTa = request.getParameter("moTaChiTiet");
        double gia = Double.parseDouble(request.getParameter("giaChoThue"));
        LocalDate start = LocalDate.parse(request.getParameter("ngayBatDau"));
        LocalDate end = LocalDate.parse(request.getParameter("ngayKetThuc"));

        // Server-side validation
        String errorMsg = null;
        if (dao.isIdExists(ma)) {
            errorMsg = "Mã mặt bằng vừa thêm đã tồn tại";
        } else if (Period.between(start, end).toTotalMonths() < 6) {
            errorMsg = "Ngày bắt đầu phải nhỏ hơn ngày kết thúc ít nhất là 6 tháng";
        }

        if (errorMsg != null) {
            request.setAttribute("error", errorMsg);
            setRequestAttributes(request, ma, dienTich, trangThai, tang, loai, moTa, gia, start, end);
            showAddForm(request, response);
        } else {
            MatBang mb = new MatBang(ma, dienTich, trangThai, tang, loai, moTa, gia, start, end);
            try {
                dao.add(mb);
                response.sendRedirect("mat-bang");
            } catch (Exception e) {
                request.setAttribute("error", "Lỗi DB: " + e.getMessage());
                setRequestAttributes(request, ma, dienTich, trangThai, tang, loai, moTa, gia, start, end);
                showAddForm(request, response);
            }
        }
    }

    private void setRequestAttributes(HttpServletRequest request, String ma, double dienTich, String trangThai,
            int tang, String loai, String moTa, double gia, LocalDate start, LocalDate end) {
        request.setAttribute("maMatBang", ma);
        request.setAttribute("dienTich", dienTich);
        request.setAttribute("trangThai", trangThai);
        request.setAttribute("tang", tang);
        request.setAttribute("loaiMatBang", loai);
        request.setAttribute("moTaChiTiet", moTa);
        request.setAttribute("giaChoThue", gia);
        request.setAttribute("ngayBatDau", start);
        request.setAttribute("ngayKetThuc", end);
    }

    private void deleteMatBang(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String id = request.getParameter("id");
        dao.delete(id);
        response.sendRedirect("mat-bang");
    }

    private void searchMatBang(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String loai = request.getParameter("loaiMatBang");
        String giaStr = request.getParameter("giaChoThue");
        String tang = request.getParameter("tang");

        double gia = (giaStr != null && !giaStr.isEmpty()) ? Double.parseDouble(giaStr) : 0;

        List<MatBang> list = dao.search(loai, gia, tang);
        request.setAttribute("list", list);
        request.getRequestDispatcher("mat-bang/list.jsp").forward(request, response);
    }
}
