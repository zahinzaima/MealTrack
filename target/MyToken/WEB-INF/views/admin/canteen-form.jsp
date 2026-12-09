<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<c:set var="pageTitle" value="Canteen Manager" />
<%@ include file="../header.jsp" %>
<div class="topbar" style="margin-left:0;">
    <div style="display:flex; align-items:center; gap:25px;">
        <span style="font-size:18px; font-weight:700; color:#e91e8c;">🍽 MyToken</span>
        <a href="${pageContext.request.contextPath}/admin/dashboard"
           style="color:#555; text-decoration:none; font-size:14px;">🏠 Dashboard</a>
        <a href="${pageContext.request.contextPath}/admin/canteen"
           style="color:#e91e8c; text-decoration:none; font-size:14px; font-weight:600;">🏪 Canteen</a>
        <a href="${pageContext.request.contextPath}/admin/token"
           style="color:#555; text-decoration:none; font-size:14px;">🎫 Token</a>
        <a href="${pageContext.request.contextPath}/admin/user"
           style="color:#555; text-decoration:none; font-size:14px;">👥 Users</a>
        <a href="${pageContext.request.contextPath}/admin/report"
           style="color:#555; text-decoration:none; font-size:14px;">📊 Report</a>
    </div>
    <div class="topbar-right">
        <div class="user-info">
            <span class="user-name">${sessionScope.userName}</span>
            <span class="user-role">${sessionScope.userRole}</span>
        </div>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Logout</a>
    </div>
</div>

<div class="main-content" style="margin-left:0;">

    <div class="page-header">
        <h2>${canteen == null ? 'Create Canteen' : 'Edit Canteen'}</h2>
        <a href="${pageContext.request.contextPath}/admin/canteen"
           class="btn btn-secondary">← Back to List</a>
    </div>

    <div class="card" style="max-width: 600px;">
        <form action="${pageContext.request.contextPath}/admin/canteen" method="post">
            <input type="hidden" name="action" value="${canteen == null ? 'create' : 'edit'}" />
            <c:if test="${canteen != null}">
                <input type="hidden" name="canteenId" value="${canteen.canteenId}" />
            </c:if>

            <div class="form-group">
                <label>Canteen Name *</label>
                <input type="text" name="name" class="form-control"
                       value="${canteen.name}" placeholder="Enter canteen name" required />
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Opening Time *</label>
                    <input type="time" name="openingTime" class="form-control"
                           value="${canteen.openingTime}" required />
                </div>
                <div class="form-group">
                    <label>Closing Time *</label>
                    <input type="time" name="closingTime" class="form-control"
                           value="${canteen.closingTime}" required />
                </div>
            </div>

            <div class="form-group">
                <label>Status</label>
                <select name="status" class="form-control">
                    <option value="ACTIVE" ${canteen.status == 'ACTIVE' ? 'selected' : ''}>Active</option>
                    <option value="INACTIVE" ${canteen.status == 'INACTIVE' ? 'selected' : ''}>Inactive</option>
                </select>
            </div>

            <div style="display:flex; gap:10px; margin-top:10px;">
                <button type="submit" class="btn btn-primary">
                    ${canteen == null ? 'Create Canteen' : 'Update Canteen'}
                </button>
                <a href="${pageContext.request.contextPath}/admin/canteen"
                   class="btn btn-secondary">Cancel</a>
            </div>
        </form>
    </div>
</div>

</body>
</html>