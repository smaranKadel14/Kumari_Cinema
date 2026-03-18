<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TicketDetails.aspx.cs" Inherits="Kumari_Cinema.TicketDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Ticket Details</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Ticket Details</h2>

            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="TICKET_ID"
                DataSourceID="SqlDataSource1">
                <Columns>
                    <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                    <asp:BoundField DataField="TICKET_ID" HeaderText="TICKET_ID" ReadOnly="True" SortExpression="TICKET_ID" />
                    <asp:BoundField DataField="TICKET_STATUS" HeaderText="TICKET_STATUS" SortExpression="TICKET_STATUS" />
                    <asp:BoundField DataField="BOOKING_ID" HeaderText="BOOKING_ID" SortExpression="BOOKING_ID" />
                    <asp:BoundField DataField="SEAT_NUMBER" HeaderText="SEAT_NUMBER" SortExpression="SEAT_NUMBER" />
                    <asp:BoundField DataField="FINAL_TICKET_PRICE" HeaderText="FINAL_TICKET_PRICE" SortExpression="FINAL_TICKET_PRICE" />
                </Columns>
            </asp:GridView>

            <br />

            <asp:FormView ID="FormView1" runat="server"
                DataKeyNames="TICKET_ID"
                DataSourceID="SqlDataSource1"
                DefaultMode="Insert">
                <InsertItemTemplate>
                    TICKET_ID:
                    <asp:TextBox ID="TICKET_IDTextBox" runat="server" Text='<%# Bind("TICKET_ID") %>' />
                    <br />

                    TICKET_STATUS:
                    <asp:TextBox ID="TICKET_STATUSTextBox" runat="server" Text='<%# Bind("TICKET_STATUS") %>' />
                    <br />

                    BOOKING_ID:
                    <asp:DropDownList ID="DropDownList1" runat="server"
                        DataSourceID="SqlDataSource2"
                        DataTextField="BOOKING_ID"
                        DataValueField="BOOKING_ID"
                        SelectedValue='<%# Bind("BOOKING_ID") %>'>
                    </asp:DropDownList>
                    <br />

                    SEAT_NUMBER:
                    <asp:TextBox ID="SEAT_NUMBERTextBox" runat="server" Text='<%# Bind("SEAT_NUMBER") %>' />
                    <br />

                    FINAL_TICKET_PRICE:
                    <asp:TextBox ID="FINAL_TICKET_PRICETextBox" runat="server" Text='<%# Bind("FINAL_TICKET_PRICE") %>' />
                    <br />

                    <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" />
                    &nbsp;
                    <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
                </InsertItemTemplate>

                <ItemTemplate>
                    <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="Insert" />
                </ItemTemplate>
            </asp:FormView>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT * FROM &quot;TICKET&quot;"
                InsertCommand="INSERT INTO &quot;TICKET&quot; (&quot;TICKET_ID&quot;, &quot;TICKET_STATUS&quot;, &quot;BOOKING_ID&quot;, &quot;SEAT_NUMBER&quot;, &quot;FINAL_TICKET_PRICE&quot;) VALUES (:TICKET_ID, :TICKET_STATUS, :BOOKING_ID, :SEAT_NUMBER, :FINAL_TICKET_PRICE)"
                UpdateCommand="UPDATE &quot;TICKET&quot; SET &quot;TICKET_STATUS&quot; = :TICKET_STATUS, &quot;BOOKING_ID&quot; = :BOOKING_ID, &quot;SEAT_NUMBER&quot; = :SEAT_NUMBER, &quot;FINAL_TICKET_PRICE&quot; = :FINAL_TICKET_PRICE WHERE &quot;TICKET_ID&quot; = :TICKET_ID"
                DeleteCommand="DELETE FROM &quot;TICKET&quot; WHERE &quot;TICKET_ID&quot; = :TICKET_ID">
                <DeleteParameters>
                    <asp:Parameter Name="TICKET_ID" Type="String" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="TICKET_ID" Type="String" />
                    <asp:Parameter Name="TICKET_STATUS" Type="String" />
                    <asp:Parameter Name="BOOKING_ID" Type="String" />
                    <asp:Parameter Name="SEAT_NUMBER" Type="String" />
                    <asp:Parameter Name="FINAL_TICKET_PRICE" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="TICKET_STATUS" Type="String" />
                    <asp:Parameter Name="BOOKING_ID" Type="String" />
                    <asp:Parameter Name="SEAT_NUMBER" Type="String" />
                    <asp:Parameter Name="FINAL_TICKET_PRICE" Type="String" />
                    <asp:Parameter Name="TICKET_ID" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSource2" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT &quot;BOOKING_ID&quot; FROM &quot;BOOKING&quot;">
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>