<%@ include file="layout/header.jsp" %>
<%@ include file="layout/sidebar.jsp" %>

<main class="col-md-10 ms-sm-auto px-md-4 py-4">
    <h2>Blood Stock</h2>
    <hr>
    
    <div class="row">
        <div class="col-md-8 offset-md-2">
            <div class="card shadow-sm">
                <div class="card-header bg-danger text-white">Current Inventory</div>
                <div class="card-body">
                    <table class="table table-bordered text-center h4">
                        <thead>
                            <tr>
                                <th>Blood Group</th>
                                <th>Units Available</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="s" items="${stocks}">
                                <tr>
                                    <td><span class="badge bg-danger">${s.bloodGroup}</span></td>
                                    <td>${s.units}</td>
                                    <td>
                                        <c:if test="${s.units < 5}">
                                            <span class="badge bg-warning text-dark"><i class="bi bi-exclamation-triangle"></i> Low Stock</span>
                                        </c:if>
                                        <c:if test="${s.units >= 5}">
                                            <span class="badge bg-success">Adequate</span>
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
