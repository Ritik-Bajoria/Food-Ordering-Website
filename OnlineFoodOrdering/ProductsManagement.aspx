<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ProductsManagement.aspx.cs" Inherits="OnlineFoodOrdering.ProductsManagement" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">    
    <title>Manage Products | FoodExpress</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css" />
    <style>
        /* Admin Layout */
.admin-container {
    display: flex;
    min-height: 100vh;
}

.admin-content {
    flex: 1;
    padding: 20px;
    background: #f5f5f5;
}

.admin-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 30px;
    padding-bottom: 15px;
    border-bottom: 1px solid #eee;
}

/* Filter Bar */
.filter-bar {
    display: flex;
    gap: 15px;
    margin-bottom: 20px;
    padding: 15px;
    background: white;
    border-radius: 8px;
    box-shadow: 0 2px 4px rgba(0,0,0,0.05);
}

.form-group {
    margin-bottom: 0;
}

    .form-group label {
        display: block;
        margin-bottom: 5px;
        font-weight: 500;
        color: #555;
    }

.form-control {
    width: 100%;
    padding: 8px 12px;
    border: 1px solid #ddd;
    border-radius: 4px;
    font-size: 14px;
}

/* Products Grid */
.products-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
    gap: 20px;
    margin-bottom: 30px;
}

/* Modal */
.modal {
    display: none;
    position: fixed;
    z-index: 1000;
    left: 0;
    top: 0;
    width: 100%;
    height: 100%;
    background-color: rgba(0,0,0,0.5);
    overflow: auto;
}

.modal-content {
    background-color: #fff;
    margin: 5% auto;
    padding: 25px;
    border-radius: 8px;
    width: 90%;
    max-width: 600px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.3);
    position: relative;
}

.modal-close {
    position: absolute;
    top: 15px;
    right: 20px;
    font-size: 24px;
    cursor: pointer;
    color: #aaa;
}

    .modal-close:hover {
        color: #333;
    }

.modal-title {
    margin-top: 0;
    color: #2c3e50;
    font-size: 22px;
    padding-bottom: 10px;
    border-bottom: 1px solid #eee;
}

.modal-footer {
    margin-top: 20px;
    padding-top: 15px;
    border-top: 1px solid #eee;
    text-align: right;
}

/* Buttons */
.btn {
    padding: 8px 16px;
    border: none;
    border-radius: 4px;
    font-size: 14px;
    cursor: pointer;
    transition: all 0.3s;
}

.btn-primary {
    background-color: #e74c3c;
    color: white;
}

    .btn-primary:hover {
        background-color: #c0392b;
    }

.btn-secondary {
    background-color: #95a5a6;
    color: white;
}

    .btn-secondary:hover {
        background-color: #7f8c8d;
    }

/* Form Elements */
.form-row {
    display: flex;
    gap: 15px;
}

    .form-row .form-group {
        flex: 1;
    }

/* Validation */
.validation-error {
    color: #e74c3c;
    font-size: 12px;
    margin-top: 5px;
    display: block;
}

/* Pagination */
.pagination {
    display: flex;
    justify-content: center;
    gap: 5px;
    margin-top: 30px;
}

.page-link {
    padding: 5px 10px;
    border: 1px solid #ddd;
    border-radius: 4px;
    color: #333;
    text-decoration: none;
}

    .page-link:hover {
        background-color: #f5f5f5;
    }

    .page-link.current {
        background-color: #e74c3c;
        color: white;
        border-color: #e74c3c;
    }

/* Action Icons */
.action-icon {
    color: #7f8c8d;
    margin-left: 10px;
    cursor: pointer;
    transition: color 0.3s;
}

    .action-icon:hover {
        color: #e74c3c;
    }

        /* Product specific styles */
        .product-card {
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            transition: transform 0.3s, box-shadow 0.3s;
            overflow: hidden;
            position: relative;
        }
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.15);
        }
        /* Product Image Styles for Picture Element */
.product-card picture {
    display: block;
    height: 180px;
    position: relative;
}

.product-card img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    object-position: center;
}

/* Keep your existing badge style */
.product-badge {
    position: absolute;
    top: 10px;
    right: 10px;
    background: #e74c3c;
    color: white;
    padding: 3px 8px;
    border-radius: 4px;
    font-size: 12px;
    font-weight: bold;
    z-index: 1; /* Ensure badge appears above image */
}
        .product-details {
            padding: 15px;
        }
        .product-title {
            font-size: 16px;
            font-weight: 600;
            margin-bottom: 5px;
            color: #333;
        }
        .product-category {
            font-size: 12px;
            color: #7f8c8d;
            margin-bottom: 8px;
        }
        .product-price {
            font-size: 18px;
            font-weight: 700;
            color: #e74c3c;
            margin-bottom: 5px;
        }
        .product-stock {
            font-size: 13px;
            color: #27ae60;
        }
        .product-stock.low {
            color: #f39c12;
        }
        .product-stock.out {
            color: #e74c3c;
        }
        .product-actions {
            position: absolute;
            bottom: 15px;
            right: 15px;
        }
        .image-preview {
            max-width: 200px;
            max-height: 150px;
            margin: 10px 0;
            border: 1px dashed #ddd;
            padding: 5px;
            display: none;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
               <asp:ScriptManager ID="ScriptManager1" runat="server" />
        
        <div class="admin-container">
            <div class="admin-content">
                <div class="admin-header">
                    <h2><i class="fas fa-utensils"></i> Manage Products</h2>
                    <button class="btn btn-primary" onclick="openAddModal(); return false;">
                        <i class="fas fa-plus"></i> Add Product
                    </button>
                </div>
                
                <div class="filter-bar">
                    <div class="form-group">
                        <label>Category:</label>
                        <asp:DropDownList ID="ddlCategories" runat="server" CssClass="form-control" 
                            AutoPostBack="true" OnSelectedIndexChanged="ddlCategories_SelectedIndexChanged">
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label>Search:</label>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" 
                            placeholder="Search products..." AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"></asp:TextBox>
                    </div>
                </div>
                
                <div class="products-grid" runat="server">
                    <asp:Repeater ID="rptProducts" runat="server">
                        <ItemTemplate>
                            <div class="product-card">
                                   <picture>
                                        <img src='<%# Eval("ImageUrl") %>' class="product-image"
                                             onerror="this.onerror=null; this.src='/images/default.jpg';" />
                                    </picture>
                                    <span class="product-badge"><%# Eval("CategoryName") %></span>
                                <div class="product-details">
                                    <h3 class="product-title"><%# Eval("ProductName") %></h3>
                                    <div class="product-category">Category: <%# Eval("CategoryName") %></div>
                                    <div class="product-price">$<%# Eval("Price", "{0:N2}") %></div>

                                </div>
                                <div class="product-actions">
                                    <i class="fas fa-edit action-icon" 
                                       onclick="openEditModal(
                                           '<%# Eval("ProductID") %>', 
                                           '<%# Eval("ProductName").ToString().Replace("'", "\\'") %>', 
                                           '<%# Eval("CategoryID") %>', 
                                           '<%# Eval("Description").ToString().Replace("'", "\\'") %>', 
                                           '<%# Eval("Price") %>', 
                                           '<%# Eval("StockQuantity") %>', 
                                           '<%# Eval("ImageUrl") %>'
                                       )"></i>
                                    <i class="fas fa-trash action-icon" 
                                       onclick="confirmDelete('<%# Eval("ProductID") %>')"></i>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
                
                <div class="pagination" runat="server">
                    <asp:Repeater ID="rptPager" runat="server">
                        <ItemTemplate>
                            <asp:LinkButton ID="lnkPage" runat="server" Text='<%#Eval("Text") %>' 
                                CommandArgument='<%# Eval("Value") %>' CssClass='<%# Convert.ToBoolean(Eval("Enabled")) ? "page-link" : "page-link current" %>'
                                OnClick="Page_Changed" OnClientClick='<%# !Convert.ToBoolean(Eval("Enabled")) ? "return false;" : "" %>'>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
        
        <!-- Add/Edit Modal -->
        <div id="productModal" class="modal">
            <div class="modal-content">
                <span class="modal-close" onclick="closeModal()">&times;</span>
                <h3 class="modal-title">
                    <asp:Label ID="lblModalTitle" runat="server" Text="Add New Product"></asp:Label>
                </h3>
                <asp:HiddenField ID="hfProductId" runat="server" />
                
                <div class="form-group">
                    <label>Product Name</label>
                    <asp:TextBox ID="txtProductName" runat="server" CssClass="form-control" 
                        placeholder="Enter product name"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvProductName" runat="server" 
                        ControlToValidate="txtProductName" ErrorMessage="Required" 
                        CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                
                <div class="form-group">
                    <label>Category</label>
                    <asp:DropDownList ID="ddlModalCategories" runat="server" CssClass="form-control">
                    </asp:DropDownList>
                </div>
                
                <div class="form-group">
                    <label>Description</label>
                    <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" 
                        TextMode="MultiLine" Rows="3" placeholder="Enter description"></asp:TextBox>
                </div>
                
                <div class="form-row">
                    <div class="form-group col-md-6">
                        <label>Price ($)</label>
                        <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" placeholder="0.00" TextMode="Number"></asp:TextBox>
                        <asp:RegularExpressionValidator ID="revPrice" runat="server" 
                            ControlToValidate="txtPrice"
                            ValidationExpression="^\d+(\.\d{1,2})?$"
                            ErrorMessage="Enter a valid price (e.g., 12.34)" 
                            CssClass="validation-error" Display="Dynamic">
                        </asp:RegularExpressionValidator>
                        <asp:RequiredFieldValidator ID="rfvPrice" runat="server" 
                            ControlToValidate="txtPrice" ErrorMessage="Required" 
                            CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:RangeValidator ID="rvPrice" runat="server" 
                            ControlToValidate="txtPrice" Type="Double" MinimumValue="0.01" MaximumValue="10000"
                            ErrorMessage="Must be between 0.01 and 10,000" CssClass="validation-error" Display="Dynamic"></asp:RangeValidator>
                    </div>
                    
                    <div class="form-group col-md-6">
                        <label>Stock Quantity</label>
                        <asp:TextBox ID="txtStock" runat="server" CssClass="form-control" 
                            placeholder="0" TextMode="Number"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvStock" runat="server" 
                            ControlToValidate="txtStock" ErrorMessage="Required" 
                            CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:RangeValidator ID="rvStock" runat="server" 
                            ControlToValidate="txtStock" Type="Integer" MinimumValue="0" MaximumValue="10000"
                            ErrorMessage="Must be between 0 and 10,000" CssClass="validation-error" Display="Dynamic"></asp:RangeValidator>
                    </div>
                </div>
                
                <div class="form-group">
                    <label>Product Image</label>
                    <asp:FileUpload ID="fuImage" runat="server" CssClass="form-control" />
                    <small class="text-muted">JPEG, PNG, GIF</small>
                    <img id="imgPreview" class="image-preview" alt="Preview" />
                </div>
                <div class="modal-footer">
                    <asp:Button ID="btnSave" runat="server" Text="Save Product" 
                        CssClass="btn btn-primary" OnClick="btnSave_Click" />
                    <button type="button" class="btn btn-secondary" onclick="closeModal()">Cancel</button>
                </div>
            </div>
        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script>
        // Modal functions
        function openAddModal() {
            closeModal();
            document.querySelector("[id$='hfProductId']").value = parseInt('0');
            document.getElementById('<%= lblModalTitle.ClientID %>').innerText = 'Add New Product';
            document.getElementById('productModal').style.display = 'block';
        }

        function openEditModal(productId, productName, categoryId, description, price, stock, imageUrl) {
            // Your existing implementation
            document.querySelector("[id$='hfProductId']").value = productId;
            document.getElementById('<%= txtProductName.ClientID %>').value = productName;
           document.getElementById('<%= ddlModalCategories.ClientID %>').value = categoryId;
           document.getElementById('<%= txtDescription.ClientID %>').value = description;
    document.getElementById('<%= txtPrice.ClientID %>').value = price;
    document.getElementById('<%= txtStock.ClientID %>').value = stock;

    var imgPreview = document.getElementById('imgPreview');
    imgPreview.src = imageUrl;
    imgPreview.style.display = imageUrl ? 'block' : 'none';

            document.getElementById('<%= lblModalTitle.ClientID %>').innerText = 'Edit Product';
            document.getElementById('productModal').style.display = 'block';
        }

        function confirmDelete(id) {
            Swal.fire({
                title: 'Are you sure?',
                text: "You won't be able to revert this!",
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#007bff',
                cancelButtonColor: '#6c757d',
                confirmButtonText: 'Yes, delete it!'
            }).then((result) => {
                if (result.isConfirmed) {
                    __doPostBack('DeleteProduct', id);
                }
            })
        }

        function closeModal() {
            document.getElementById('productModal').style.display = 'none';
        }

        // Image preview
        document.getElementById('<%= fuImage.ClientID %>').addEventListener('change', function(e) {
            var file = e.target.files[0];
            if (file) {
                var reader = new FileReader();
                reader.onload = function(e) {
                    var imgPreview = document.getElementById('imgPreview');
                    imgPreview.src = e.target.result;
                    imgPreview.style.display = 'block';
                }
                reader.readAsDataURL(file);
            }
        });

        // Close modal when clicking outside
        window.onclick = function(event) {
            var modal = document.getElementById('productModal');
            if (event.target == modal) {
                closeModal();
            }
        }

        // Image preview functionality
        document.addEventListener('DOMContentLoaded', function () {
            // Initialize any needed functionality
        });

        // Image preview for file upload
        document.getElementById('<%= fuImage.ClientID %>').addEventListener('change', function (e) {
            var file = e.target.files[0];
            if (file) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    var imgPreview = document.getElementById('imgPreview');
                    imgPreview.src = e.target.result;
                    imgPreview.style.display = 'block';
                }
                reader.readAsDataURL(file);
            }
        });
    </script>
</body>
</html>
