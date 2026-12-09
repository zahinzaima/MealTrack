<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<c:set var="pageTitle" value="Monthly Report" />
<%@ include file="../header.jsp" %>

<style>
.main-content { margin-left: 0; padding: 30px; }
.page-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; }
.page-header h2 { font-size: 22px; font-weight: 700; color: #222; }

/* Month filter */
.filter-bar { display: flex; gap: 10px; align-items: center; }
.filter-bar select {
    padding: 8px 14px; border: 1.5px solid #ddd; border-radius: 20px;
    font-size: 13px; outline: none; cursor: pointer;
}
.filter-bar select:focus { border-color: #e91e8c; }
.btn-filter {
    padding: 8px 18px; background: #e91e8c; color: white;
    border: none; border-radius: 20px; cursor: pointer; font-size: 13px; font-weight: 600;
}
.btn-filter:hover { background: #c2185b; }

/* Summary cards */
.summary-cards { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin-bottom: 30px; }
.summary-card {
    background: white; border-radius: 14px; padding: 20px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.06); text-align: center;
    border-top: 4px solid #e91e8c;
}
.summary-card .card-icon { font-size: 28px; margin-bottom: 8px; }
.summary-card .card-value { font-size: 26px; font-weight: 700; color: #e91e8c; }
.summary-card .card-label { font-size: 12px; color: #999; margin-top: 4px; text-transform: uppercase; letter-spacing: 1px; }

/* Charts */
.charts-row { display: grid; grid-template-columns: 2fr 1fr; gap: 20px; margin-bottom: 30px; }
.chart-card {
    background: white; border-radius: 14px; padding: 24px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.06);
}
.chart-card h3 { font-size: 15px; font-weight: 700; color: #333; margin-bottom: 20px; }

/* Table */
.table-card {
    background: white; border-radius: 14px; padding: 24px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.06);
}
.table-card h3 { font-size: 15px; font-weight: 700; color: #333; margin-bottom: 15px; }
.report-table { width: 100%; border-collapse: collapse; }
.report-table th {
    text-align: left; padding: 10px 15px; font-size: 11px;
    color: #aaa; text-transform: uppercase; letter-spacing: 1px;
    border-bottom: 2px solid #f0f0f0;
}
.report-table td { padding: 12px 15px; font-size: 14px; border-bottom: 1px solid #f8f8f8; }
.report-table tr:hover td { background: #fdf0f7; }
.amount-cell { font-weight: 700; color: #e91e8c; }
.rank-badge {
    display: inline-flex; align-items: center; justify-content: center;
    width: 24px; height: 24px; border-radius: 50%;
    background: #f0f0f0; font-size: 12px; font-weight: 700; color: #666;
}
.rank-badge.gold { background: #fff8e1; color: #f9a825; }
.rank-badge.silver { background: #f5f5f5; color: #9e9e9e; }
.rank-badge.bronze { background: #fbe9e7; color: #bf360c; }
.empty-msg { text-align: center; color: #bbb; padding: 30px; font-size: 14px; }
</style>

<div class="topbar" style="margin-left:0;">
    <div style="display:flex; align-items:center; gap:25px;">
        <span style="font-size:18px; font-weight:700; color:#e91e8c;">🍽 MyToken</span>
        <a href="${pageContext.request.contextPath}/admin/dashboard" style="color:#555; text-decoration:none; font-size:14px;">📊 Dashboard</a>
        <a href="${pageContext.request.contextPath}/admin/canteens" style="color:#555; text-decoration:none; font-size:14px;">🏪 Canteens</a>
        <a href="${pageContext.request.contextPath}/admin/tokens" style="color:#555; text-decoration:none; font-size:14px;">🎫 Tokens</a>
        <a href="${pageContext.request.contextPath}/admin/users" style="color:#555; text-decoration:none; font-size:14px;">👥 Users</a>
        <a href="${pageContext.request.contextPath}/admin/report" style="color:#e91e8c; text-decoration:none; font-size:14px; font-weight:600;">📈 Report</a>
    </div>
    <div class="topbar-right">
        <div class="user-info">
            <span class="user-name">${sessionScope.userName}</span>
            <span class="user-role">${sessionScope.userRole}</span>
        </div>
        <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Logout</a>
    </div>
</div>

<div class="main-content">
    <div class="page-header">
        <h2>📈 Monthly Report</h2>
        <form method="get" class="filter-bar">
            <select name="month">
                <c:forEach begin="1" end="12" var="m">
                    <option value="${m}" ${m == selectedMonth ? 'selected' : ''}>
                        <c:choose>
                            <c:when test="${m==1}">January</c:when>
                            <c:when test="${m==2}">February</c:when>
                            <c:when test="${m==3}">March</c:when>
                            <c:when test="${m==4}">April</c:when>
                            <c:when test="${m==5}">May</c:when>
                            <c:when test="${m==6}">June</c:when>
                            <c:when test="${m==7}">July</c:when>
                            <c:when test="${m==8}">August</c:when>
                            <c:when test="${m==9}">September</c:when>
                            <c:when test="${m==10}">October</c:when>
                            <c:when test="${m==11}">November</c:when>
                            <c:when test="${m==12}">December</c:when>
                        </c:choose>
                    </option>
                </c:forEach>
            </select>
            <select name="year">
                <c:forEach begin="2024" end="2027" var="y">
                    <option value="${y}" ${y == selectedYear ? 'selected' : ''}>${y}</option>
                </c:forEach>
            </select>
            <button type="submit" class="btn-filter">Filter</button>
        </form>
    </div>

    <!-- Summary Cards -->
    <div class="summary-cards">
        <div class="summary-card">
            <div class="card-icon">🎫</div>
            <div class="card-value">${summary.totalBookings}</div>
            <div class="card-label">Total Bookings</div>
        </div>
        <div class="summary-card">
            <div class="card-icon">💰</div>
            <div class="card-value">৳<fmt:formatNumber value="${summary.totalRevenue}" pattern="#,##0"/></div>
            <div class="card-label">Total Revenue</div>
        </div>
        <div class="summary-card">
            <div class="card-icon">👥</div>
            <div class="card-value">${summary.activeUsers}</div>
            <div class="card-label">Active Employees</div>
        </div>
        <div class="summary-card">
            <div class="card-icon">🏷️</div>
            <div class="card-value">${totalTokens}</div>
            <div class="card-label">Total Tokens</div>
        </div>
    </div>

    <!-- Charts -->
    <div class="charts-row">
        <div class="chart-card">
            <h3>📊 Bookings per Employee</h3>
            <canvas id="barChart" height="120"></canvas>
        </div>
        <div class="chart-card">
            <h3>🥧 Category Breakdown</h3>
            <canvas id="pieChart" height="120"></canvas>
        </div>
    </div>

    <!-- Table -->
    <div class="table-card">
        <h3>👥 Employee Due List</h3>
        <c:choose>
            <c:when test="${empty userStats}">
                <div class="empty-msg">No bookings found for this month.</div>
            </c:when>
            <c:otherwise>
                <table class="report-table">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Employee</th>
                            <th>Total Bookings</th>
                            <th>Amount Due</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="stat" items="${userStats}" varStatus="loop">
                            <tr>
                                <td>
                                    <span class="rank-badge ${loop.index==0?'gold':loop.index==1?'silver':loop.index==2?'bronze':''}">
                                        ${loop.index + 1}
                                    </span>
                                </td>
                                <td>${stat.name}</td>
                                <td>${stat.bookings}</td>
                                <td class="amount-cell">৳<fmt:formatNumber value="${stat.amount}" pattern="#,##0.00"/></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
<script>
// Bar Chart - Employee bookings
const userLabels = [<c:forEach var="empStat" items="${userStats}" varStatus="l">'${empStat.name}'${!l.last?',':''}</c:forEach>];
const userBookings = [<c:forEach var="empStat" items="${userStats}" varStatus="l">${empStat.bookings}${!l.last?',':''}</c:forEach>];
const userAmounts = [<c:forEach var="empStat" items="${userStats}" varStatus="l">${empStat.amount}${!l.last?',':''}</c:forEach>];

new Chart(document.getElementById('barChart'), {
    type: 'bar',
    data: {
        labels: userLabels,
        datasets: [{
            label: 'Bookings',
            data: userBookings,
            backgroundColor: 'rgba(233,30,140,0.2)',
            borderColor: '#e91e8c',
            borderWidth: 2,
            borderRadius: 6
        }, {
            label: 'Amount (৳)',
            data: userAmounts,
            backgroundColor: 'rgba(194,24,91,0.15)',
            borderColor: '#c2185b',
            borderWidth: 2,
            borderRadius: 6
        }]
    },
    options: {
        responsive: true,
        plugins: { legend: { position: 'top' } },
        scales: { y: { beginAtZero: true } }
    }
});

// Pie Chart - Category
const catLabels = [<c:forEach var="catStat" items="${categoryStats}" varStatus="l">'${catStat.category}'${!l.last?',':''}</c:forEach>];
const catData = [<c:forEach var="catStat" items="${categoryStats}" varStatus="l">${catStat.total}${!l.last?',':''}</c:forEach>];

new Chart(document.getElementById('pieChart'), {
    type: 'doughnut',
    data: {
        labels: catLabels,
        datasets: [{
            data: catData,
            backgroundColor: ['#e91e8c', '#1565c0', '#43a047', '#f9a825'],
            borderWidth: 2,
            borderColor: '#fff'
        }]
    },
    options: {
        responsive: true,
        plugins: { legend: { position: 'bottom' } }
    }
});
</script>

</body>
</html>