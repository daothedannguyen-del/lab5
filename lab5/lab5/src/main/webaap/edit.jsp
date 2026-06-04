<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sửa thông tin User</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f4f4; margin: 0; padding: 20px; }
        .container { max-width: 600px; margin: 0 auto; background: white; border-radius: 10px; padding: 30px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        h2 { color: #667eea; margin-bottom: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; color: #333; }
        input[type="text"], input[type="password"], input[type="email"] { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; font-size: 16px; }
        input[readonly] { background: #e9ecef; }
        input[type="checkbox"] { margin-right: 10px; }
        .btn-submit { background: #ffc107; color: #333; padding: 10px 30px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; }
        .btn-back { background: #6c757d; color: white; padding: 10px 30px; border: none; border-radius: 5px; cursor: pointer; text-decoration: none; display: inline-block; margin-right: 10px; }
        .btn-submit:hover { background: #e0a800; }
        .error { background: #f8d7da; color: #721c24; padding: 10px; border-radius: 5px; margin-bottom: 20px; border: 1px solid #f5c6cb; }
    </style>
</head>
<body>
    <div class="container">
        <h2>✏️ Sửa thông tin User</h2>
        
        <c:if test="${not empty error}">
            <div class="error">❌ ${error}</div>
        </c:if>
        
        <form action="${pageContext.request.contextPath}/user" method="post">
            <input type="hidden" name="action" value="edit">
            
            <div class="form-group">
                <label>ID:</label>
                <input type="text" name="id" readonly value="${user.id}">
                <small style="color: #666;">Không thể thay đổi ID</small>
            </div>
            
            <div class="form-group">
                <label>Mật khẩu mới:</label>
                <input type="password" name="password" value="${user.password}">
            </div>
            
            <div class="form-group">
                <label>Họ tên:</label>
                <input type="text" name="fullname" required value="${user.fullname}">
            </div>
            
            <div class="form-group">
                <label>Email:</label>
                <input type="email" name="email" required value="${user.email}">
            </div>
            
            <div class="form-group">
                <label>Số điện thoại:</label>
                <input type="text" name="phone" value="${user.phone}">
            </div>
            
            <div class="form-group">