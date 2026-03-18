<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserTicket.aspx.cs" Inherits="Kumari_Cinema.UserTicket" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            User Ticket Details</div>
        <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="USERNAME" DataValueField="USER_ID">
        </asp:DropDownList>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT USER_ID, USERNAME FROM &quot;User&quot; ORDER BY USERNAME"></asp:SqlDataSource>
        <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" DataKeyNames="USER_ID" DataSourceID="SqlDataSource2" Height="50px" Width="125px">
            <Fields>
                <asp:BoundField DataField="USER_ID" HeaderText="USER_ID" ReadOnly="True" SortExpression="USER_ID" />
                <asp:BoundField DataField="USERNAME" HeaderText="USERNAME" SortExpression="USERNAME" />
                <asp:BoundField DataField="USER_ADDRESS" HeaderText="USER_ADDRESS" SortExpression="USER_ADDRESS" />
                <asp:BoundField DataField="USER_EMAIL" HeaderText="USER_EMAIL" SortExpression="USER_EMAIL" />
                <asp:BoundField DataField="USER_PHONE" HeaderText="USER_PHONE" SortExpression="USER_PHONE" />
            </Fields>
        </asp:DetailsView>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="TICKET_ID,BOOKING_ID,SHOW_ID" DataSourceID="SqlDataSource3">
            <Columns>
                <asp:BoundField DataField="TICKET_ID" HeaderText="TICKET_ID" ReadOnly="True" SortExpression="TICKET_ID" />
                <asp:BoundField DataField="TICKET_STATUS" HeaderText="TICKET_STATUS" SortExpression="TICKET_STATUS" />
                <asp:BoundField DataField="BOOKING_ID" HeaderText="BOOKING_ID" ReadOnly="True" SortExpression="BOOKING_ID" />
                <asp:BoundField DataField="BOOKING_DATE" HeaderText="BOOKING_DATE" SortExpression="BOOKING_DATE" DataFormatString="{0:dd-MM-yyyy}" HtmlEncode="false" />
                <asp:BoundField DataField="SHOW_ID" HeaderText="SHOW_ID" ReadOnly="True" SortExpression="SHOW_ID" />
                <asp:BoundField DataField="MOVIE_TITLE" HeaderText="MOVIE_TITLE" SortExpression="MOVIE_TITLE" />
                <asp:BoundField DataField="SHOW_DATE" HeaderText="SHOW_DATE" SortExpression="SHOW_DATE" DataFormatString="{0:dd-MM-yyyy}" HtmlEncode="false" />
                <asp:BoundField DataField="SHOW_TIME" HeaderText="SHOW_TIME" SortExpression="SHOW_TIME" />
                <asp:BoundField DataField="TICKET_PRICE" HeaderText="TICKET_PRICE" SortExpression="TICKET_PRICE" />
            </Columns>
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT 
    t.TICKET_ID,
    t.TICKET_STATUS,
    b.BOOKING_ID,
    b.BOOKING_DATE,
    s.SHOW_ID,
    s.MOVIE_ID,
    m.MOVIE_TITLE,
    s.SHOW_DATE,
    s.SHOW_TIME,
    s.TICKET_PRICE
FROM &quot;User&quot; u
JOIN Booking b ON u.USER_ID = b.USER_ID
JOIN Ticket t ON b.BOOKING_ID = t.BOOKING_ID
JOIN Show s ON b.SHOW_ID = s.SHOW_ID
JOIN Movie m ON s.MOVIE_ID = m.MOVIE_ID
WHERE u.USER_ID = :USER_ID
  AND b.BOOKING_DATE &gt;= ADD_MONTHS(SYSDATE, -6)
ORDER BY b.BOOKING_DATE DESC">
            <SelectParameters>
                <asp:ControlParameter ControlID="DropDownList1" Name="USER_ID" PropertyName="SelectedValue" />
            </SelectParameters>
        </asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT USER_ID, USERNAME, USER_ADDRESS, USER_EMAIL, USER_PHONE
FROM &quot;User&quot;
WHERE USER_ID = :USER_ID">
            <SelectParameters>
                <asp:ControlParameter ControlID="DropDownList1" DefaultValue="" Name="USER_ID" PropertyName="SelectedValue" />
            </SelectParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>
