<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thêm User mới</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f4f4; margin: 0; padding: 20px; }
        .container { max-width: 600px; margin: 0 auto; background: white; border-radius: 10px; padding: 30px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        h2 { color: #667eea; margin-bottom: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; color: #333; }
        input[type="text"], input[type="password"], input[type="email"] { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; font-size: 16px; }
        input[type="checkbox"] { margin-right: 10px; }
        .btn-submit { background: #28a745; color: white; padding: 10px 30px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; }
        .btn-back { background: #6c757d; color: white; padding: 10px 30px; border: none; border-radius: 5px; cursor: pointer; text-decoration: none; display: inline-block; margin-right: 10px; }
        .btn-submit:hover { background: #218838; }
        .error { background: #f8d7da; color: #721c24; padding: 10px; border-radius: 5px; margin-bottom: 20px; border: 1px solid #f5c6cb; }
    </style>
</head>
<body>
    <div class="container">
        <h2>➕ Thêm User mới</h2>
        
        <c:if test="${not empty error}">
            <div class="error">❌ ${error}</div>
        </c:if>
        
        <form action="${pageContext.request.contextPath}/user" method="post">
            <input type="hidden" name="action" value="add">
            
            <div class="form-group">
                <label>ID:</label>
                <input type="text" name="id" required value="${user.id}">
            </div>
            
            <div class="form-group">
                <label>Mật khẩu:</label>
                <input type="password" name="password" required>
            </div>
            
            <div class="form-group">
                <label>Họ tên:</label>
                <input type="text" name="fullname" required value="${user.fullname}">
            </div>
            
            <div class="form-group">
                <label>Email:</label>
                <input type="email" name="email" required value="${user.email}">
                <small style="color: #666;">Ví dụ: example@gmail.com</small>
            </div>
            
            <div class="form-group">
                <label>Số điện thoại:</label>
                <input type="text" name="phone" placeholder="0912345678" value="${user.phone}">
                <small style="color: #666;">Số điện thoại Việt Nam (10 số, bắt đầu bằng 03,05,07,08,09)</small>
            </div>
            
            <div class="form-group">
                <label>
                    <input type="checkbox" name="admin"> Quyền Admin
                </label>
            </div>
            
            <div style="margin-top: 20px;">
                <a href="${pageContext.request.contextPath}/user?action=list" class="btn-back">🔙 Quay lại</a>
                <button type="submit" class="btn-submit">💾 Lưu lại</button>
            </div>
        </form>
    </div>
</body>
</html>