<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Blood Donor Finder System</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 flex items-center justify-center min-h-screen">
<div class="max-w-2xl text-center p-8 bg-white shadow-xl rounded-2xl border border-gray-100">
    <h1 class="text-4xl font-extrabold text-red-600 mb-6">Blood Donor Finder System</h1>
    <p class="text-gray-600 text-lg mb-8 leading-relaxed">
        Welcome to the Blood Donor Finder System. This platform securely connects willing blood donors with patients in need. Register today to offer your life-saving donation, or log in to search our database of available donors in your district.
    </p>
    <div class="flex justify-center space-x-4">
        <a href="login.jsp" class="bg-red-600 hover:bg-red-700 text-white font-semibold py-3 px-8 rounded-lg transition duration-300">Login</a>
        <a href="register.jsp" class="bg-gray-800 hover:bg-gray-900 text-white font-semibold py-3 px-8 rounded-lg transition duration-300">Register</a>
    </div>
</div>
</body>
</html>