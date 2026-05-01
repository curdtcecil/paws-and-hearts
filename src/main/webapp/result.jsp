<%-- 
    Document   : result.jsp
    Created on : Mar 29, 2026, 8:05:56 AM
    Author     : curtc
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<%
    String selectedPet = (String) request.getAttribute("petName");
    String errorMessage = (String) request.getAttribute("errorMessage");

    String breed = "";
    String image = "";

    if ("Buddy".equals(selectedPet)) {
        breed = "Golden Retriever";
        image = "https://images.unsplash.com/photo-1552053831-71594a27632d?w=400";
    } else if ("Luna".equals(selectedPet)) {
        breed = "Tabby Cat";
        image = "https://images.unsplash.com/photo-1518791841217-8f162f1e1131?w=400";
    } else if ("Daisy".equals(selectedPet)) {
        breed = "Beagle";
        image = "https://images.unsplash.com/photo-1507146426996-ef05306b995a?w=400";
    } else if ("Max".equals(selectedPet)) {
        breed = "Labrador Mix";
        image = "https://images.unsplash.com/photo-1587300003388-59208cc962cb?w=400";
    }
%>
<html>
<head>
    <title>Application Submitted</title>
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin: 0;
            padding: 20px;
            color: #333;
        }

        .card {
            background: white;
            padding: 24px;
            margin: 40px auto;
            width: 100%;
            max-width: 520px;
            border-radius: 12px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            text-align: center;
        }

        h2, h3 {
            color: #4CAF50;
        }

        a {
            display: inline-block;
            margin-top: 18px;
            text-decoration: none;
            color: white;
            background-color: #4CAF50;
            padding: 10px 16px;
            border-radius: 8px;
            font-weight: bold;
        }

        a:hover {
            background-color: #3f9443;
        }

        .pet-card {
            margin-top: 20px;
            padding: 15px;
            border-radius: 10px;
            background-color: #f9f9f9;
            border: 1px solid #ddd;
        }

        .pet-card img {
            width: 100%;
            max-height: 280px;
            object-fit: cover;
            border-radius: 8px;
            margin-bottom: 12px;
        }

        @media (max-width: 600px) {
            body {
                padding: 12px;
            }

            .card {
                padding: 18px;
                margin: 20px auto;
            }
        }
    </style>
</head>
<body>

<div class="card">
    <% if (errorMessage != null) { %>
        <h2>Error!!</h2>
        <p><%= errorMessage %></p>
    <% } else { %>
    
    <h2>Application Submitted</h2>

    <p><strong>Name:</strong> ${name}</p>
    <p><strong>Email:</strong> ${email}</p>
    <p><strong>Application received for:</strong> ${petName}</p>
    
    <h3>Your Selected Pet</h3>

<div class="pet-card">
    <img src="<%= image %>" alt="<%= selectedPet %>">
    <p><strong>Name:</strong> <%= selectedPet %></p>
    <p><strong>Breed:</strong> <%= breed %></p>
</div>
<% } %>
    <a href="AdoptionServlet">Back to Home</a>
</div>

</body>
</html>
