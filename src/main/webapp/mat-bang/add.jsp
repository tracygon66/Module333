<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html lang="vi">

        <head>
            <meta charset="UTF-8">
            <title>Thêm mới mặt bằng</title>
            <style>
                .container {
                    padding: 30px;
                    max-width: 800px;
                    margin: 0 auto;
                }

                form div {
                    margin-bottom: 15px;
                }

                label {
                    display: block;
                    margin-bottom: 5px;
                    font-weight: bold;
                }

                .error-message {
                    color: red;
                    font-size: 0.9em;
                }

                input[type="text"],
                input[type="number"],
                input[type="date"],
                select,
                textarea {
                    width: 100%;
                    padding: 8px;
                    box-sizing: border-box;
                }
            </style>
        </head>

        <body>
            <div class="container">
                <h2>Thêm mới mặt bằng cho thuê</h2>

                <c:if test="${not empty error}">
                    <p style="color: red;">${error}</p>
                </c:if>

                <form action="mat-bang" method="post" id="addForm" onsubmit="return validateForm()">
                    <input type="hidden" name="action" value="add">

                    <div>
                        <label>Mã mặt bằng (*)</label>
                        <input type="text" name="maMatBang" id="maMatBang" placeholder="XXX-XX-XX" value="${maMatBang}">
                        <span id="errMa" class="error-message"></span>
                    </div>
                    <div>
                        <label>Diện tích (m2) (*)</label>
                        <input type="number" step="0.1" name="dienTich" id="dienTich" value="${dienTich}">
                        <span id="errDienTich" class="error-message"></span>
                    </div>
                    <div>
                        <label>Trạng thái (*)</label>
                        <select name="trangThai">
                            <option value="Trống" ${trangThai=='Trống' ? 'selected' : '' }>Trống</option>
                            <option value="Hạ tầng" ${trangThai=='Hạ tầng' ? 'selected' : '' }>Hạ tầng</option>
                            <option value="Đầy đủ" ${trangThai=='Đầy đủ' ? 'selected' : '' }>Đầy đủ</option>
                        </select>
                    </div>
                    <div>
                        <label>Tầng (*)</label>
                        <input type="number" name="tang" id="tang" value="${tang}">
                        <span id="errTang" class="error-message"></span>
                    </div>
                    <div>
                        <label>Loại văn phòng (*)</label>
                        <select name="loaiMatBang">
                            <option value="Văn phòng chia sẻ" ${loaiMatBang=='Văn phòng chia sẻ' ? 'selected' : '' }>Văn
                                phòng chia sẻ</option>
                            <option value="Văn phòng trọn gói" ${loaiMatBang=='Văn phòng trọn gói' ? 'selected' : '' }>
                                Văn
                                phòng trọn gói</option>
                        </select>
                    </div>
                    <div>
                        <label>Mô tả chi tiết</label>
                        <textarea name="moTaChiTiet">${moTaChiTiet}</textarea>
                    </div>
                    <div>
                        <label>Giá cho thuê (VNĐ) (*)</label>
                        <input type="number" name="giaChoThue" id="giaChoThue" value="${giaChoThue}">
                        <span id="errGia" class="error-message"></span>
                    </div>
                    <div>
                        <label>Ngày bắt đầu (*)</label>
                        <input type="date" name="ngayBatDau" id="ngayBatDau" value="${ngayBatDau}">
                        <span id="errNgayStart" class="error-message"></span>
                    </div>
                    <div>
                        <label>Ngày kết thúc (*)</label>
                        <input type="date" name="ngayKetThuc" id="ngayKetThuc" value="${ngayKetThuc}">
                        <span id="errNgayEnd" class="error-message"></span>
                    </div>

                    <button type="submit">Lưu thông tin</button>
                    <a href="mat-bang">Hủy</a>
                </form>

                <script>
                    function validateForm() {
                        let isValid = true;
                        const ma = document.getElementById('maMatBang').value;
                        const dienTich = document.getElementById('dienTich').value;
                        const tang = document.getElementById('tang').value;
                        const gia = document.getElementById('giaChoThue').value;
                        const start = document.getElementById('ngayBatDau').value;
                        const end = document.getElementById('ngayKetThuc').value;

                        document.querySelectorAll('.error-message').forEach(e => e.innerText = '');

                        const maRegex = /^[A-Z0-9]{3}-[A-Z0-9]{2}-[A-Z0-9]{2}$/;
                        if (!maRegex.test(ma)) {
                            document.getElementById('errMa').innerText = 'Mã mặt bằng không đúng định dạng XXX-XX-XX';
                            isValid = false;
                        }

                        if (dienTich <= 20) {
                            document.getElementById('errDienTich').innerText = 'Diện tích phải lớn hơn 20m2';
                            isValid = false;
                        }

                        if (tang < 1 || tang > 15) {
                            document.getElementById('errTang').innerText = 'Tầng phải từ 1 đến 15';
                            isValid = false;
                        }

                        if (gia <= 1000000) {
                            document.getElementById('errGia').innerText = 'Giá tiền phải lớn hơn 1.000.000 VNĐ';
                            isValid = false;
                        }

                        if (start && end) {
                            const sDate = new Date(start);
                            const eDate = new Date(end);
                            if (sDate >= eDate) {
                                document.getElementById('errNgayEnd').innerText = 'Ngày kết thúc phải lớn hơn ngày bắt đầu';
                                isValid = false;
                            }
                        } else {
                            if (!start) document.getElementById('errNgayStart').innerText = 'Vui lòng chọn ngày bắt đầu';
                            if (!end) document.getElementById('errNgayEnd').innerText = 'Vui lòng chọn ngày kết thúc';
                            isValid = false;
                        }

                        return isValid;
                    }
                </script>
            </div>
        </body>

        </html>