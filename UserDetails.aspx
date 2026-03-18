<%@ Page Title="User Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserDetails.aspx.cs" Inherits="Kumari_Cinema.UserDetails" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4 mt-3">
        <div class="col-12">
            <h2 class="fw-bold" style="color: var(--primary);">User Directory</h2>
            <p class="text-muted">Manage all registered users in the system.</p>
        </div>
    </div>

    <!-- Data Grid Card -->
    <div class="card dash-card mb-5">
        <div class="card-header">
            User Records
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="USER_ID"
                    DataSourceID="SqlDataSource1"
                    CssClass="table table-hover table-custom align-middle"
                    GridLines="None"
                    BorderStyle="None">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ControlStyle-CssClass="btn btn-sm btn-outline-secondary me-1" />
                        <asp:BoundField DataField="USER_ID" HeaderText="User ID" ReadOnly="True" SortExpression="USER_ID" />
                        <asp:BoundField DataField="USERNAME" HeaderText="Name" SortExpression="USERNAME" />
                        <asp:BoundField DataField="USER_ADDRESS" HeaderText="Address" SortExpression="USER_ADDRESS" />
                        <asp:BoundField DataField="USER_EMAIL" HeaderText="Email" SortExpression="USER_EMAIL" />
                        <asp:BoundField DataField="USER_PHONE" HeaderText="Phone" SortExpression="USER_PHONE" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- Add New Card -->
    <div class="card dash-card">
        <div class="card-header">
            Add New User
        </div>
        <div class="card-body">
            <asp:FormView ID="FormView1" runat="server"
                DataKeyNames="USER_ID"
                DataSourceID="SqlDataSource1"
                DefaultMode="Insert"
                RenderOuterTable="false">
                <InsertItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label fw-bold small text-muted">USER ID</label>
                            <asp:TextBox ID="USER_IDTextBox" runat="server" Text='<%# Bind("USER_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-bold small text-muted">NAME</label>
                            <asp:TextBox ID="USERNAMETextBox" runat="server" Text='<%# Bind("USERNAME") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold small text-muted">ADDRESS</label>
                            <asp:TextBox ID="USER_ADDRESSTextBox" runat="server" Text='<%# Bind("USER_ADDRESS") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold small text-muted">EMAIL</label>
                            <asp:TextBox ID="USER_EMAILTextBox" runat="server" Text='<%# Bind("USER_EMAIL") %>' CssClass="form-control" TextMode="Email" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold small text-muted">PHONE</label>
                            <asp:TextBox ID="USER_PHONETextBox" runat="server" Text='<%# Bind("USER_PHONE") %>' CssClass="form-control" />
                        </div>
                        <div class="col-12 mt-4">
                            <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Add User" CssClass="btn btn-custom px-4" />
                            <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-outline-secondary ms-2" />
                        </div>
                    </div>
                </InsertItemTemplate>
                <ItemTemplate>
                    <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="Add User" CssClass="btn btn-custom" />
                </ItemTemplate>
            </asp:FormView>
        </div>
    </div>

    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT &quot;USER_ID&quot;, &quot;USERNAME&quot;, &quot;USER_ADDRESS&quot;, &quot;USER_EMAIL&quot;, &quot;USER_PHONE&quot; FROM &quot;User&quot;"
        InsertCommand="INSERT INTO &quot;User&quot; (&quot;USER_ID&quot;, &quot;USERNAME&quot;, &quot;USER_ADDRESS&quot;, &quot;USER_EMAIL&quot;, &quot;USER_PHONE&quot;) VALUES (:USER_ID, :USERNAME, :USER_ADDRESS, :USER_EMAIL, :USER_PHONE)"
        UpdateCommand="UPDATE &quot;User&quot; SET &quot;USERNAME&quot; = :USERNAME, &quot;USER_ADDRESS&quot; = :USER_ADDRESS, &quot;USER_EMAIL&quot; = :USER_EMAIL, &quot;USER_PHONE&quot; = :USER_PHONE WHERE &quot;USER_ID&quot; = :USER_ID"
        DeleteCommand="DELETE FROM &quot;User&quot; WHERE &quot;USER_ID&quot; = :USER_ID">
        <DeleteParameters>
            <asp:Parameter Name="USER_ID" Type="String" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="USER_ID" Type="String" />
            <asp:Parameter Name="USERNAME" Type="String" />
            <asp:Parameter Name="USER_ADDRESS" Type="String" />
            <asp:Parameter Name="USER_EMAIL" Type="String" />
            <asp:Parameter Name="USER_PHONE" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="USERNAME" Type="String" />
            <asp:Parameter Name="USER_ADDRESS" Type="String" />
            <asp:Parameter Name="USER_EMAIL" Type="String" />
            <asp:Parameter Name="USER_PHONE" Type="String" />
            <asp:Parameter Name="USER_ID" Type="String" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>