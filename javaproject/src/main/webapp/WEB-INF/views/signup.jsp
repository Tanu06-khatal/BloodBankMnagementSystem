<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Signup - Blood Bank System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background-color: #f8f9fa; display: flex; align-items: center; justify-content: center; min-height: 100vh; padding: 2rem 0; }
        .signup-card { width: 100%; max-width: 500px; padding: 2rem; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
        .conditional-field { display: none; }
    </style>
</head>
<body>
    <div class="card signup-card">
        <h3 class="text-center text-danger mb-4"><i class="bi bi-droplet-fill"></i> Blood Bank Signup</h3>
        <c:if test="${param.error == 'exists'}">
            <div class="alert alert-danger text-center">Username already exists!</div>
        </c:if>
        <c:if test="${param.error == 'invalid_role'}">
            <div class="alert alert-danger text-center">Invalid role selected!</div>
        </c:if>
        <form action="${pageContext.request.contextPath}/signup" method="post">
            <div class="mb-3">
                <label>I am registering as:</label>
                <select name="role" id="roleSelect" class="form-control" required onchange="toggleFields()">
                    <option value="">-- Select Role --</option>
                    <option value="DONOR">Donor</option>
                    <option value="PATIENT">Patient</option>
                </select>
            </div>
            <div class="mb-3">
                <label>Username</label>
                <input type="text" name="username" class="form-control" required />
            </div>
            <div class="mb-3">
                <label>Password</label>
                <input type="password" name="password" class="form-control" required />
            </div>
            <div class="mb-3">
                <label>Full Name</label>
                <input type="text" name="name" class="form-control" required />
            </div>
            
            <div class="row">
                <div class="col-md-6 mb-3">
                    <label>Blood Group</label>
                    <select name="bloodGroup" class="form-control" required>
                        <option value="A+">A+</option>
                        <option value="A-">A-</option>
                        <option value="B+">B+</option>
                        <option value="B-">B-</option>
                        <option value="O+">O+</option>
                        <option value="O-">O-</option>
                        <option value="AB+">AB+</option>
                        <option value="AB-">AB-</option>
                    </select>
                </div>
                <div class="col-md-6 mb-3">
                    <label>Contact Number</label>
                    <input type="text" name="contact" class="form-control" required />
                </div>
            </div>

            <!-- Donor Specific Fields -->
            <div id="donorFields" class="conditional-field">
                <div class="mb-3">
                    <label>Age</label>
                    <input type="number" name="age" class="form-control" id="donorAge" />
                </div>
                <div class="mb-3">
                    <label>Current Disease (if any)</label>
                    <input type="text" name="disease" class="form-control" placeholder="Type 'None' if NA" />
                </div>
            </div>

            <!-- Patient Specific Fields -->
            <div id="patientFields" class="conditional-field">
                <div class="mb-3">
                    <label>Gender</label>
                    <select name="gender" class="form-control" id="patientGender">
                        <option value="Male">Male</option>
                        <option value="Female">Female</option>
                        <option value="Other">Other</option>
                    </select>
                </div>
                <div class="mb-3">
                    <label>Address</label>
                    <textarea name="address" class="form-control" rows="2"></textarea>
                </div>
            </div>

            <button type="submit" class="btn btn-danger w-100">Signup</button>
            <div class="text-center mt-3">
                <a href="${pageContext.request.contextPath}/login" class="text-decoration-none">Already have an account? Login</a>
            </div>
        </form>
    </div>

    <script>
        function toggleFields() {
            var role = document.getElementById('roleSelect').value;
            var dFields = document.getElementById('donorFields');
            var pFields = document.getElementById('patientFields');
            
            if(role === 'DONOR') {
                dFields.style.display = 'block';
                pFields.style.display = 'none';
                document.getElementById('donorAge').required = true;
            } else if(role === 'PATIENT') {
                dFields.style.display = 'none';
                pFields.style.display = 'block';
                document.getElementById('donorAge').required = false;
            } else {
                dFields.style.display = 'none';
                pFields.style.display = 'none';
                document.getElementById('donorAge').required = false;
            }
        }
    </script>
</body>
</html>
