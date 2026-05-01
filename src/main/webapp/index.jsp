<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="edu.dmacc.curdt.petadoption.Pet" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Paws and Hearts Pet Adoption Agency</title>
        <style>
            * {
                box-sizing: border-box;
            }

            body {
                font-family: Arial, sans-serif;
                margin: 0;
                padding: 0;
                background-color: #f4f4f4;
                color: #333;
                line-height: 1.6;
            }

            header {
                background-image:
                    linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)),
                    url("https://images.unsplash.com/photo-1558788353-f76d92427f16?w=1200");
                background-size: cover;
                background-position: center;
                color: white;
                padding: 70px 20px;
                text-align: center;
            }

            header h1 {
                margin-bottom: 10px;
                font-size: 2.3rem;
            }

            header p {
                margin: 0;
                font-size: 1.1rem;
            }

            nav {
                background-color: #333;
                padding: 12px 20px;
                display: flex;
                justify-content: center;
                flex-wrap: wrap;
                gap: 12px;
            }

            nav a {
                color: white;
                text-decoration: none;
                font-weight: bold;
                padding: 8px 14px;
                border-radius: 6px;
                transition: background-color 0.2s ease;
            }

            nav a:hover {
                background-color: #4CAF50;
                text-decoration: none;
            }

            main {
                max-width: 1100px;
                margin: 30px auto;
                padding: 24px;
                background-color: white;
                border-radius: 12px;
                box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            }

            h2 {
                color: #4CAF50;
                margin-top: 0;
            }

            .welcome-box {
                margin-bottom: 30px;
            }

            .pet-section {
                background-color: #eef7ee;
                border-left: 5px solid #4CAF50;
                padding: 20px;
                margin-top: 20px;
                border-radius: 8px;
            }

            .pet-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
                gap: 20px;
                margin-top: 20px;
                margin-bottom: 30px;
            }

            .pet-card {
                background-color: #ffffff;
                border: 1px solid #ddd;
                border-radius: 10px;
                padding: 15px;
                text-align: center;
                box-shadow: 0 2px 6px rgba(0,0,0,0.08);
            }

            .pet-card img {
                width: 100%;
                height: 180px;
                object-fit: cover;
                border-radius: 8px;
            }

            .pet-card h3 {
                margin: 12px 0 6px 0;
            }

            .pet-card p {
                margin: 5px 0;
            }

            .form-box {
                background-color: #ffffff;
                border: 1px solid #d8e8d8;
                border-radius: 10px;
                padding: 20px;
                max-width: 600px;
                margin: 0 auto;
                box-shadow: 0 2px 6px rgba(0,0,0,0.06);
            }

            .form-box label {
                display: block;
                margin-bottom: 6px;
                font-weight: bold;
            }

            .form-box input,
            .form-box select {
                width: 100%;
                padding: 12px;
                margin-bottom: 18px;
                border: 1px solid #ccc;
                border-radius: 8px;
                font-size: 1rem;
            }

            .form-box input[type="submit"] {
                background-color: #4CAF50;
                color: white;
                border: none;
                cursor: pointer;
                font-weight: bold;
                transition: background-color 0.2s ease;
            }

            .form-box input[type="submit"]:hover {
                background-color: #3f9443;
            }

            footer {
                background-image:
                    linear-gradient(rgba(0,0,0,0.75), rgba(0,0,0,0.75)),
                    url("https://images.unsplash.com/photo-1560743641-3914f2c45636?w=1200");
                background-size: cover;
                background-position: center;
                text-align: center;
                padding: 60px 20px;
                color: white;
                margin-top: 30px;
            }

            @media (max-width: 768px) {
                header {
                    padding: 50px 16px;
                }

                header h1 {
                    font-size: 1.9rem;
                }

                main {
                    margin: 20px 12px;
                    padding: 18px;
                }

                .pet-grid {
                    grid-template-columns: 1fr;
                }

                nav {
                    flex-direction: column;
                    align-items: center;
                }

                nav a {
                    width: 100%;
                    max-width: 260px;
                    text-align: center;
                }
            }

            @media (max-width: 480px) {
                header h1 {
                    font-size: 1.6rem;
                }

                header p {
                    font-size: 1rem;
                }

                .form-box {
                    padding: 16px;
                }
            }
        </style>
    </head>
    <body>
        <header>
            <h1>Paws and Hearts Pet Adoption Agency</h1>
            <p>Helping pets find loving homes</p>
        </header>

        <nav>
            <a href="AdoptionServlet">Home</a>
        </nav>

        <main>
            <section class="welcome-box">
                <h2>Welcome</h2>
                <p>
                    Welcome to the Paws and Hearts Pet Adoption Agency where we strive to help connect loving
                    animals to people who need them. You can browse our available pets and
                    learn about their personalities, breeds, and any needs. All pets deserve
                    a safe home, and we hope this helps match you to a companion that will
                    become part of your family.
                </p>
                
            </section>

            <section>
                <h2>About Paws and Hearts Pet Adoption Agency</h2>
                <p>
                    Paws and Hearts Pet Adoption Agency works with local shelters and foster volunteers to help
                    animals find permanent homes. Many of the pets listed here have been rescued,
                    surrendered, or found as strays and are now waiting for a family of their own.
                    Our goal is to make the adoption process simple by providing clear information
                    about each pet and allowing potential adopters to learn about them before
                    visiting the shelter.
                </p>
                <p><em>Start exploring the pets below who are ready to meet their new family.</em></p>
            </section>

            <section class="pet-section">
                <h2>Pets Ready for a Loving Home</h2>
                <p>Here are some pets currently available for adoption:</p>
            
            
            <div class="pet-grid">

                <%
                    List<Pet> pets = (List<Pet>) request.getAttribute("pets");
                    if (pets != null) {
                        for (Pet pet : pets) {
                %>
                
                <div class="pet-card">
                    <img src="<%= pet.getImageUrl() %>" alt="Pet's Pic">
                    <h3><%= pet.getName() %></h3>
                    <p>Breed: <%= pet.getBreed() %></p>
                    <p>Age: <%= pet.getAge() %> years</p>
                </div>
                
                <%
                        }
                    }
                %>

            </div>
            <div class="form-box">
                <h2>Adoption Application</h2>
                <form action="AdoptionServlet" method="post">
                    <label for="name">Name:</label>
                    <input type="text" id="name" name="name">

                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email">

                    <label for="petName">Pet Name:</label>
                    <select id="petName" name="petName">
                        <option value="">-- Select a Pet --</option>
                        <option value="Buddy">Buddy</option>
                        <option value="Luna">Luna</option>
                        <option value="Daisy">Daisy</option>
                        <option value="Max">Max</option>
                    </select>

                    <input type="submit" value="Submit Application">
                </form>
            </div>
        </section>
        </main>
        <footer>
            <p><strong>Paws and Hearts Pet Adoption Agency</strong></p>
            <p>Connecting loving homes with animals in need.</p>
            <p>&copy; 2026 Paws and Hearts Pet Adoption Agency</p>
        </footer>
    </body>
</html>