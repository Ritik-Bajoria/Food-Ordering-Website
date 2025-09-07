<%@ Page Title="" Language="C#" MasterPageFile="~/layout.Master" AutoEventWireup="true" CodeBehind="Notifications.aspx.cs" Inherits="OnlineFoodOrdering.Notifications" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Notification Actions Styling */
.mark-all-read {
    text-align: right;
    margin-bottom: 20px;
}

.btn-mark-all {
        text-decoration: none;
    background-color: var(--primary);
    color: white;
    padding: 8px 16px;
    border-radius: 20px;
    border: none;
    font-weight: 500;
    transition: all 0.3s ease;
    display: inline-flex;
    align-items: center;
    gap: 8px;
}

.btn-mark-all:hover {
    background-color: var(--primary-light);
    transform: translateY(-2px);
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
}

.notification-actions {
    margin-top: 10px;
    display: flex;
    justify-content: flex-end;
}

.btn-mark-single {
    background-color: transparent;
    color: var(--primary);
    padding: 4px 12px;
    border-radius: 15px;
    border: 1px solid var(--primary);
    font-size: 13px;
    transition: all 0.3s ease;
    display: inline-flex;
    align-items: center;
    gap: 5px;
}

.btn-mark-single:hover {
    background-color: var(--primary);
    color: white;
    transform: translateY(-1px);
}

/* Icon styling */
.notification-actions i {
    font-size: 12px;
}

/* Responsive adjustments */
@media (max-width: 768px) {
    .mark-all-read {
        text-align: center;
    }
    
    .btn-mark-all {
        width: 100%;
        justify-content: center;
        padding: 10px 16px;
    }
    
    .notification-actions {
        justify-content: center;
    }
}
        .notifications-container {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .notification-header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .notification-list {
            list-style: none;
            padding: 0;
        }
        
        .notification-item {
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            padding: 15px 20px;
            margin-bottom: 15px;
            transition: all 0.3s ease;
            border-left: 4px solid var(--primary);
        }
        
        .notification-item.unread {
            background-color: #f8f9fa;
            border-left: 4px solid var(--secondary);
        }
        
        .notification-item:hover {
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        
        .notification-message {
            font-size: 16px;
            margin-bottom: 5px;
        }
        
        .notification-date {
            font-size: 14px;
            color: #6c757d;
        }
        
        .mark-all-read {
            text-align: right;
            margin-bottom: 20px;
        }
        
        .no-notifications {
            text-align: center;
            padding: 40px;
            background-color: #f8f9fa;
            border-radius: 8px;
            color: #6c757d;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="notifications-container">
        <div class="notification-header">
            <h1>Your Notifications</h1>
            <p>Stay updated with your order status and promotions</p>
        </div>
        
        <div class="mark-all-read">
    <asp:LinkButton ID="btnMarkAllRead" runat="server" Text="Mark All as Read" 
        CssClass="btn-mark-all" OnClick="btnMarkAllRead_Click">
        <i class="fas fa-check-double"></i> Mark All as Read
    </asp:LinkButton>
</div>
        
        <asp:Panel ID="pnlNoNotifications" runat="server" CssClass="no-notifications" Visible="false">
            <i class="fas fa-bell-slash fa-3x mb-3"></i>
            <h3>No notifications yet</h3>
            <p>You don't have any notifications at this time.</p>
        </asp:Panel>
        
        <ul class="notification-list">
            <asp:Repeater ID="rptNotifications" runat="server" OnItemCommand="rptNotifications_ItemCommand">
                <ItemTemplate>
                    <li class='notification-item <%# Eval("IsRead").ToString() == "False" ? "unread" : "" %>'>
                        <div class="notification-message">
                            <%# Eval("Message") %>
                        </div>
                        <div class="notification-date">
                            <i class="far fa-clock"></i> <%# Eval("NotificationDate", "{0:MMMM dd, yyyy hh:mm tt}") %>
                        </div>
                        <div class="notification-actions">
                            <asp:LinkButton ID="lnkMarkRead" runat="server" 
                                CommandName="MarkRead" 
                                CommandArgument='<%# Eval("NotificationID") %>'
                                Visible='<%# Eval("IsRead").ToString() == "False" %>'
                                CssClass="btn btn-sm btn-outline-primary">
                                <i class="fas fa-check"></i> Mark as read
                            </asp:LinkButton>
                        </div>
                    </li>
                </ItemTemplate>
            </asp:Repeater>
        </ul>
        
        <div class="text-center mt-4">
            <asp:Button ID="btnLoadMore" runat="server" Text="Load More" 
                CssClass="btn btn-outline-secondary" OnClick="btnLoadMore_Click" Visible="false" />
        </div>
    </div>
</asp:Content>