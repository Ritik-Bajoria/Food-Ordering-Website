<%@ Page Title="" Language="C#" MasterPageFile="~/layout.Master" AutoEventWireup="true" CodeBehind="Menu.aspx.cs" Inherits="OnlineFoodOrdering.Menu" EnableEventValidation="false" %>

<asp:Content ID="Content1" ContentPlaceHolderID="titleContent" runat="server">
    Product Catalog
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet" />
    <style>
        /* Base Styles */
        * {
            margin: 0;
            padding: 0;
        }

        :root {
            --primary: #690B22;
            --primary-light: #FFA040;
            --secondary: #E07A5F;
            --accent: #690B22;
            --dark: #2D3436;
            --light: #f8f9fa;
        }

        .header-logo {
            display: flex;
            align-items: center;
        }

        .product-container {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
            padding: 20px 0;
            justify-content: center;
        }

        .product-card {
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            padding: 15px;
            width: 280px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.08);
            transition: all 0.3s ease;
            background: white;
        }

            .product-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 8px 20px rgba(0,0,0,0.12);
                border-color: var(--primary-light);
            }

        .product-image {
            width: 100%;
            height: 180px;
            object-fit: cover;
            margin-bottom: 15px;
            border-radius: 5px;
            border: 1px solid #eee;
        }

        .product-name {
            font-weight: 600;
            font-size: 1.2em;
            margin-bottom: 8px;
            color: var(--dark);
        }

        .product-description {
            color: #666;
            font-size: 0.95em;
            margin-bottom: 12px;
            height: 40px;
            overflow: hidden;
            line-height: 1.4;
        }

        .product-price {
            color: var(--primary);
            font-weight: bold;
            margin-bottom: 10px;
            font-size: 1.3em;
        }

        .stock-info {
            color: var(--accent);
            font-size: 0.85em;
            margin-bottom: 15px;
            font-weight: 500;
        }

        .out-of-stock {
            color: #d32f2f;
        }

        .add-to-cart {
            background-color: var(--accent);
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 5px;
            cursor: pointer;
            width: 100%;
            transition: all 0.3s;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.9em;
            letter-spacing: 0.5px;
        }

            .add-to-cart:hover {
                background-color: #3d8b40;
                transform: translateY(-2px);
            }

            .add-to-cart:disabled {
                background-color: #cccccc;
                cursor: not-allowed;
                transform: none;
            }

        .filter-section {
            margin-bottom: 30px;
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .search-box {
            margin-bottom: 25px;
        }

        .search-controls {
            display: flex;
            gap: 10px;
            max-width: 600px;
            margin: 0 auto;
        }

            .search-controls input[type="text"] {
                flex-grow: 1;
                padding: 12px 15px;
                border: 2px solid #e0e0e0;
                border-radius: 30px;
                font-size: 1em;
                transition: all 0.3s;
            }

                .search-controls input[type="text"]:focus {
                    border-color: var(--primary);
                    outline: none;
                    box-shadow: 0 0 0 3px rgba(255, 111, 0, 0.2);
                }

            .search-controls .btn {
                padding: 12px 25px;
                background-color: var(--primary);
                color: white;
                border: none;
                border-radius: 30px;
                cursor: pointer;
                font-weight: 600;
                transition: all 0.3s;
            }

                .search-controls .btn:hover {
                    background-color: var(--primary-light);
                    transform: translateY(-2px);
                }

        .no-products {
            padding: 40px 20px;
            text-align: center;
            color: #666;
            font-size: 1.2em;
            background: white;
            border-radius: 8px;
            margin: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .section-title {
            color: var(--dark);
            text-align: center;
            margin-bottom: 25px;
            position: relative;
            padding-bottom: 10px;
        }

            .section-title:after {
                content: '';
                display: block;
                width: 80px;
                height: 3px;
                background: var(--primary);
                margin: 10px auto 0;
            }

        .icon-button-container {
            width: 100%;
            margin-top: 10px;
        }

        .tab-content {
            display: flex;
            justify-content: center;
        }

        .icon-button {
            background-color: var(--accent);
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 5px;
            cursor: pointer;
            width: 100%;
            transition: all 0.3s;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.9em;
            letter-spacing: 0.5px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

            .icon-button:hover {
                background-color: #3d8b40;
                transform: translateY(-2px);
            }

            .icon-button i {
                font-size: 1.1em;
            }

        /* Bootstrap tab customization */
        .nav-tabs {
            display: flex;
            justify-content: center;
        }

            .nav-tabs .nav-link {
                color: var(--dark);
                border: none;
                padding: 10px 20px;
                font-weight: 500;
            }

                .nav-tabs .nav-link.active {
    color: var(--primary) !important;
    border-bottom: 3px solid var(--primary) !important;
    font-weight: 600;
    transition: all 0.2s ease;
}

                .nav-tabs .nav-link:hover:not(.active) {
                    color: var(--primary-light);
                    border-color: transparent;
                }

        .tab-content {
            padding: 20px 0;
        }

        .nav-tabs .nav-link.active {
            color: var(--primary) !important;
            background-color: transparent !important;
            border-bottom: 3px solid var(--primary) !important;
            font-weight: 600;
        }
    </style>
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div class="container">
        <h2 class="section-title">Our Menu</h2>

        <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="filter-section">
                    <div class="search-box">
                        <div class="search-controls">
                            <asp:TextBox ID="txtSearch" runat="server" placeholder="Search for dishes..." CssClass="form-control"></asp:TextBox>
                            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn" OnClick="btnSearch_Click" />
                        </div>
                    </div>
                    <!-- Category Tabs -->
                    <asp:HiddenField ID="hfSelectedTab" runat="server" Value="0" />
<div class="nav-scroller">
                <ul class="nav nav-tabs" id="categoryTabs" runat="server">
                    <li class="nav-item">
                        <asp:LinkButton ID="lnkAllCategories" runat="server" 
                            CssClass="nav-link active" 
                            CommandArgument="0"
                            OnClick="CategoryTab_Click">All Categories</asp:LinkButton>
                    </li>
                    <asp:Repeater ID="rptCategories" runat="server">
                        <ItemTemplate>
                            <li class="nav-item">
                                <asp:LinkButton ID="lnkCategory" runat="server"
                                    CssClass="nav-link"
                                    CommandArgument='<%# Eval("CategoryID") %>'
                                    OnClick="CategoryTab_Click"
                                    Text='<%# Eval("CategoryName") %>' />
                            </li>
                        </ItemTemplate>
                    </asp:Repeater>
                </ul>
            </div>

                <!-- Products will be shown here -->
                <div class="product-container" id="productContainer" runat="server">
                    <asp:Repeater ID="rptProducts" runat="server">
                        <ItemTemplate>
                            <div class="product-card">
                                <asp:Image ID="imgProduct" runat="server"
                                    CssClass="product-image"
                                    ImageUrl='<%# Eval("ImageUrl") %>'
                                    AlternateText='<%# Eval("ProductName") %>'
                                    onerror="this.src='/images/default.jpg';this.onerror=null;" />

                                <div class="product-name"><%# Eval("ProductName") %></div>
                                <div class="product-description"><%# Eval("Description") %></div>
                                <div class="product-price">$<%# Eval("Price", "{0:n2}") %></div>

                                <div class='<%# Convert.ToInt32(Eval("StockQuantity")) > 0 ? "stock-info" : "stock-info out-of-stock" %>'>
                                    <%# Convert.ToInt32(Eval("StockQuantity")) > 0 ? "In Stock (" + Eval("StockQuantity") + ")" : "Out of Stock" %>
                                </div>

                                            <asp:Panel ID="pnlAddToCart" runat="server"
                CssClass="icon-button-container"
                Visible='<%# Convert.ToInt32(Eval("StockQuantity")) > 0 %>'>
                <button type="button" class="icon-button"
                    onclick='<%# "addToCart(" + Eval("ProductID") + ", this)" %>'>
                    <i class="fas fa-cart-plus"></i>
                    <span>Add to Cart</span>
                </button>
            </asp:Panel>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>

                    <asp:Label ID="lblNoProducts" runat="server" CssClass="no-products"
                        Text="No products found matching your criteria." Visible="false" />
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="scripts" runat="server">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/zxcvbn/4.4.2/zxcvbn.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script>
        function addToCart(productId, buttonElement) {
            const icon = $(buttonElement).find('i');
            const originalIconClass = icon.attr('class');

            // Show loading state
            icon.removeClass().addClass('fas fa-spinner fa-spin');
            $(buttonElement).prop('disabled', true);

            // Confirm action with SweetAlert
            Swal.fire({
                title: 'Add to Cart?',
                text: "Are you sure you want to add this product to your cart?",
                icon: 'question',
                showCancelButton: true,
                confirmButtonColor: '#007bff',
                cancelButtonColor: '#6c757d',
                confirmButtonText: 'Yes, add it!'
            }).then((result) => {
                if (result.isConfirmed) {
                    // Trigger postback to the server
                    __doPostBack('AddToCart', productId);
                } else {
                    // Reset button state if user cancels
                    icon.removeClass().addClass(originalIconClass);
                    $(buttonElement).prop('disabled', false);
                }
            });
        }

        $(document).ready(function () {
            // Set initial active tab from hidden field
            var selectedTab = $('#<%= hfSelectedTab.ClientID %>').val();
    if (selectedTab) {
        $('.nav-tabs .nav-link').removeClass('active');
        $('.nav-tabs .nav-link[data-category="' + selectedTab + '"]').addClass('active');
    }

    // Handle tab clicks for instant visual feedback
    $('.nav-tabs .nav-link').click(function () {
        $('.nav-tabs .nav-link').removeClass('active');
        $(this).addClass('active');
    });

    // Add animation to product cards when they come into view
    function animateCards() {
        $('.product-card').each(function () {
            var cardTop = $(this).offset().top;
            var windowBottom = $(window).scrollTop() + $(window).height();

            if (cardTop < windowBottom) {
                $(this).css({
                    'opacity': '1',
                    'transform': 'translateY(0)'
                });
            }
        });
    }

    // Set initial state for animation
    $('.product-card').css({
        'opacity': '0',
        'transform': 'translateY(20px)',
        'transition': 'all 0.5s ease'
    });

    // Animate on load
    animateCards();

    // Animate on scroll
    $(window).scroll(function () {
        animateCards();
    });

    // Handle search on Enter key
    $('#<%= txtSearch.ClientID %>').keypress(function(e) {
        if (e.which === 13) {
            $('#<%= btnSearch.ClientID %>').click();
            return false;
        }
    });
});
    </script>
</asp:Content>
