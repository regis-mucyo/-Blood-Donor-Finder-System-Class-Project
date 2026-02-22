<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if(session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
    <title>Donor Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">
<nav class="bg-red-600 shadow-md p-4 flex justify-between items-center text-white">
    <h1 class="text-xl font-bold">Blood Donor Finder</h1>
    <div class="flex items-center space-x-4">
        <span>Welcome, ${sessionScope.user.fullName}!</span>
        <a href="LogoutServlet" class="bg-red-800 hover:bg-red-900 px-4 py-2 rounded transition">Logout</a>
    </div>
</nav>

<div class="max-w-2xl mx-auto mt-10 p-8 bg-white shadow-lg rounded-xl">
    <h2 class="text-2xl font-bold text-gray-800 mb-6 border-b pb-4">Update Your Profile</h2>

    <form action="ProfileServlet" method="post" class="space-y-5">
        <div class="grid grid-cols-2 gap-4">
            <div>
                <label class="block text-sm font-medium text-gray-700">Blood Group</label>
                <select name="bloodGroupId" required class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm bg-white focus:outline-none focus:ring-red-500 focus:border-red-500">
                    <option value="1">A+</option>
                    <option value="2">A-</option>
                    <option value="3">B+</option>
                    <option value="4">B-</option>
                    <option value="5">AB+</option>
                    <option value="6">AB-</option>
                    <option value="7">O+</option>
                    <option value="8">O-</option>
                </select>
            </div>

            <div>
                <label class="block text-sm font-medium text-gray-700">District</label>
                <select name="districtId" required class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm bg-white focus:outline-none focus:ring-red-500 focus:border-red-500">
                    <option value="1">Gasabo</option>
                    <option value="2">Nyarugenge</option>
                    <option value="3">Kicukiro</option>
                </select>
            </div>
        </div>

        <div>
            <label class="block text-sm font-medium text-gray-700">Phone Number</label>
            <input type="text" name="phoneNumber" required class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:outline-none focus:ring-red-500 focus:border-red-500">
        </div>

        <div>
            <label class="block text-sm font-medium text-gray-700">Availability Status</label>
            <select name="isAvailable" class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm bg-white focus:outline-none focus:ring-red-500 focus:border-red-500">
                <option value="true">Available to Donate</option>
                <option value="false">Currently Unavailable</option>
            </select>
        </div>

        <button type="submit" class="w-full bg-red-600 hover:bg-red-700 text-white font-bold py-3 px-4 rounded-md transition duration-300 mt-6 shadow-md">
            Save Profile
        </button>
    </form>
</div>
</body>
</html>