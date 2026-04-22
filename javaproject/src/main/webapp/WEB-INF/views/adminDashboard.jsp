<%@ include file="layout/header.jsp" %>
<%@ include file="layout/sidebar.jsp" %>

<main class="col-md-10 ms-sm-auto px-md-4 py-4">
    <h2>Admin Dashboard</h2>
    <hr>
    
    <div class="row mt-4">
        <div class="col-12">
            <div class="card shadow-sm">
                <div class="card-header bg-danger text-white">
                    <h5 class="mb-0">Inventory Summary (Generated using JDBC)</h5>
                </div>
                <div class="card-body">
                    <table class="table table-bordered table-striped">
                        <thead>
                            <tr>
                                <th>Blood Group</th>
                                <th>Stock Units</th>
                                <th>Total Donors</th>
                                <th>Total Patients</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="row" items="${summary}">
                                <tr <c:if test="${row.stock_units < 5}">class="table-warning"</c:if>>
                                    <td><strong>${row.blood_group}</strong></td>
                                    <td>${row.stock_units}</td>
                                    <td>${row.total_donors}</td>
                                    <td>${row.total_patients}</td>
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
