<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MovieTheatherCityHallOccupancyPerformer.aspx.cs" Inherits="Kumari_Cinema.MovieTheatherCityHallOccupancyPerformer" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Movie Theater City Hall Occupancy Performer</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Movie Theater City Hall Occupancy Performer</h2>

            Select Movie:
            <asp:DropDownList ID="DropDownList1" runat="server"
                DataSourceID="SqlDataSource1"
                DataTextField="MOVIE_TITLE"
                DataValueField="MOVIE_ID"
                AutoPostBack="True">
            </asp:DropDownList>

            <br /><br />

            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                DataSourceID="SqlDataSource2">
                <Columns>
                    <asp:BoundField DataField="THEATRE_ID" HeaderText="THEATRE_ID" />
                    <asp:BoundField DataField="THEATRE_NAME" HeaderText="THEATRE_NAME" />
                    <asp:BoundField DataField="THEATRE_CITY" HeaderText="THEATRE_CITY" />
                    <asp:BoundField DataField="HALL_ID" HeaderText="HALL_ID" />
                    <asp:BoundField DataField="HALL_NUMBER" HeaderText="HALL_NUMBER" />
                    <asp:BoundField DataField="HALL_CAPACITY" HeaderText="HALL_CAPACITY" />
                    <asp:BoundField DataField="SHOW_ID" HeaderText="SHOW_ID" />
                    <asp:BoundField DataField="MOVIE_TITLE" HeaderText="MOVIE_TITLE" />
                    <asp:BoundField DataField="SHOW_DATE" HeaderText="SHOW_DATE" DataFormatString="{0:dd-MM-yyyy}" HtmlEncode="false" />
                    <asp:BoundField DataField="SHOW_TIME" HeaderText="SHOW_TIME" />
                    <asp:BoundField DataField="PAID_TICKETS" HeaderText="PAID_TICKETS" />
                    <asp:BoundField DataField="OCCUPANCY_PERCENTAGE" HeaderText="OCCUPANCY_PERCENTAGE" />
                </Columns>
            </asp:GridView>

            <asp:SqlDataSource ID="SqlDataSource2" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT THEATRE_ID, THEATRE_NAME, THEATRE_CITY, HALL_ID, HALL_NUMBER, HALL_CAPACITY, SHOW_ID, MOVIE_TITLE, SHOW_DATE, SHOW_TIME, PAID_TICKETS, OCCUPANCY_PERCENTAGE FROM (SELECT t.THEATRE_ID, t.THEATRE_NAME, t.THEATRE_CITY, h.HALL_ID, h.HALL_NUMBER, h.HALL_CAPACITY, s.SHOW_ID, m.MOVIE_TITLE, s.SHOW_DATE, s.SHOW_TIME, COUNT(tk.TICKET_ID) AS PAID_TICKETS, ROUND((COUNT(tk.TICKET_ID) * 100.0) / h.HALL_CAPACITY, 2) AS OCCUPANCY_PERCENTAGE, ROW_NUMBER() OVER (ORDER BY (COUNT(tk.TICKET_ID) * 100.0) / h.HALL_CAPACITY DESC) AS RN FROM &quot;SHOW&quot; s JOIN HALL h ON s.HALL_ID = h.HALL_ID JOIN THEATRE t ON h.THEATRE_ID = t.THEATRE_ID JOIN MOVIE m ON s.MOVIE_ID = m.MOVIE_ID JOIN BOOKING b ON s.SHOW_ID = b.SHOW_ID JOIN TICKET tk ON b.BOOKING_ID = tk.BOOKING_ID WHERE s.MOVIE_ID = :MOVIE_ID AND tk.TICKET_STATUS = 'Paid' GROUP BY t.THEATRE_ID, t.THEATRE_NAME, t.THEATRE_CITY, h.HALL_ID, h.HALL_NUMBER, h.HALL_CAPACITY, s.SHOW_ID, m.MOVIE_TITLE, s.SHOW_DATE, s.SHOW_TIME) WHERE RN <= 3 ORDER BY OCCUPANCY_PERCENTAGE DESC">
                <SelectParameters>
                    <asp:ControlParameter ControlID="DropDownList1" Name="MOVIE_ID" PropertyName="SelectedValue" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT MOVIE_ID, MOVIE_TITLE FROM MOVIE ORDER BY MOVIE_TITLE">
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>