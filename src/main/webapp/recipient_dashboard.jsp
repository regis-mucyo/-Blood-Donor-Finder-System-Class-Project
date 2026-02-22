<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.bloodfinder.model.DonorSearchResult" %>
<%
    if(session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
    <title>Find Donors</title>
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

<div class="max-w-5xl mx-auto mt-10 p-8 bg-white shadow-lg rounded-xl">
    <h2 class="text-2xl font-bold text-gray-800 mb-6">Search for Available Donors</h2>

    <form action="SearchServlet" method="get" class="flex items-end space-x-4 mb-8 bg-gray-50 p-4 rounded-lg border">
        <div class="flex-1">
            <label class="block text-sm font-medium text-gray-700">Blood Group</label>
            <select name="bloodGroupId" required class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md bg-white">
                <option value="1">A+</option><option value="2">A-</option>
                <option value="3">B+</option><option value="4">B-</option>
                <option value="5">AB+</option><option value="6">AB-</option>
                <option value="7">O+</option><option value="8">O-</option>
            </select>
        </div>
        <div class="flex-1">
            <label class="block text-sm font-medium text-gray-700">District</label>
            <select name="districtId" required class="mt-1 block w-full px-3 py-2 border border-gray-300 rounded-md bg-white">
                <option value="1">Gasabo</option>
                <option value="2">Nyarugenge</option>
                <option value="3">Kicukiro</option>
            </select>
        </div>
        <button type="submit" class="bg-red-600 hover:bg-red-700 text-white font-bold py-2 px-6 rounded-md shadow transition h-10">
            Search
        </button>
    </form>

    <div class="overflow-x-auto">
        <table class="min-w-full bg-white border border-gray-200 rounded-lg shadow-sm">
            <thead class="bg-gray-50 border-b">
            <tr>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Donor Name</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Blood Group</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">District</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Phone</th>
                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Email</th>
            </tr>
            </thead>
            <tbody class="divide-y divide-gray-200">
            <%
                List<DonorSearchResult> donorList = (List<DonorSearchResult>) request.getAttribute("donorList");
                if (donorList != null && !donorList.isEmpty()) {
                    for (DonorSearchResult donor : donorList) {
            %>
            <tr class="hover:bg-gray-50">
                <td class="px-6 py-4 whitespace-nowrap font-medium text-gray-900"><%= donor.getFullName() %></td>
                <td class="px-6 py-4 whitespace-nowrap"><span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full bg-red-100 text-red-800"><%= donor.getBloodGroup() %></span></td>
                <td class="px-6 py-4 whitespace-nowrap text-gray-600"><%= donor.getDistrict() %></td>
                <td class="px-6 py-4 whitespace-nowrap text-blue-600 hover:underline"><a href="tel:<%= donor.getPhoneNumber() %>"><%= donor.getPhoneNumber() %></a></td>
                <td class="px-6 py-4 whitespace-nowrap text-blue-600 hover:underline"><a href="mailto:<%= donor.getEmail() %>"><%= donor.getEmail() %></a></td>
            </tr>
            <%
                }
            } else if (donorList != null && donorList.isEmpty()) {
            %>
            <tr><td colspan="5" class="px-6 py-4 text-center text-gray-500">No available donors found for this selection.</td></tr>
            <%
            } else {
            %>
            <tr><td colspan="5" class="px-6 py-4 text-center text-gray-500">Select your criteria above and click Search.</td></tr>
            <%
                }
            %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>