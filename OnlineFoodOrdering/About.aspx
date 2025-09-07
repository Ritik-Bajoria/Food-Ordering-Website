<%@ Page Title="About CuisineCloud | Eat. Repeat." Language="C#" MasterPageFile="~/layout.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="OnlineFoodOrdering.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    About CuisineCloud | Eat. Repeat.
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #FF6B6B;
            --secondary: #4ECDC4;
            --dark: #292F36;
            --light: #F7FFF7;
            --accent: #FFE66D;
        }

        .about-page {
            font-family: 'Poppins', sans-serif;
            background-color: #F9F9F9;
            color: var(--dark);
            line-height: 1.6;
        }

        .hero-section {
            min-height: 250px;
            background: linear-gradient(135deg, rgba(255,107,107,0.9), rgb(109 13 36)), 
                        url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80');
            background-size: cover;
            background-position: center;
            height: 70vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
            position: relative;
            overflow: hidden;
        }

        .hero-content h1 {
            font-size: 4rem;
            font-weight: 700;
            margin-bottom: 1rem;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }

        .hero-content p {
            font-size: 1.5rem;
            max-width: 700px;
            margin: 0 auto;
        }

        .tagline {
            font-size: 2rem;
            font-weight: 300;
            font-style: italic;
            margin-top: 1rem;
            color: var(--accent);
        }

        .section {
            padding: 5rem 0;
            text-align: center;
        }

        .section-dark {
            background-color: var(--dark);
            color: white;
        }

        .feature-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
            margin-top: 3rem;
        }

        .feature-card {
            background: white;
            border-radius: 15px;
            padding: 2rem;
            box-shadow: 0 10px 20px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }

        .feature-card:hover {
            transform: translateY(-10px);
        }

        .feature-icon {
            font-size: 3rem;
            color: var(--primary);
            margin-bottom: 1rem;
        }

        .stats-section {
            background: linear-gradient(135deg, var(--primary), var(--secondary));
            color: white;
            padding: 4rem 0;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 2rem;
            text-align: center;
        }

        .stat-number {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .team-section {
            background-color: var(--light);
        }

        .team-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            margin-top: 3rem;
        }

        .team-card {
            background: white;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }

        .team-card:hover {
            transform: translateY(-10px);
        }

        .team-img {
            width: 100%;
            height: 250px;
            object-fit: cover;
        }

        .team-info {
            padding: 1.5rem;
            text-align: center;
        }

        .cta-section {
            background: linear-gradient(135deg, var(--secondary), var(--primary));
            color: white;
            text-align: center;
            padding: 5rem 0;
        }

        .btn-cta {
            display: inline-block;
            background: white;
            color: var(--primary);
            padding: 1rem 2rem;
            border-radius: 50px;
            font-weight: 600;
            text-decoration: none;
            margin-top: 2rem;
            transition: all 0.3s ease;
        }

        .btn-cta:hover {
            transform: scale(1.05);
            box-shadow: 0 10px 20px rgba(0,0,0,0.2);
        }

        @media (max-width: 768px) {
            .hero-content h1 {
                font-size: 2.5rem;
            }
            .hero-content p {
                font-size: 1.2rem;
            }
            .tagline {
                font-size: 1.5rem;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="about-page">
        <!-- Hero Section -->
        <section class="hero-section">
            <div class="hero-content">
                <h1>CuisineCloud</h1>
                <p>Your favorite restaurants, delivered to your doorstep</p>
                <div class="tagline">Eat. Repeat.</div>
            </div>
        </section>

        <!-- About Section -->
        <section class="section">
            <div class="container">
                <h2>Our Story</h2>
                <p>CuisineCloud was born from a simple idea: great food should be just a click away. Founded in 2023, we've revolutionized food delivery by connecting hungry customers with the best local restaurants.</p>
                
                <div class="feature-grid">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-bolt"></i>
                        </div>
                        <h3>Lightning Fast</h3>
                        <p>Average delivery time under 30 minutes with our optimized routing system.</p>
                    </div>
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-utensils"></i>
                        </div>
                        <h3>100+ Food Items</h3>
                        <p>From local favorites to international cuisine, we've got your cravings covered.</p>
                    </div>
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="fas fa-heart"></i>
                        </div>
                        <h3>Quality Guaranteed</h3>
                        <p>Every meal is packed with care to ensure it arrives fresh and delicious.</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Stats Section -->
        <section class="stats-section">
            <div class="container">
                <div class="stats-grid">
                    <div>
                        <div class="stat-number">10K+</div>
                        <p>Happy Customers</p>
                    </div>
                    <div>
                        <div class="stat-number">500+</div>
                        <p>Delivery Partners</p>
                    </div>
                    <div>
                        <div class="stat-number">100+</div>
                        <p>Food Items</p>
                    </div>
                    <div>
                        <div class="stat-number">30min</div>
                        <p>Avg. Delivery Time</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Team Section -->
        <section class="section team-section">
            <div class="container">
                <h2>Meet The Team</h2>
                <p>The passionate people behind CuisineCloud</p>
                
                <div class="team-grid">
                    <div class="team-card">
                        <img src="https://randomuser.me/api/portraits/women/44.jpg" alt="Sarah Johnson" class="team-img">
                        <div class="team-info">
                            <h3>Sarah Johnson</h3>
                            <p>Founder & CEO</p>
                        </div>
                    </div>
                    <div class="team-card">
                        <img src="https://randomuser.me/api/portraits/men/32.jpg" alt="Michael Chen" class="team-img">
                        <div class="team-info">
                            <h3>Michael Chen</h3>
                            <p>Head of Technology</p>
                        </div>
                    </div>
                    <div class="team-card">
                        <img src="https://randomuser.me/api/portraits/women/68.jpg" alt="Priya Patel" class="team-img">
                        <div class="team-info">
                            <h3>Priya Patel</h3>
                            <p>Marketing Director</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- CTA Section -->
        <section class="cta-section">
            <div class="container">
                <h2>Ready to experience the future of food delivery?</h2>
                <p>Join thousands of satisfied customers who get their favorite meals with just a few taps.</p>
                <a href="Menu.aspx" class="btn-cta">Order Now</a>
            </div>
        </section>
    </div>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="scripts" runat="server">
    <!-- Additional scripts if needed -->
</asp:Content>