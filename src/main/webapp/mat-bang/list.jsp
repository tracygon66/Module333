<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
            <!DOCTYPE html>
            <html lang="vi">

            <head>
                <meta charset="UTF-8">
                <title>Danh sách mặt bằng</title>
                <style>
                    .container {
                        padding: 20px;
                        max-width: 1200px;
                        margin: 0 auto;
                    }

                    .search-panel {
                        margin-bottom: 20px;
                        padding: 15px;
                        border: 1px solid #ddd;
                    }

                    .search-panel div {
                        display: inline-block;
                        margin-right: 15px;
                    }

                    table {
                        width: 100%;
                        border-collapse: collapse;
                        margin-top: 10px;
                    }

                    th,
                    td {
                        padding: 12px;
                        text-align: left;
                    }

                    h1 {
                        margin-bottom: 20px;
                    }
                </style>
            </head>

            <body>
                <div class="container">
                    <h1>Quản lý mặt bằng cho thuê</h1>
                    <a href="mat-bang?action=add">Thêm mới mặt bằng</a>

                    <div class="search-panel">
                        <form action="mat-bang" method="get">
                            <input type="hidden" name="action" value="search">
                            <div>
                                <label>Loại mặt bằng</label>
                                <select name="loaiMatBang">
                                    <option value="">-- Tất cả --</option>
                                    <option value="Văn phòng chia sẻ">Văn phòng chia sẻ</option>
                                    <option value="Văn phòng trọn gói">Văn phòng trọn gói</option>
                                </select>
                            </div>
                            <div>
                                <label>Giá cho thuê tối đa (VNĐ)</label>
                                <input type="number" name="giaChoThue">
                            </div>
                            <div>
                                <label>Tầng</label>
                                <input type="number" name="tang">
                            </div>
                            <button type="submit">Tìm kiếm</button>
                        </form>
                    </div>

                    <table border="1">
                        <thead>
                            <tr>
                                <th>Mã MB</th>
                                <th>Diện tích (m2)</th>
                                <th>Trạng thái</th>
                                <th>Tầng</th>
                                <th>Loại văn phòng</th>
                                <th>Giá cho thuê (VNĐ)</th>
                                <th>Ngày bắt đầu</th>
                                <th>Ngày kết thúc</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="mb" items="${list}">
                                <tr>
                                    <td>${mb.maMatBang}</td>
                                    <td>${mb.dienTich}</td>
                                    <td>${mb.trangThai}</td>
                                    <td>${mb.tang}</td>
                                    <td>${mb.loaiMatBang}</td>
                                    <td>
                                        <fmt:formatNumber value="${mb.giaChoThue}" pattern="#,###" />
                                    </td>
                                    <td>${mb.formattedNgayBatDau}</td>
                                    <td>${mb.formattedNgayKetThuc}</td>
                                    <td>
                                        <button onclick="confirmDelete('${mb.maMatBang}')">Xóa</button>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>

                    <script>
                        function confirmDelete(id) {
                            if (confirm('Bạn có chắc chắn muốn xóa mặt bằng với mã số ' + id + ' không?')) {
                                window.location.href = 'mat-bang?action=delete&id=' + id;
                            }
                        }
                    </script>
                </div>
            </body>

            </html>