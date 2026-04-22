<%@ include file="layout/header.jsp" %>
<%@ include file="layout/sidebar.jsp" %>

<main class="col-md-10 ms-sm-auto px-md-4 py-4">
    <h2>Patient Dashboard</h2>
    <hr>
    
    <div class="row mt-4">
        <div class="col-md-6 mb-4">
            <div class="card shadow-sm border-primary">
                <div class="card-body">
                    <h5 class="card-title text-primary"><i class="bi bi-person-fill"></i> Welcome, ${sessionScope.user.username}!</h5>
                    <p class="card-text">Manage your blood requests from the dashboard easily.</p>
                    <a href="${pageContext.request.contextPath}/request" class="btn btn-primary">New Blood Request</a>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="card shadow-sm border-info">
                <div class="card-body">
                    <h5 class="card-title text-info"><i class="bi bi-list-check"></i> Request Status</h5>
                    <p class="card-text">Check the status of your past and active blood unit requests.</p>
                    <a href="${pageContext.request.contextPath}/request" class="btn btn-outline-info">View Requests</a>
                </div>
            </div>
        </div>
    </div>
</main>

<%@ include file="layout/footer.jsp" %>
