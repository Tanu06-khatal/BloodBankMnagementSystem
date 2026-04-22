<%@ include file="layout/header.jsp" %>
<%@ include file="layout/sidebar.jsp" %>

<main class="col-md-10 ms-sm-auto px-md-4 py-4">
    <h2>Donor Dashboard</h2>
    <hr>
    
    <div class="row mt-4">
        <div class="col-md-6 mb-4">
            <div class="card shadow-sm border-danger">
                <div class="card-body">
                    <h5 class="card-title text-danger"><i class="bi bi-heart-fill"></i> Welcome, ${sessionScope.user.username}!</h5>
                    <p class="card-text">Thank you for being a donor. Your contributions help save lives.</p>
                    <a href="${pageContext.request.contextPath}/appointment" class="btn btn-danger">Schedule Appointment</a>
                </div>
            </div>
        </div>
        <div class="col-md-6">
            <div class="card shadow-sm border-success">
                <div class="card-body">
                    <h5 class="card-title text-success"><i class="bi bi-clock-history"></i> Donation History</h5>
                    <p class="card-text">View your past blood donations and health checkups.</p>
                    <a href="#" class="btn btn-outline-success">View History</a>
                </div>
            </div>
        </div>
    </div>
</main>

<%@ include file="layout/footer.jsp" %>
