<%@ include file="layout/header.jsp" %>
<%@ include file="layout/sidebar.jsp" %>

<main class="col-md-10 ms-sm-auto px-md-4 py-4">
    <h2>donor Appointments</h2>
    <hr>
    
    <c:if test="${not empty message}">
        <div class="alert alert-success alert-dismissible fade show">
            ${message}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show">
            ${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>
    
    <div class="row">
        <!-- Add Appointment -->
        <div class="col-md-4">
            <div class="card shadow-sm">
                <div class="card-header bg-danger text-white">Schedule Donation</div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/appointment/add" method="post">
                        <div class="mb-3">
                            <label>Donor</label>
                            <select name="donorId" class="form-control" required>
                                <c:forEach var="d" items="${donors}">
                                    <option value="${d.id}">${not empty d.name ? d.name : 'Unknown'} (${d.bloodGroup})</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label>Date</label>
                            <input type="date" name="date" class="form-control" required/>
                        </div>
                        <button type="submit" class="btn btn-danger w-100">Schedule</button>
                    </form>
                </div>
            </div>
        </div>
        
        <!-- List Appointments -->
        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-header bg-danger text-white">Appointment List</div>
                <div class="card-body">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Donor</th>
                                <th>Blood Group</th>
                                <th>Date</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="a" items="${appointments}">
                                <tr>
                                    <td>${a.id}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty a.donor}">
                                                ${a.donor.name}
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">Unknown Donor</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:if test="${not empty a.donor}">
                                            <span class="badge bg-danger">${a.donor.bloodGroup}</span>
                                        </c:if>
                                    </td>
                                    <td>${a.date}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${a.status == 'PENDING'}"><span class="badge bg-warning text-dark">${a.status}</span></c:when>
                                            <c:when test="${a.status == 'APPROVED'}"><span class="badge bg-primary">${a.status}</span></c:when>
                                            <c:when test="${a.status == 'COMPLETED'}"><span class="badge bg-success">${a.status}</span></c:when>
                                            <c:when test="${a.status == 'REJECTED'}"><span class="badge bg-secondary">${a.status}</span></c:when>
                                            <c:otherwise><span class="badge bg-dark">${a.status}</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:if test="${a.status == 'PENDING'}">
                                            <a href="${pageContext.request.contextPath}/appointment/process/${a.id}?status=APPROVED" class="btn btn-sm btn-primary">Approve</a>
                                            <a href="${pageContext.request.contextPath}/appointment/process/${a.id}?status=REJECTED" class="btn btn-sm btn-secondary">Reject</a>
                                        </c:if>
                                        <c:if test="${a.status == 'APPROVED'}">
                                            <a href="${pageContext.request.contextPath}/appointment/process/${a.id}?status=COMPLETED" class="btn btn-sm btn-success">Mark Completed</a>
                                        </c:if>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</main>

<%@ include file="layout/footer.jsp" %>
