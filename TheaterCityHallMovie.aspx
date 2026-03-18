<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TheaterCityHallMovie.aspx.cs" Inherits="Kumari_Cinema.TheaterCityHallMovie" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            TheaterCityHall Movie Details</div>
        <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="HALL_ID" DataValueField="HALL_ID">
        </asp:DropDownList>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT HALL_ID, HALL_NUMBER FROM HALL ORDER BY HALL_ID"></asp:SqlDataSource>
        <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" DataKeyNames="HALL_ID,THEATRE_ID" DataSourceID="SqlDataSource2" Height="50px" Width="389px">
            <Fields>
                <asp:BoundField DataField="HALL_ID" HeaderText="HALL_ID" ReadOnly="True" SortExpression="HALL_ID" />
                <asp:BoundField DataField="HALL_NUMBER" HeaderText="HALL_NUMBER" SortExpression="HALL_NUMBER" />
                <asp:BoundField DataField="HALL_CAPACITY" HeaderText="HALL_CAPACITY" SortExpression="HALL_CAPACITY" />
                <asp:BoundField DataField="THEATRE_ID" HeaderText="THEATRE_ID" ReadOnly="True" SortExpression="THEATRE_ID" />
                <asp:BoundField DataField="THEATRE_NAME" HeaderText="THEATRE_NAME" SortExpression="THEATRE_NAME" />
                <asp:BoundField DataField="THEATRE_CITY" HeaderText="THEATRE_CITY" SortExpression="THEATRE_CITY" />
            </Fields>
        </asp:DetailsView>
        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT 
    h.HALL_ID,
    h.HALL_NUMBER,
    h.HALL_CAPACITY,
    t.THEATRE_ID,
    t.THEATRE_NAME,
    t.THEATRE_CITY
FROM HALL h
JOIN THEATRE t ON h.THEATRE_ID = t.THEATRE_ID
WHERE h.HALL_ID = :HALL_ID">
            <SelectParameters>
                <asp:ControlParameter ControlID="DropDownList1" Name="HALL_ID" PropertyName="SelectedValue" />
            </SelectParameters>
        </asp:SqlDataSource>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="SHOW_ID" DataSourceID="SqlDataSource3">
            <Columns>
                <asp:BoundField DataField="SHOW_ID" HeaderText="SHOW_ID" ReadOnly="True" SortExpression="SHOW_ID" />
                <asp:BoundField DataField="MOVIE_TITLE" HeaderText="MOVIE_TITLE" SortExpression="MOVIE_TITLE" />
                <asp:BoundField DataField="SHOW_DATE" DataFormatString="{0:dd-MM-yyyy}" HeaderText="SHOW_DATE" HtmlEncode="False" SortExpression="SHOW_DATE" />
                <asp:BoundField DataField="SHOW_TIME" HeaderText="SHOW_TIME" SortExpression="SHOW_TIME" />
                <asp:BoundField DataField="TICKET_PRICE" HeaderText="TICKET_PRICE" SortExpression="TICKET_PRICE" />
                <asp:BoundField DataField="HOLIDAY_SURCHARGE" HeaderText="HOLIDAY_SURCHARGE" SortExpression="HOLIDAY_SURCHARGE" />
                <asp:BoundField DataField="NEW_RELEASE_SURCHARGE" HeaderText="NEW_RELEASE_SURCHARGE" SortExpression="NEW_RELEASE_SURCHARGE" />
            </Columns>
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT 
    s.SHOW_ID,
    m.MOVIE_TITLE,
    s.SHOW_DATE,
    s.SHOW_TIME,
    s.TICKET_PRICE,
    s.HOLIDAY_SURCHARGE,
    s.NEW_RELEASE_SURCHARGE
FROM Show s
JOIN Movie m ON s.MOVIE_ID = m.MOVIE_ID
WHERE s.HALL_ID = :HALL_ID
ORDER BY s.SHOW_DATE, s.SHOW_TIME">
            <SelectParameters>
                <asp:ControlParameter ControlID="DropDownList1" Name="HALL_ID" PropertyName="SelectedValue" />
            </SelectParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>
