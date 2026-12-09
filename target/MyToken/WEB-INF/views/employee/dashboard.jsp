<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ page import="java.util.*, java.text.*" %>
<c:set var="pageTitle" value="My Dashboard" />
<%@ include file="../header.jsp" %>

<style>
.employee-layout { margin-left: 0; display: flex; min-height: 100vh; }
.cal-main { flex: 1; padding: 30px; }
.cal-sidebar { width: 280px; background: white; border-left: 1px solid #eee; padding: 20px; }

/* Top bar */
.cal-topbar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; }
.cal-topbar h2 { font-size: 20px; font-weight: 700; color: #222; }
.cal-nav { display: flex; align-items: center; gap: 10px; }
.btn-today {
    padding: 7px 16px; border: 1.5px solid #ddd; border-radius: 20px;
    background: white; cursor: pointer; font-size: 13px; color: #444;
}
.btn-today:hover { border-color: #e91e8c; color: #e91e8c; }
.btn-nav {
    width: 30px; height: 30px; border: 1.5px solid #ddd; border-radius: 50%;
    background: white; cursor: pointer; display: flex; align-items: center;
    justify-content: center; font-size: 14px; color: #444;
}
.btn-nav:hover { border-color: #e91e8c; color: #e91e8c; }
.month-label {
    padding: 7px 16px; border: 1.5px solid #ddd; border-radius: 20px;
    font-size: 13px; color: #444; font-weight: 500;
}
.btn-bulk {
    padding: 8px 18px; background: white; border: 1.5px solid #e91e8c;
    color: #e91e8c; border-radius: 20px; cursor: pointer; font-size: 13px;
    font-weight: 600; display: flex; align-items: center; gap: 5px;
}
.btn-bulk:hover { background: #e91e8c; color: white; }

/* Calendar */
.calendar { width: 100%; border-collapse: collapse; }
.calendar th {
    text-align: center; padding: 10px; font-size: 12px;
    color: #999; font-weight: 600; text-transform: uppercase;
}
.calendar td {
    border: 1px solid #f0f0f0; vertical-align: top;
    height: 90px; padding: 8px; position: relative; cursor: pointer;
}
.calendar td:hover { background: #fdf0f7; }
.calendar td.past { cursor: default; }
.calendar td.past:hover { background: white; }
.calendar td.today { background: #fce4ec; }
.calendar td.other-month .day-num { color: #ccc; }

.day-num {
    font-size: 15px; color: #444; font-weight: 500;
    display: inline-block; width: 30px; height: 30px;
    line-height: 30px; text-align: center; border-radius: 50%;
}
.today .day-num {
    background: #e91e8c; color: white; font-weight: 700;
}
.buy-token-hint {
    font-size: 11px; color: #e91e8c; font-weight: 600;
    margin-top: 5px; display: none;
}
.calendar td.future:hover .buy-token-hint { display: block; }

.booking-badge {
    display: inline-block; margin-top: 4px;
    background: #e3f2fd; color: #1565c0;
    font-size: 10px; padding: 2px 7px; border-radius: 10px;
    font-weight: 600;
}

/* Sidebar */
.sidebar-date { font-size: 14px; font-weight: 700; color: #333; margin-bottom: 15px; }
.sidebar-section { margin-bottom: 20px; }
.sidebar-label { font-size: 11px; color: #aaa; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 10px; }
.booking-card {
    background: #f8f8f8; border-radius: 10px; padding: 12px;
    margin-bottom: 10px; border-left: 3px solid #e91e8c;
}
.booking-card .token-name { font-weight: 600; color: #333; font-size: 14px; }
.booking-card .token-info { font-size: 12px; color: #888; margin-top: 3px; }
.canteen-tag {
    display: inline-flex; align-items: center; gap: 5px;
    background: #eee; border-radius: 15px; padding: 3px 10px;
    font-size: 11px; color: #555; margin-top: 6px;
}
.no-booking { color: #bbb; font-size: 13px; text-align: center; padding: 20px 0; }
.total-due {
    background: linear-gradient(135deg, #e91e8c, #c2185b);
    color: white; border-radius: 10px; padding: 15px;
    text-align: center; margin-bottom: 20px;
}
.total-due .label { font-size: 11px; opacity: 0.8; }
.total-due .amount { font-size: 24px; font-weight: 700; margin-top: 3px; }

/* Modal */
.modal-overlay {
    display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%;
    background: rgba(0,0,0,0.5); z-index: 1000; justify-content: center; align-items: center;
}
.modal-overlay.active { display: flex; }
.modal {
    background: white; border-radius: 16px; padding: 30px;
    width: 420px; max-width: 95%; box-shadow: 0 20px 60px rgba(0,0,0,0.2);
}
.modal h3 { font-size: 18px; color: #222; margin-bottom: 20px; }
.modal-label { font-size: 12px; color: #aaa; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 8px; }
.token-slider {
    display: flex; align-items: center; border: 1.5px solid #ddd;
    border-radius: 8px; overflow: hidden; margin-bottom: 20px;
}
.token-slider button {
    width: 36px; height: 44px; border: none; background: white;
    color: #e91e8c; cursor: pointer; font-size: 16px; font-weight: 700;
}
.token-slider button:hover { background: #fce4ec; }
.token-name-display {
    flex: 1; text-align: center; font-size: 14px; font-weight: 600;
    color: #333; padding: 10px;
}
.qty-control { display: flex; align-items: center; gap: 10px; margin-bottom: 20px; }
.qty-btn {
    width: 32px; height: 32px; border-radius: 50%; border: 1.5px solid #e91e8c;
    background: white; color: #e91e8c; font-size: 18px; font-weight: 700;
    cursor: pointer; display: flex; align-items: center; justify-content: center;
}
.qty-btn:hover { background: #e91e8c; color: white; }
.qty-num { font-size: 16px; font-weight: 700; color: #333; min-width: 30px; text-align: center; }
.token-price { font-size: 13px; color: #888; }
.modal-actions { display: flex; justify-content: flex-end; gap: 10px; margin-top: 10px; }
.btn-cancel { padding: 10px 20px; border: 1.5px solid #ddd; border-radius: 8px; background: white; cursor: pointer; font-size: 14px; }
.btn-confirm { padding: 10px 20px; background: #e91e8c; color: white; border: none; border-radius: 8px; cursor: pointer; font-size: 14px; font-weight: 600; }
.btn-confirm:hover { background: #c2185b; }

/* Bulk Modal */
.form-row-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; margin-bottom: 20px; }
.form-field label { font-size: 12px; color: #aaa; text-transform: uppercase; letter-spacing: 1px; display: block; margin-bottom: 6px; }
.form-field input { width: 100%; padding: 10px 12px; border: 1.5px solid #ddd; border-radius: 8px; font-size: 14px; outline: none; }
.form-field input:focus { border-color: #e91e8c; }
.info-box { background: #fff8e1; border-left: 3px solid #ffc107; padding: 10px 14px; border-radius: 6px; font-size: 12px; color: #795548; margin-bottom: 20px; }
</style>


<div>
    <!-- Topbar -->
    <div class="topbar" style="margin-left:0;">
        <div style="display:flex; align-items:center; gap:25px;">
            <span style="font-size:18px; font-weight:700; color:#e91e8c;">🍽 MyToken</span>
            <a href="${pageContext.request.contextPath}/employee/dashboard"
            style="color:#e91e8c; text-decoration:none; font-size:14px; font-weight:600;">🏠 Home</a>
            <a href="${pageContext.request.contextPath}/employee/monthly-due"
            style="color:#555; text-decoration:none; font-size:14px;">💰 Monthly Due</a>
        </div>
        <div class="topbar-right">
            <div class="user-info">
                <span class="user-name">${sessionScope.userName}</span>
                <span class="user-role">${sessionScope.userRole}</span>
            </div>
            <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Logout</a>
        </div>
    </div>

    <c:if test="${param.success != null}">
        <div class="alert alert-success" style="margin:15px 30px 0;">${param.success}</div>
    </c:if>
    <c:if test="${param.error != null}">
        <div class="alert alert-error" style="margin:15px 30px 0;">${param.error}</div>
    </c:if>

    <div class="employee-layout">
        <!-- Calendar Main -->
        <div class="cal-main">
            <div class="cal-topbar">
                <h2 id="todayLabel">Today - <span id="todayDate"></span></h2>
                <div style="display:flex; gap:10px; align-items:center;">
                    <button class="btn-bulk" onclick="openBulkModal()">Buy for multiple days &gt;</button>
                    <button class="btn-today" onclick="goToToday()">Today</button>
                    <button class="btn-nav" onclick="prevMonth()">&#8249;</button>
                    <span class="month-label" id="monthLabel"></span>
                    <button class="btn-nav" onclick="nextMonth()">&#8250;</button>
                </div>
            </div>

            <table class="calendar" id="calendarTable">
                <thead>
                    <tr>
                        <th>SUN</th><th>MON</th><th>TUE</th><th>WED</th><th>THU</th><th>FRI</th><th>SAT</th>
                    </tr>
                </thead>
                <tbody id="calendarBody"></tbody>
            </table>
        </div>

        <!-- Right Sidebar -->
        <div class="cal-sidebar">
            <div class="total-due">
                <div class="label">This Month's Due</div>
                <div class="amount">৳ <fmt:formatNumber value="${monthlyTotal}" pattern="#,##0.00"/></div>
            </div>


            <div class="sidebar-section">
                <div class="sidebar-label">Booked Tokens</div>
                <div id="sidebarBookings">
                    <div class="no-booking">Select a date to see bookings</div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Buy Token Modal -->
<div class="modal-overlay" id="buyModal">
    <div class="modal">
        <h3 id="modalTitle">Buy Token</h3>
        <form action="${pageContext.request.contextPath}/employee/booking" method="post">
            <input type="hidden" name="action" value="single" />
            <input type="hidden" name="bookingDate" id="modalBookingDate" />
            <input type="hidden" name="tokenId" id="modalTokenId" />
            <input type="hidden" name="quantity" id="modalQtyInput" value="1" />

            <div class="modal-label">Canteen</div>
            <div class="token-slider">
                <button type="button" onclick="prevToken()">&#8249;</button>
                <div class="token-name-display" id="tokenDisplay">-</div>
                <button type="button" onclick="nextToken()">&#8250;</button>
            </div>

            <div class="modal-label">Quantity</div>
            <div class="qty-control">
                <button type="button" class="qty-btn" onclick="changeQty(-1)">-</button>
                <span class="qty-num" id="qtyDisplay">1</span>
                <button type="button" class="qty-btn" onclick="changeQty(1)">+</button>
                <span class="token-price" id="priceDisplay"></span>
            </div>

            <div class="modal-actions">
                <button type="button" class="btn-cancel" onclick="closeBuyModal()">Cancel</button>
                <button type="submit" class="btn-confirm">Confirm</button>
            </div>
        </form>
    </div>
</div>

<!-- Bulk Modal -->
<div class="modal-overlay" id="bulkModal">
    <div class="modal">
        <h3>Buy for multiple days</h3>
        <form action="${pageContext.request.contextPath}/employee/booking" method="post">
            <input type="hidden" name="action" value="bulk" />
            <input type="hidden" name="tokenId" id="bulkTokenId" />
            <input type="hidden" name="quantity" id="bulkQtyInput" value="1" />

            <div class="info-box">⚠ End date can be selected up to <strong>one month</strong> from start date.</div>

            <div class="form-row-2">
                <div class="form-field">
                    <label>Start Date</label>
                    <input type="date" name="startDate" id="bulkStart" required />
                </div>
                <div class="form-field">
                    <label>End Date</label>
                    <input type="date" name="endDate" id="bulkEnd" required />
                </div>
            </div>

            <div class="modal-label">Canteen</div>
            <div class="token-slider">
                <button type="button" onclick="prevBulkToken()">&#8249;</button>
                <div class="token-name-display" id="bulkTokenDisplay">-</div>
                <button type="button" onclick="nextBulkToken()">&#8250;</button>
            </div>

            <div class="modal-label" style="margin-top:15px;">Quantity per day</div>
            <div class="qty-control">
                <button type="button" class="qty-btn" onclick="changeBulkQty(-1)">-</button>
                <span class="qty-num" id="bulkQtyDisplay">1</span>
                <button type="button" class="qty-btn" onclick="changeBulkQty(1)">+</button>
            </div>

            <div class="modal-actions">
                <button type="button" class="btn-cancel" onclick="closeBulkModal()">Cancel</button>
                <button type="submit" class="btn-confirm">Confirm</button>
            </div>
        </form>
    </div>
</div>

<script>
// Data from server
const bookingsData = {};
<c:forEach var="booking" items="${myBookings}">
    <c:set var="dateKey" value="${booking.bookingDate}" />
    if (!bookingsData['${dateKey}']) bookingsData['${dateKey}'] = [];
    bookingsData['${dateKey}'].push({
        tokenName: '${booking.tokenName}',
        canteen: '${booking.canteenName}',
        category: '${booking.category}',
        qty: ${booking.quantity},
        amount: ${booking.totalPrice},
        status: '${booking.status}'
    });
</c:forEach>

const availableTokens = [];
<c:forEach var="tok" items="${tokenList}">
    availableTokens.push({
        id: ${tok.tokenId},
        name: '${tok.tokenName}',
        canteen: '${tok.canteenName}',
        price: ${tok.price}
    });
</c:forEach>

// Calendar state
let currentDate = new Date();
let today = new Date();
let selectedDate = null;
let currentTokenIdx = 0;
let currentQty = 1;
let bulkTokenIdx = 0;
let bulkQty = 1;

const monthNames = ['January','February','March','April','May','June',
                    'July','August','September','October','November','December'];
const dayNames = ['SUN','MON','TUE','WED','THU','FRI','SAT'];

function formatDate(d) {
    let y = d.getFullYear();
    let m = String(d.getMonth()+1).padStart(2,'0');
    let day = String(d.getDate()).padStart(2,'0');
    return y+'-'+m+'-'+day;
}

function formatDisplayDate(d) {
    return d.getDate() + ' ' + monthNames[d.getMonth()].substring(0,3) + ' ' + d.getFullYear();
}

function renderCalendar() {
    document.getElementById('monthLabel').textContent = monthNames[currentDate.getMonth()] + ', ' + currentDate.getFullYear();
    document.getElementById('todayDate').textContent = formatDisplayDate(today);

    let firstDay = new Date(currentDate.getFullYear(), currentDate.getMonth(), 1);
    let lastDay = new Date(currentDate.getFullYear(), currentDate.getMonth()+1, 0);
    let startDay = firstDay.getDay();

    let tbody = document.getElementById('calendarBody');
    tbody.innerHTML = '';

    let d = new Date(firstDay);
    d.setDate(d.getDate() - startDay);

    for (let week = 0; week < 6; week++) {
        let tr = document.createElement('tr');
        for (let day = 0; day < 7; day++) {
            let td = document.createElement('td');
            let dateStr = formatDate(d);
            let isToday = formatDate(d) === formatDate(today);
            let isOtherMonth = d.getMonth() !== currentDate.getMonth();
            let isPast = d <= today && !isToday;
            let isFuture = d > today;

            if (isToday) td.classList.add('today');
            if (isOtherMonth) td.classList.add('other-month');
            if (isPast) td.classList.add('past');
            if (isFuture) td.classList.add('future');

            let dayNum = document.createElement('span');
            dayNum.className = 'day-num';
            dayNum.textContent = d.getDate();
            td.appendChild(dayNum);

            if (bookingsData[dateStr]) {
                let badge = document.createElement('div');
                badge.className = 'booking-badge';
                let cats = [...new Set(bookingsData[dateStr].map(b => b.category))];
                badge.textContent = cats.join('/') + ' (' + bookingsData[dateStr].reduce((s,b) => s+b.qty, 0) + ')';
                td.appendChild(badge);
            }

            if (isFuture && !isOtherMonth) {
                let hint = document.createElement('div');
                hint.className = 'buy-token-hint';
                hint.textContent = 'Buy Token';
                td.appendChild(hint);

                let capDate = new Date(d);
                td.addEventListener('click', () => openBuyModal(capDate));
            } else {
                td.addEventListener('click', () => showSidebarBookings(new Date(d), dateStr));
            }

            tr.appendChild(td);
            d.setDate(d.getDate()+1);
        }
        tbody.appendChild(tr);
        if (d > lastDay && day === 6) break;
    }
}

function showSidebarBookings(date, dateStr) {
    selectedDate = dateStr;
    let container = document.getElementById('sidebarBookings');
    if (container) {
        if (bookingsData[dateStr] && bookingsData[dateStr].length > 0) {
            container.innerHTML = bookingsData[dateStr].map(b => `
                <div class="booking-card">
                    <div class="token-name">${b.tokenName} (${b.qty})</div>
                    <div class="token-info">${b.category} · ৳${b.amount}</div>
                    <div class="canteen-tag">🏪 ${b.canteen}</div>
                </div>
            `).join('');
        } else {
            container.innerHTML = '<div class="no-booking">No bookings for this date</div>';
        }
    }
}

function openBuyModal(date) {
    let dateStr = formatDate(date);
    selectedDate = dateStr;
    document.getElementById('modalTitle').textContent = 'Buy Token - ' + formatDisplayDate(date);
    document.getElementById('modalBookingDate').value = dateStr;
    document.getElementById('buyModal').style.display = 'flex';
    document.getElementById('tokenDisplay').textContent = 'Loading...';

    fetch('${pageContext.request.contextPath}/employee/tokens?date=' + dateStr)
        .then(res => res.json())
        .then(tokens => {
            if (tokens.length === 0) {
                document.getElementById('tokenDisplay').textContent = 'No tokens available';
                document.getElementById('modalTokenId').value = '';
                document.getElementById('priceDisplay').textContent = '';
            } else {
                // availableTokens array replace করো
                availableTokens.length = 0;
                tokens.forEach(t => availableTokens.push({
                    id: t.tokenId,
                    name: t.tokenName,
                    canteen: t.canteenName,
                    price: t.price
                }));
                currentTokenIdx = 0;
                currentQty = 1;
                updateTokenDisplay();
            }
        })
        .catch(() => {
            document.getElementById('tokenDisplay').textContent = 'Error loading tokens';
        });
}

function closeBuyModal() {
    document.getElementById('buyModal').style.display = 'none';
}

function updateTokenDisplay() {
    if (availableTokens.length === 0) {
        document.getElementById('tokenDisplay').textContent = 'No tokens available';
        document.getElementById('modalTokenId').value = '';
        document.getElementById('priceDisplay').textContent = '';
        return;
    }
    let t = availableTokens[currentTokenIdx];
    document.getElementById('tokenDisplay').textContent = t.canteen + ' - ' + t.name;
    document.getElementById('modalTokenId').value = t.id;
    document.getElementById('priceDisplay').textContent = '৳' + (t.price * currentQty).toFixed(2);
    document.getElementById('qtyDisplay').textContent = currentQty;
    document.getElementById('modalQtyInput').value = currentQty;
}

function prevToken() { if (availableTokens.length > 0) { currentTokenIdx = (currentTokenIdx - 1 + availableTokens.length) % availableTokens.length; updateTokenDisplay(); } }
function nextToken() { if (availableTokens.length > 0) { currentTokenIdx = (currentTokenIdx + 1) % availableTokens.length; updateTokenDisplay(); } }
function changeQty(d) { currentQty = Math.max(1, Math.min(5, currentQty + d)); updateTokenDisplay(); }

// Bulk modal
function openBulkModal() {
    let tomorrow = new Date(today);
    tomorrow.setDate(tomorrow.getDate()+1);
    document.getElementById('bulkStart').value = formatDate(tomorrow);
    document.getElementById('bulkStart').min = formatDate(tomorrow);
    let maxEnd = new Date(tomorrow);
    maxEnd.setMonth(maxEnd.getMonth()+1);
    document.getElementById('bulkEnd').max = formatDate(maxEnd);
    bulkTokenIdx = 0;
    bulkQty = 1;
    updateBulkTokenDisplay();
    document.getElementById('bulkModal').classList.add('active');
}

function closeBulkModal() { document.getElementById('bulkModal').classList.remove('active'); }

function updateBulkTokenDisplay() {
    if (availableTokens.length === 0) { document.getElementById('bulkTokenDisplay').textContent = 'No tokens available'; return; }
    let t = availableTokens[bulkTokenIdx];
    document.getElementById('bulkTokenDisplay').textContent = t.canteen + ' - ' + t.name;
    document.getElementById('bulkTokenId').value = t.id;
    document.getElementById('bulkQtyDisplay').textContent = bulkQty;
    document.getElementById('bulkQtyInput').value = bulkQty;
}

function prevBulkToken() { if (availableTokens.length > 0) { bulkTokenIdx = (bulkTokenIdx - 1 + availableTokens.length) % availableTokens.length; updateBulkTokenDisplay(); } }
function nextBulkToken() { if (availableTokens.length > 0) { bulkTokenIdx = (bulkTokenIdx + 1) % availableTokens.length; updateBulkTokenDisplay(); } }
function changeBulkQty(d) { bulkQty = Math.max(1, Math.min(5, bulkQty + d)); updateBulkTokenDisplay(); }

function prevMonth() { currentDate.setMonth(currentDate.getMonth()-1); renderCalendar(); }
function nextMonth() { currentDate.setMonth(currentDate.getMonth()+1); renderCalendar(); }
function goToToday() { currentDate = new Date(today); renderCalendar(); }

// Init
renderCalendar();
// Auto hide alerts
setTimeout(function() {
    let alerts = document.querySelectorAll('.alert');
    alerts.forEach(a => {
        a.style.transition = 'opacity 0.5s';
        a.style.opacity = '0';
        setTimeout(() => a.remove(), 500);
    });
}, 2000);
</script>

</body>
</html>