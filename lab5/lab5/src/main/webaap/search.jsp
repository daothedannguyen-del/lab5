<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Tìm kiếm User - PolyOE</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: Arial, sans-serif; background: #f4f4f4; padding: 20px; }
        .container { max-width: 1200px; margin: 0 auto; background: white; border-radius: 10px; padding: 30px; box-shadow: 0 0 10px rgba(0,0,0,0.1); }
        h2 { color: #667eea; margin-bottom: 20px; border-left: 4px solid #667eea; padding-left: 15px; }
        h3 { color: #764ba2; margin: 20px 0 10px 0; }
        .btn-back { background: #6c757d; color: white; padding: 10px 20px; text-decoration: none; border-radius: 5px; display: inline-block; margin-bottom: 20px; }
        .btn-back:hover { background: #5a6268; }
        .search-box { background: #f8f9fa; padding: 20px; border-radius: 8px; margin-bottom: 30px; border: 1px solid #dee2e6; }
        .search-form { display: flex; gap: 10px; margin-bottom: 15px; }
        .search-input { flex: 1; padding: 12px; border: 1px solid #ddd; border-radius: 5px; font-size: 16px; }
        .search-btn { background: #007bff; color: white; padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; }
        .search-btn:hover { background: #0056b3; }
        .fpt-btn { background: #28a745; color: white; padding: 12px 30px; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; text-decoration: none; display: inline-block; }
        .fpt-btn:hover { background: #218838; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background: #667eea; color: white; }
        tr:hover { background: #f5f5f5; }
        .admin-badge { background: #28a745; color: white; padding: 3px 8px; border-radius: 3px; font-size: 12px; }
        .user-badge { background: #6c757d; color: white; padding: 3px 8px; border-radius: 3px; font-size: 12px; }
        .fpt-badge { background: #fd7e14; color: white; padding: 3px 8px; border-radius: 3px; font-size: 12px; }
        .info-box { background: #d1ecf1; color: #0c5460; padding: 15px; border-radius: 5px; margin-bottom: 20px; border: 1px solid #bee5eb; }
        .no-data { text-align: center; padding: 40px; color: #999; }
        hr { margin: 20px 0; border: none; border-top: 2px solid #e9ecef; }
    </style>
</head>
<body>
    <div class="container">
        <a href="${pageContext.request.contextPath}/" class="btn-back">🏠 Quay lại trang chủ</a>
        
        <h2>🔍 TÌM KIẾM USER NÂNG CAO</h2>
        
        <!-- Bài 3: Tìm user có email @fpt.edu.vn và không phải admin -->
        <div class="search-box">
            <h3>📌 Yêu cầu Bài 3:</h3>
            <div class="info-box">
                <strong>📝 Mô tả:</strong> Tìm và xuất họ tên và email của những user có email kết thúc bởi <strong>"@fpt.edu.vn"</strong> và có vai trò <strong>không phải là admin</strong>.
                <br>
                <strong>🔧 JPQL:</strong> SELECT o FROM User o WHERE o.email LIKE :search AND o.admin = :role
                <br>
                <strong>⚙️ Tham số:</strong> search = "%@fpt.edu.vn", role = false
            </div>
            
            <form action="${pageContext.request.contextPath}/searchFpt" method="get">
                <button type="submit" class="fpt-btn">🎯 Tìm user FPT (non-admin)</button>
            </form>
        </div>
        
        <!-- Kết quả tìm kiếm FPT users -->
        <c:if test="${not empty fptUsers}">
            <h3>📧 KẾT QUẢ: USER CÓ EMAIL @FPT.EDU.VN (KHÔNG PHẢI ADMIN)</h3>
            <table>
                <thead>
                    <tr>
                        <th>STT</th>
                        <th>ID</th>
                        <th>Họ tên</th>
                        <th>Email</th>
                        <th>Số điện thoại</th>
                        <th>Vai trò</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${fptUsers}" var="user" varStatus="status">
                        <tr>
                            <td>${status.index + 1}</td>
                            <td>${user.id}</td>
                            <td><strong>${user.fullname}</strong></td>
                            <td><span class="fpt-badge">${user.email}</span></td>
                            <td>${user.phone != null ? user.phone : '---'}</td>
                            <td><span class="user-badge">👤 User</span></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:if>
        
        <c:if test="${empty fptUsers and param.fromFpt != null}">
            <div class="no-data">
                <p>🔍 Không tìm thấy user nào có email @fpt.edu.vn và không phải admin!</p>
            </div>
        </c:if>
        
        <hr>
        
        <!-- Tìm kiếm tự do theo từ khóa -->
        <div class="search-box">
            <h3>🔎 Tìm kiếm user theo từ khóa</h3>
            <form action="${pageContext.request.contextPath}/user" method="get" class="search-form">
                <input type="hidden" name="action" value="search">
                <input type="text" name="keyword" class="search-input" 
                       placeholder="Nhập tên hoặc email cần tìm..." 
                       value="${param.keyword}">
                <button type="submit" class="search-btn">🔍 Tìm kiếm</button>
            </form>
        </div>
        
        <!-- Kết quả tìm kiếm tự do -->
        <c:if test="${not empty users}">
            <h3>📊 Kết quả tìm kiếm cho: "${keyword}"</h3>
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
                                <a href="${pageContext.request.contextPath}/user?action=edit&id=${user.id}" style="color: #ffc107;">✏️ Sửa</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:if>
        
        <c:if test="${empty users and not empty param.keyword}">
            <div class="no-data">
                <p>🔍 Không tìm thấy user nào với từ khóa "${param.keyword}"</p>
            </div>
        </c:if>
        
        <!-- Nút xem tất cả -->
        <div style="margin-top: 30px; text-align: center;">
            <a href="${pageContext.request.contextPath}/user?action=list" class="search-btn" style="background: #6c757d; text-decoration: none;">📋 Xem tất cả user</a>
        </div>
    </div>
</body>
</html>