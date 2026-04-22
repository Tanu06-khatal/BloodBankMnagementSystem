<%@ include file="layout/header.jsp" %>
<%@ include file="layout/sidebar.jsp" %>

<main class="col-md-10 ms-sm-auto px-md-4 py-4">
    <h2>Donor Management</h2>
    <hr>
    
    <div class="row">
        <!-- Add Donor Form -->
        <div class="col-md-4">
            <div class="card shadow-sm">
                <div class="card-header bg-danger text-white">Add New Donor</div>
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/donor/add" method="post">
                        <div class="mb-2">
                            <label>Name</label>
                            <input type="text" name="name" class="form-control" required/>
                        </div>
                        <div class="mb-2">
                            <label>Age</label>
                            <input type="number" name="age" class="form-control" required min="18" max="65"/>
                        </div>
                        <div class="mb-2">
                            <label>Blood Group</label>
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
                            <label>Contact</label>
                            <input type="text" name="contact" class="form-control" required/>
                        </div>
                        <button type="submit" class="btn btn-danger w-100">Save Donor</button>
                    </form>
                </div>
            </div>
        </div>
        
        <!-- List Donors -->
        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-header bg-danger text-white d-flex justify-content-between align-items-center">
                    <span>Registered Donors</span>
                    <form action="${pageContext.request.contextPath}/donor" method="get" class="d-flex">
                        <input type="text" name="searchGroup" class="form-control form-control-sm me-2" placeholder="Search Blood Group">
                        <button type="submit" class="btn btn-light btn-sm">Search</button>
                    </form>
                </div>
                <div class="card-body">
                    <table class="table table-hover">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Name</th>
                                <th>Age</th>
                                <th>Blood Group</th>
                                <th>Contact</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="d" items="${donors}">
                                <tr>
                                    <td>${d.id}</td>
                                    <td>${d.name}</td>
                                    <td>${d.age}</td>
                                    <td><span class="badge bg-danger">${d.bloodGroup}</span></td>
                                    <td>${d.contact}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/donor/delete/${d.id}" class="btn btn-sm btn-outline-danger">Delete</a>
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
