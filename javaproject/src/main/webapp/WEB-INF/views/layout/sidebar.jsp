            <nav class="col-md-2 d-none d-md-block sidebar py-4">
                <h4 class="text-center mb-4"><i class="bi bi-droplet-fill text-white"></i> Blood Bank</h4>
                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link" href="${pageContext.request.contextPath}/dashboard">
                            <i class="bi bi-speedometer2"></i> Dashboard
                        </a>
                    </li>
                    
                    <c:if test="${sessionScope.userRole == 'ADMIN'}">
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/donor">
                                <i class="bi bi-person-heart"></i> Donors
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/patient">
                                <i class="bi bi-person-badge"></i> Patients
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/stock">
                                <i class="bi bi-bar-chart-line"></i> Blood Stock
                            </a>
                        </li>
                    </c:if>

                    <c:if test="${sessionScope.userRole == 'ADMIN' || sessionScope.userRole == 'DONOR'}">
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/appointment">
                                <i class="bi bi-calendar-check"></i> Appointments
                            </a>
                        </li>
                    </c:if>

                    <c:if test="${sessionScope.userRole == 'ADMIN' || sessionScope.userRole == 'PATIENT'}">
                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/request">
                                <i class="bi bi-bandaid"></i> Blood Requests
                            </a>
                        </li>
                    </c:if>

                    <li class="nav-item mt-4">
                        <a class="nav-link text-white-50" href="${pageContext.request.contextPath}/logout">
                            <i class="bi bi-box-arrow-right"></i> Logout
                        </a>
                    </li>
                </ul>
            </nav>
