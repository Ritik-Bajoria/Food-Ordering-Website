<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CategoriesManagement.aspx.cs" Inherits="OnlineFoodOrdering.CategoriesManagement" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Manage Categories | FoodExpress</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/sweetalert2@11/dist/sweetalert2.min.css" />
    <link href="./css/categoriesManagement.css" rel="stylesheet" />
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
            display:flex;
            flex-direction:column;
        }
        .page-title {
            color: #333;
            margin-bottom: 30px;
            font-weight: 600;
        }
        .add-card-content{
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        .plus-icon{
            margin:auto;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server" />
        
        <div class="container">
            <h2 class="page-title">Manage Categories</h2>
            
            <div class="categories-container">
                <!-- Add Card -->
                <div class="category-card add-card" onclick="openModal()">
                    <div class="add-card-content">
                        <i class="fas fa-plus plus-icon"></i>
                        <h3 class="mt-2">Add New Category</h3>
                    </div>
                </div>

                <!-- Categories Repeater -->
                <asp:Repeater ID="rptCategories" runat="server">
                    <ItemTemplate>
                        <div class="category-card">
                            <div class="card-actions">
                                <i class="fas fa-edit action-icon" 
                                   onclick="openEditModal('<%# Eval("CategoryID") %>', '<%# Eval("CategoryName") %>', '<%# Eval("Description") %>')"></i>
                                <i class="fas fa-trash action-icon" 
                                   onclick="confirmDelete('<%# Eval("CategoryID") %>')"></i>
                            </div>
                            <h3 class="category-title"><%# Eval("CategoryName") %></h3>
                            <p class="category-description"><%# Eval("Description") %></p>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <!-- Add Modal -->
            <div id="addModal" class="modal">
                <div class="modal-content">
                    <span class="modal-close" onclick="closeModal()">&times;</span>
                    <h3 class="modal-title">Add New Category</h3>
                    <div class="form-group">
                        <label class="form-label">Category Name</label>
                        <asp:TextBox ID="txtCategoryName" runat="server" CssClass="form-control" 
                            placeholder="Enter category name"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Description</label>
                        <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" 
                            TextMode="MultiLine" Rows="3" placeholder="Enter description"></asp:TextBox>
                    </div>
                    <asp:Button ID="btnAdd" runat="server" Text="Add Category" 
                        CssClass="btn btn-primary" OnClick="btnAdd_Click" />
                </div>
            </div>

            <!-- Edit Modal -->
            <div id="editModal" class="modal">
                <div class="modal-content">
                    <span class="modal-close" onclick="closeEditModal()">&times;</span>
                    <h3 class="modal-title">Edit Category</h3>
                    <asp:HiddenField ID="hfCategoryId" runat="server" />
                    <div class="form-group">
                        <label class="form-label">Category Name</label>
                        <asp:TextBox ID="txtEditCategoryName" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label class="form-label">Description</label>
                        <asp:TextBox ID="txtEditDescription" runat="server" CssClass="form-control" 
                            TextMode="MultiLine" Rows="3"></asp:TextBox>
                    </div>
                    <asp:Button ID="btnUpdate" runat="server" Text="Update Category" 
                        CssClass="btn btn-primary" OnClick="btnUpdate_Click" CausesValidation="false"/>
                </div>
            </div>
        </div>

        <!-- Scripts -->
        <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
        <script src="./js/CategoriesManagement.js"></script>
    </form>
</body>
</html>