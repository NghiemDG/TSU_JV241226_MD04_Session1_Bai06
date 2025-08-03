<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            background-color: #f5f5f5;
        }

        .signup-form {
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            width: 400px;
        }

        h1 {
            text-align: center;
            font-size: 32px;
            font-weight: bold;
            margin-bottom: 30px;
            color: #333;
        }

        input {
            width: 100%;
            padding: 15px;
            margin-bottom: 8px;
            border: 2px solid #ddd;
            border-radius: 8px;
            font-size: 16px;
            box-sizing: border-box;
            color: #999;
        }

        .error-message {
            color: red;
            font-size: 14px;
            margin-bottom: 15px;
            margin-top: 0;
        }
        .success-message {
            color: green;
            font-size: 14px;
            margin-bottom: 15px;
            margin-top: 0;
        }
        button {
            width: 100%;
            padding: 15px;
            background-color: #4285f4;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 10px;
        }

        button:hover {
            background-color: #3367d6;
        }
    </style>
</head>
<body>
<div class="signup-form">
    <h1>Sign up</h1>
    <form method="post" action="signup">
        <c:if test="${not empty success}">
            <div class="success-message">${success}</div>
        </c:if>
        <input type="text" name="username" placeholder="Username" value="${param.username}">

        <c:if test="${not empty nameError}">
            <div class="error-message">${nameError}</div>
        </c:if>

        <input type="email" name="email" placeholder="Email" value="${param.email}">
        <c:if test="${not empty emailError}">
            <div class="error-message">${emailError}</div>
        </c:if>


        <input type="password" name="password" placeholder="Password" value="${param.password}">
        <c:if test="${not empty passwordError}">
            <div class="error-message">${passwordError}</div>
        </c:if>

        <input type="password" name="confirm" placeholder="Confirm password" value="${param.confirm}">
        <c:if test="${not empty confirmError}">
        <div class="error-message">${confirmError}</div>

        </c:if>
        <button type="submit">Sign up</button>
    </form>

</div>
</body>
</html>