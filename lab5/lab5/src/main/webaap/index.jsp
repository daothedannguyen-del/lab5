<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản lý User - PolyOE</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; }
        .container { max-width: 1200px; margin: 0 auto; padding: 20px; }
        .header { text-align: center; padding: 40px 20px; color: white; }
        .header h1 { font-size: 48px; margin-bottom: 10px; }
        .header p { font-size: 18px; opacity: 0.9; }
        .menu { display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 20px; margin-top: 40px; }
        .card { background: white; border-radius: 10px; padding: 30px; text-align: center; transition: transform 0.3s; box-shadow: 0 10px 30px rgba(0,0,0,0.2); }
        .card:hover { transform: translateY(-5px); }
        .card h3 { color: #667eea; margin-bottom: 15px; font-size: 24px; }
        .card p { color: #666; margin-bottom: 20px; }
        .btn { display: inline-block; padding: 10px 30px; background: #667eea; color: white; text-decoration: none; border-radius: 5px; transition: 0.3s; }
        .btn:hover { background: #764ba2; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>📋 HỆ THỐNG QUẢN LÝ USER</h1>
            <p>PolyOE - Lab 5 | Hibernate JPA + Servlet + JSP</p>
        </div>
        
        <div class="menu">
            <div class="card">
                <h3>👥 Danh sách User</h3>
                <p>Xem, thêm, sửa, xóa thông tin người dùng</p>
                <a href="${pageContext.request.contextPath}/user?action=list" class="btn">Quản lý User</a>
            </div>
            
            <div class="card">
                <h3>🔍 Tìm kiếm nâng cao</h3>
                <p>Tìm user có email @fpt.edu.vn và không phải admin</p>
                <a href="${pageContext.request.contextPath}/searchFpt" class="btn">Tìm FPT User</a>
            </div>
            
            <div class="card">
                <h3>📊 Thống kê</h3>
                <p>Xem thống kê và báo cáo</p>
                <a href="${pageContext.request.contextPath}/user?action=list" class="btn">Xem thống kê</a>
            </div>
        </div>
    </div>
</body>
</html>