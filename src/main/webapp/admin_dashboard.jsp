<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.bloodfinder.model.User" %>
<%
    if(session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
    <title>Admin Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">
<nav class="bg-gray-800 shadow-md p-4 flex justify-between items-center text-white">
    <h1 class="text-xl font-bold">Blood Donor Finder Admin</h1>
    <div class="flex items-center space-x-4">
        <span>Welcome, Admin ${sessionScope.user.fullName}</span>
        <a href="LogoutServlet" class="bg-gray-600 hover:bg-gray-700 px-4 py-2 rounded transition">Logout</a>
    </div>
</nav>

<div class="max-w-6xl mx-auto mt-10 p-8 bg-white shadow-lg rounded-xl">
    <h2 class="text-2xl font-bold text-gray-800 mb-6">User Management</h2>

    <div class="overflow-hidden border border-gray-200 rounded-lg shadow-sm">
        <table class="min-w-full divide-y divide-gray-200">
            <thead class="bg-gray-50">
            <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">ID</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Name</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Email</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Role</th>
                <th class="px-6 py-3 text-center text-xs font-medium text-gray-500 uppercase tracking-wider">Action</th>
            </tr>
            </thead>
            <tbody class="bg-white divide-y divide-gray-200">
            <%
                List<User> userList = (List<User>) request.getAttribute("userList");
                if (userList != null && !userList.isEmpty()) {
                    for (User u : userList) {
            %>
            <tr class="hover:bg-gray-50 transition">
                <td class="px-6 py-4 whitespace-nowrap text-gray-500"><%= u.getUserId() %></td>
                <td class="px-6 py-4 whitespace-nowrap font-medium text-gray-900"><%= u.getFullName() %></td>
                <td class="px-6 py-4 whitespace-nowrap text-gray-600"><%= u.getEmail() %></td>
                <td class="px-6 py-4 whitespace-nowrap">
                                    <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full <%= (u.getRoleId() == 1) ? "bg-purple-100 text-purple-800" : (u.getRoleId() == 2) ? "bg-green-100 text-green-800" : "bg-blue-100 text-blue-800" %>">
                                        <%= (u.getRoleId() == 1) ? "Admin" : (u.getRoleId() == 2) ? "Donor" : "Recipient" %>
                                    </span>
                </td>
                <td class="px-6 py-4 whitespace-nowrap text-center">
                    <% if(u.getRoleId() != 1) { %>
                    <a href="DeleteUserServlet?id=<%= u.getUserId() %>" onclick="return confirm('Are you sure you want to delete this user?');" class="text-red-600 hover:text-red-900 font-medium">Delete</a>
                    <% } else { %>
                    <span class="text-gray-400 italic">Protected</span>
                    <% } %>
                </td>
            </tr>
            <%
                }
            } else {
            %>
            <tr><td colspan="5" class="px-6 py-4 text-center text-gray-500">No users found.</td></tr>
            <%
                }
            %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>