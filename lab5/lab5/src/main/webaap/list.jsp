<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Danh sách User</title>
    <style>
        body { font-family: Arial, sans-serif; background: #f4f4f4; margin: 0; padding: 20px; }
        .container { max-width: 1200px; margin: 0 auto; background: white; border-radius: 10px; padding: 20px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        h2 { color: #667eea; margin-bottom: 20px; }
        .btn-add { background: #28a745; color: white; padding: 10px 20px; text-decoration: none; border-radius: 5px; display: inline-block; margin-bottom: 20px; }
        .btn-back { background: #6c757d; color: white; padding: 10px 20px; text-decoration: none; border-radius: 5px; display: inline-block; margin-bottom: 20px; margin-right: 10px; }
        .btn-add:hover { background: #218838; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #667eea; color: white; }
        tr:hover { background: #f5f5f5; }
        .btn-edit { background: #ffc107; color: #333; padding: 5px 10px; text-decoration: none; border-radius: 3px; margin-right: 5px; }
        .btn-delete { background: #dc3545; color: white; padding: 5px 10px; text-decoration: none; border-radius: 3px; }
        .btn-edit:hover { background: #e0a800; }
        .btn-delete:hover { background: #c82333; }
        .admin-badge { background: #28a745; color: white; padding: 3px 8px; border-radius: 3px; font-size: 12px; }
        .user-badge { background: #6c757d; color: white; padding: 3px 8px; border-radius: 3px; font-size: 12px; }
        .msg { padding: 10px; margin-bottom: 20px; border-radius: 5px; }
        .msg-success { background: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
    </style>
</head>
<body>
    <div class="container">
        <h2>📋 Danh sách người dùng</h2>
        
        <div style="margin-bottom: 20px;">
            <a href="${pageContext.request.contextPath}/" class="btn-back">🏠 Trang chủ</a>
            <a href="${pageContext.request.contextPath}/user?action=add" class="btn-add">➕ Thêm User mới</a>
        </div>
        
        <c:if test="${param.msg != null}">
            <div class="msg msg-success">
                <c:choose>
                    <c:when test="${param.msg == 'added'}">✅ Thêm user thành công!</c:when>
                    <c:when test="${param.msg == 'updated'}">✅ Cập nhật user thành công!</c:when>
                    <c:when test="${param.msg == 'deleted'}">✅ Xóa user thành công!</c:when>
                </c:choose>
            </div>
        </c:if>
        
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Họ tên</th>
                    <th>Email</th>
                    <th>Số điện thoại</th>
                    <th>Vai trò</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${users}" var="user">
                    <tr>
                        <td>${user.id}</td>
                        <td>${user.fullname}</td>
                        <td>${user.email}</td>
                        <td>${user.phone != null ? user.phone : '---'}</td>
                        <td>
                            <c:choose>
                                <c:when test="${user.admin}">
                                    <span class="admin-badge">👑 Admin</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="user-badge">👤 User</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>
                            <a href="${pageContext.request.contextPath}/user?action=edit&id=${user.id}" class="btn-edit">✏️ Sửa</a>
                            <a href="${pageContext.request.contextPath}/user?action=delete&id=${user.id}" 
                               class="btn-delete" 
                               onclick="return confirm('Bạn có chắc muốn xóa user ${user.fullname}?')">🗑️ Xóa</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
        
        <c:if test="${empty users}">
            <p style="text-align: center; padding: 20px;">📭 Chưa có dữ liệu user nào!</p>
        </c:if>
    </div>
</body>
</html>