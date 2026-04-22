<%@ include file="layout/header.jsp" %>
<%@ include file="layout/sidebar.jsp" %>

<main class="col-md-10 ms-sm-auto px-md-4 py-4">
    <h2>Blood Requests</h2>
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
        <!-- Add Request -->
        <div class="col-md-4">
            <div class="card shadow-sm">
                <div class="card-header bg-danger text-white">Create Urgent Request</div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/request/add" method="post">
                        <div class="mb-3">
                            <label>Patient</label>
                            <select name="patientId" class="form-control" required>
                                <c:forEach var="p" items="${patients}">
                                    <option value="${p.id}">${not empty p.name ? p.name : 'Unknown'} (Needs: ${p.bloodGroup})</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label>Blood Group Required</label>
                            <select name="bloodGroup" class="form-control" required>
                                <option value="A+">A+</option>
                                <option value="A-">A-</option>
                                <option value="B+">B+</option>
                                <option value="B-">B-</option>
                                <option value="AB+">AB+</option>
                                <option value="AB-">AB-</option>
                                <option value="O+">O+</option>
                                <option value="O-">O-</option>
                            </select>
                        </div>
                        <div class="mb-3">
                            <label>Urgency Level</label>
                            <select name="urgency" class="form-control" required>
                                <option value="LOW">Low</option>
                                <option value="MEDIUM">Medium</option>
                                <option value="HIGH">High</option>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-danger w-100">Submit Request</button>
                    </form>
                </div>
            </div>
        </div>
        
        <!-- List Requests -->
        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-header bg-danger text-white">Pending and Fulfilled Requests</div>
                <div class="card-body">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Patient</th>
                                <th>Group Required</th>
                                <th>Urgency</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="r" items="${requests}">
                                <tr>
                                    <td>${r.id}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty r.patient}">
                                                ${r.patient.name}
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">Unknown Patient</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td><span class="badge bg-danger">${r.bloodGroup}</span></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${r.urgency == 'HIGH'}"><span class="badge bg-danger"><i class="bi bi-bell-fill"></i> ${r.urgency}</span></c:when>
                                            <c:when test="${r.urgency == 'MEDIUM'}"><span class="badge bg-warning text-dark">${r.urgency}</span></c:when>
                                            <c:when test="${r.urgency == 'LOW'}"><span class="badge bg-info text-dark">${r.urgency}</span></c:when>
                                            <c:otherwise><span class="badge bg-secondary">${r.urgency}</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${r.status == 'FULFILLED'}"><span class="badge bg-success">${r.status}</span></c:when>
                                            <c:when test="${r.status == 'PENDING'}"><span class="badge bg-warning text-dark">${r.status}</span></c:when>
                                            <c:when test="${r.status == 'REJECTED'}"><span class="badge bg-secondary">${r.status}</span></c:when>
                                            <c:otherwise><span class="badge bg-dark">${r.status}</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:if test="${r.status == 'PENDING'}">
                                            <a href="${pageContext.request.contextPath}/request/process/${r.id}?action=APPROVE" class="btn btn-sm btn-success">Fulfill</a>
                                            <a href="${pageContext.request.contextPath}/request/process/${r.id}?action=REJECT" class="btn btn-sm btn-secondary">Reject</a>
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
