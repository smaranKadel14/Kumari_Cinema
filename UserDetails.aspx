<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserDetails.aspx.cs" Inherits="Kumari_Cinema.UserDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Details</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>User Details</h2>
        </div>

        <asp:GridView ID="GridView1" runat="server"
            AutoGenerateColumns="False"
            DataKeyNames="USER_ID"
            DataSourceID="SqlDataSource1">
            <Columns>
                <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                <asp:BoundField DataField="USER_ID" HeaderText="USER_ID" ReadOnly="True" SortExpression="USER_ID" />
                <asp:BoundField DataField="USERNAME" HeaderText="USERNAME" SortExpression="USERNAME" />
                <asp:BoundField DataField="USER_ADDRESS" HeaderText="USER_ADDRESS" SortExpression="USER_ADDRESS" />
                <asp:BoundField DataField="USER_EMAIL" HeaderText="USER_EMAIL" SortExpression="USER_EMAIL" />
                <asp:BoundField DataField="USER_PHONE" HeaderText="USER_PHONE" SortExpression="USER_PHONE" />
            </Columns>
        </asp:GridView>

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

        <asp:FormView ID="FormView1" runat="server"
            DataKeyNames="USER_ID"
            DataSourceID="SqlDataSource1"
            DefaultMode="Insert">
            <InsertItemTemplate>
                USER_ID:
                <asp:TextBox ID="USER_IDTextBox" runat="server" Text='<%# Bind("USER_ID") %>' />
                <br />
                USERNAME:
                <asp:TextBox ID="USERNAMETextBox" runat="server" Text='<%# Bind("USERNAME") %>' />
                <br />
                USER_ADDRESS:
                <asp:TextBox ID="USER_ADDRESSTextBox" runat="server" Text='<%# Bind("USER_ADDRESS") %>' />
                <br />
                USER_EMAIL:
                <asp:TextBox ID="USER_EMAILTextBox" runat="server" Text='<%# Bind("USER_EMAIL") %>' />
                <br />
                USER_PHONE:
                <asp:TextBox ID="USER_PHONETextBox" runat="server" Text='<%# Bind("USER_PHONE") %>' />
                <br />
                <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" />
                &nbsp;
                <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
            </InsertItemTemplate>

            <ItemTemplate>
                <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="Insert" />
            </ItemTemplate>
        </asp:FormView>
    </form>
</body>
</html>