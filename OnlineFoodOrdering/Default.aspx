<%@ Page Title="Home" Language="C#" MasterPageFile="~/layout.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="OnlineFoodOrdering.Default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    Delicious - Online Food Ordering
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        :root {
            --primary: #690B22;
            --primary-light: #FFA040;
            --secondary: #E07A5F;
            --accent: #690B22;
            --white: #FFFFFF;
            --light: #f8f9fa;
            --text: #2D3436;
            --text-light: #636E72;
        }

        .hero {
            min-height: 300px;
            background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.5)), url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');
            background-size: cover;
            background-position: center;
            height: 70vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: var(--white);
            padding: 0 2rem;
        }

        .hero-content h1 {
            font-size: 3.5rem;
            margin-bottom: 1rem;
        }

        .hero-content p {
            margin: auto;
            font-size: 1.2rem;
            margin-bottom: 2rem;
            max-width: 700px;
        }


        .btn {
            padding: 0.6rem 1.2rem;
            border-radius: 30px;
            border: none;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .btn-primary {
            background-color: var(--primary);
            color: var(--white);
        }

        .btn-primary:hover {
            background-color: var(--primary-light);
            transform: translateY(-2px);
        }

        .section {
            padding: 4rem 5%;
        }

        .section-title {
            text-align: center;
            margin-bottom: 3rem;
        }

        .section-title h2 {
            font-size: 2.5rem;
            color: var(--primary);
            margin-bottom: 1rem;
        }

        .section-title p {
            color: var(--text-light);
            max-width: 700px;
            margin: 0 auto;
        }

        .categories {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 2rem;
        }

        .category-card {
            position: relative;
            background-color: var(--white);
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s;
            text-align: center;
            padding: 1.5rem;
            cursor: pointer;
        }

        .category-card:hover {
            transform: translateY(-10px);
        }

        .category-card i {
            font-size: 2.5rem;
            color: var(--primary);
            margin-bottom: 1rem;
        }

        .category-card h3 {
            margin-bottom: 0.5rem;
        }

        .category-card p {
            color: var(--text-light);
            font-size: 0.9rem;
        }

        .stretched-link {
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            z-index: 1;
            opacity: 0;
        }

        .popular-items {
            background-color: var(--white);
        }

        .food-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 2rem;
        }

        .food-card {
            background-color: var(--white);
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            transition: all 0.3s;
        }

        .food-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.15);
        }

        .food-img {
            height: 200px;
            overflow: hidden;
        }

        .food-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }

        .food-card:hover .food-img img {
            transform: scale(1.1);
        }

        .food-details {
            padding: 1.5rem;
        }

        .food-details h3 {
            margin-bottom: 0.5rem;
        }

        .food-details .price {
            color: var(--primary);
            font-weight: bold;
            font-size: 1.2rem;
            margin: 0.5rem 0;
        }

        .food-details .rating {
            color: var(--secondary);
            margin-bottom: 1rem;
        }

        .food-details .description {
            color: var(--text-light);
            margin-bottom: 1rem;
            font-size: 0.9rem;
        }

        .how-it-works {
            text-align: center;
            background-color: var(--light);
        }

        .steps {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
            margin-top: 2rem;
        }

        .step {
            padding: 2rem;
            background-color: var(--white);
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }

        .step i {
            font-size: 2.5rem;
            color: var(--primary);
            margin-bottom: 1rem;
        }

        .step h3 {
            margin-bottom: 0.5rem;
        }

        .step p {
            color: var(--text-light);
        }

        .testimonials .testimonial-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
        }

        .testimonial-card {
            background-color: var(--white);
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.05);
        }

        .testimonial-card .rating {
            color: var(--secondary);
            margin-bottom: 1rem;
        }

        .testimonial-card p {
            font-style: italic;
            margin-bottom: 1.5rem;
        }

        .testimonial-card .user {
            display: flex;
            align-items: center;
        }

        .testimonial-card .user img {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            object-fit: cover;
            margin-right: 1rem;
        }

        .testimonial-card .user h4 {
            margin-bottom: 0.2rem;
        }

        .testimonial-card .user p {
            font-style: normal;
            font-size: 0.8rem;
            color: var(--text-light);
            margin: 0;
        }

        .our-journey {
    background-color: var(--primary);
    color: var(--white);
    text-align: center;
    padding: 4rem 2rem;
}

.our-journey h2 {
    margin-bottom: 1rem;
    font-size: 2rem;
}

.our-journey .subtitle {
    max-width: 600px;
    margin: 0 auto 3rem;
    font-size: 1.1rem;
    color: rgba(255,255,255,0.8);
}

.journey-timeline {
    position: relative;
    max-width: 800px;
    margin: 0 auto;
    padding-left: 50px;
}

.journey-timeline::before {
    content: '';
    position: absolute;
    left: 25px;
    top: 0;
    bottom: 0;
    width: 2px;
    background: rgba(255,255,255,0.2);
}

.timeline-item {
    position: relative;
    margin-bottom: 2.5rem;
    text-align: left;
}

.timeline-year {
    position: absolute;
    left: -50px;
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background: var(--white);
    color: var(--primary);
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: bold;
    box-shadow: 0 3px 10px rgba(0,0,0,0.2);
}

.timeline-content {
    background: rgba(255,255,255,0.1);
    padding: 1.5rem;
    border-radius: 8px;
    backdrop-filter: blur(5px);
    transition: transform 0.3s;
}

.timeline-content:hover {
    transform: translateX(10px);
}

.timeline-content h3 {
    margin-top: 0;
    color: var(--white);
}

.timeline-content p {
    margin-bottom: 0;
    color: rgba(255,255,255,0.8);
}

@media (max-width: 768px) {
    .journey-timeline {
        padding-left: 40px;
    }
    
    .timeline-year {
        left: -40px;
        width: 30px;
        height: 30px;
        font-size: 0.8rem;
    }
}

        @media (max-width: 768px) {
            .hero-content h1 {
                font-size: 2.5rem;
            }

           
            .newsletter-form {
                flex-direction: column;
            }

            .newsletter-form input[type="email"] {
                border-radius: 30px;
                margin-bottom: 1rem;
            }

            .newsletter-form .btn {
                border-radius: 30px;
                padding: 1rem;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <section class="hero">
        <div class="hero-content">
            <h1>Delicious Food Delivered To Your Doorstep</h1>
            <p>Order from your favorite restaurants with just a few clicks and enjoy a delicious meal at home</p>
            
        </div>
    </section>

    <section class="section">
        <div class="section-title">
            <h2>Food Categories</h2>
            <p>Browse through our wide variety of food categories</p>
        </div>
        <div class="categories">
            <asp:Repeater ID="rptCategories" runat="server" OnItemCommand="rptCategories_ItemCommand">
                <ItemTemplate>
                    <div class="category-card">
                        <i class='<%# GetCategoryIcon(Eval("CategoryName").ToString()) %>'></i>
                        <h3><%# Eval("CategoryName") %></h3>
                        <p><%# Eval("Description") %></p>
                        <asp:LinkButton ID="lnkCategory" runat="server" 
                            CommandName="SelectCategory" 
                            CommandArgument='<%# Eval("CategoryID") %>'
                            CssClass="stretched-link"></asp:LinkButton>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <section class="section popular-items">
        <div class="section-title">
            <h2>Popular Items</h2>
            <p>Our customers' favorite dishes this week</p>
        </div>
        <div class="food-grid">
            <asp:Repeater ID="rptPopularItems" runat="server" OnItemCommand="rptPopularItems_ItemCommand">
                <ItemTemplate>
                    <div class="food-card">
                        <div class="food-img">
                            <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("ProductName") %>' />
                        </div>
                        <div class="food-details">
                            <h3><%# Eval("ProductName") %></h3>
                            <div class="price">$<%# Eval("Price", "{0:0.00}") %></div>
                            <div class="rating">
                                <%# GetRatingStars(Eval("AverageRating")) %>
                                <span>(<%# Eval("ReviewCount") %>)</span>
                            </div>
                            <p class="description"><%# Eval("Description") %></p>
                            <asp:Button ID="btnAddToCart" runat="server" 
                                CommandName="AddToCart" 
                                CommandArgument='<%# Eval("ProductID") %>'
                                Text="Add to Cart" 
                                CssClass="btn btn-primary" />
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <section class="section how-it-works">
        <div class="section-title">
            <h2>How It Works</h2>
            <p>Get your favorite food in 3 simple steps</p>
        </div>
        <div class="steps">
            <div class="step">
                <i class="fas fa-map-marker-alt"></i>
                <h3>Choose Location</h3>
                <p>Enter your delivery address to find restaurants near you</p>
            </div>
            <div class="step">
                <i class="fas fa-utensils"></i>
                <h3>Order Food</h3>
                <p>Browse menus and select your favorite dishes</p>
            </div>
            <div class="step">
                <i class="fas fa-truck"></i>
                <h3>Fast Delivery</h3>
                <p>Get your food delivered fresh and hot to your doorstep</p>
            </div>
        </div>
    </section>

    <section class="section testimonials">
        <div class="section-title">
            <h2>What Our Customers Say</h2>
            <p>Don't just take our word for it - hear from our satisfied customers</p>
        </div>
        <div class="testimonial-grid">
            <div class="testimonial-card">
                <div class="rating">
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                </div>
                <p>"The food arrived quickly and was still hot and fresh. The portions were generous and everything tasted amazing!"</p>
                <div class="user">
                    <img src="https://randomuser.me/api/portraits/women/32.jpg" alt="Sarah J." />
                    <div>
                        <h4>Sarah J.</h4>
                        <p>Regular Customer</p>
                    </div>
                </div>
            </div>
            <div class="testimonial-card">
                <div class="rating">
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star-half-alt"></i>
                </div>
                <p>"I love the variety of restaurants available. The app is easy to use and customer service is always helpful."</p>
                <div class="user">
                    <img src="https://randomuser.me/api/portraits/men/45.jpg" alt="Michael T." />
                    <div>
                        <h4>Michael T.</h4>
                        <p>Food Enthusiast</p>
                    </div>
                </div>
            </div>
            <div class="testimonial-card">
                <div class="rating">
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                </div>
                <p>"As a busy professional, this service saves me so much time. The food is always delicious and arrives on time."</p>
                <div class="user">
                    <img src="https://randomuser.me/api/portraits/women/68.jpg" alt="Jessica L." />
                    <div>
                        <h4>Jessica L.</h4>
                        <p>Working Professional</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="our-journey">
    <div class="container">
        <h2>Our Delicious Journey</h2>
        <p class="subtitle">From a small kitchen to serving thousands of happy customers</p>
        
        <div class="journey-timeline">
            <div class="timeline-item">
                <div class="timeline-year">2020</div>
                <div class="timeline-content">
                    <h3>Humble Beginnings</h3>
                    <p>Started as a small family restaurant with just 5 dishes on our menu</p>
                </div>
            </div>
            
            <div class="timeline-item">
                <div class="timeline-year">2021</div>
                <div class="timeline-content">
                    <h3>First Expansion</h3>
                    <p>Launched our online ordering system and partnered with 10 local restaurants</p>
                </div>
            </div>
            
            <div class="timeline-item">
                <div class="timeline-year">2023</div>
                <div class="timeline-content">
                    <h3>CuisineCloud Born</h3>
                    <p>Rebranded as CuisineCloud with 100+ restaurant partners and 50+ delivery riders</p>
                </div>
            </div>
            
            <div class="timeline-item">
                <div class="timeline-year">Today</div>
                <div class="timeline-content">
                    <h3>Serving You Better</h3>
                    <p>Delivering 1000+ meals daily with 98% customer satisfaction rate</p>
                </div>
            </div>
        </div>
    </div>
</section>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="scripts" runat="server">
    <script>
        // Ensure all product images have fallback
        document.addEventListener('DOMContentLoaded', function () {
            document.querySelectorAll('.food-img img').forEach(img => {
                img.onerror = function () {
                    this.onerror = null;
                    this.src = '/images/default.jpg';
                };
            });
        });
        document.addEventListener('DOMContentLoaded', function () {
            // Add animation to food cards when they come into view
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.classList.add('animate__animated', 'animate__fadeInUp');
                    }
                });
            }, { threshold: 0.1 });

            document.querySelectorAll('.food-card').forEach(card => {
                observer.observe(card);
            });
        });
    </script>
</asp:Content>