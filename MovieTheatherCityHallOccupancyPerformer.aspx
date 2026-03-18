<%@ Page Title="Occupancy Performer" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MovieTheatherCityHallOccupancyPerformer.aspx.cs" Inherits="Kumari_Cinema.MovieTheatherCityHallOccupancyPerformer" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4 mt-3">
        <div class="col-12">
            <h2 class="fw-bold" style="color: var(--primary);">Top Occupancy Rankings</h2>
            <p class="text-muted">Analyze the top 3 best-performing screenings per movie based on paid ticket occupancy.</p>
        </div>
    </div>

    <!-- Filter Card -->
    <div class="card dash-card mb-4">
        <div class="card-header" style="background-color: var(--secondary); color: white;">
            Select Movie for Analysis
        </div>
        <div class="card-body">
            <div class="row align-items-center">
                <div class="col-md-6">
                    <label class="form-label fw-bold small text-muted">CHOOSE MOVIE</label>
                    <asp:DropDownList ID="DropDownList1" runat="server"
                        DataSourceID="SqlDataSource1"
                        DataTextField="MOVIE_TITLE"
                        DataValueField="MOVIE_ID"
                        AutoPostBack="True"
                        CssClass="form-select">
                    </asp:DropDownList>
                </div>
            </div>
        </div>
    </div>

    <!-- Results Card -->
    <div class="card dash-card mb-5">
        <div class="card-header">
            Top 3 Performing Showtimes
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    DataSourceID="SqlDataSource2"
                    CssClass="table table-hover table-custom align-middle"
                    GridLines="None"
                    BorderStyle="None">
                    <Columns>
                        <asp:BoundField DataField="MOVIE_TITLE" HeaderText="Movie" />
                        <asp:BoundField DataField="THEATRE_NAME" HeaderText="Theater" />
                        <asp:BoundField DataField="THEATRE_CITY" HeaderText="City" />
                        <asp:BoundField DataField="HALL_NUMBER" HeaderText="Hall No." />
                        <asp:BoundField DataField="SHOW_DATE" HeaderText="Show Date" DataFormatString="{0:dd-MM-yyyy}" HtmlEncode="false" />
                        <asp:BoundField DataField="SHOW_TIME" HeaderText="Time" />
                        <asp:BoundField DataField="HALL_CAPACITY" HeaderText="Capacity" />
                        <asp:BoundField DataField="PAID_TICKETS" HeaderText="Tickets Sold" />
                        <asp:BoundField DataField="OCCUPANCY_PERCENTAGE" HeaderText="Occupancy (%)" ItemStyle-Font-Bold="true" ItemStyle-ForeColor="#384959" />
                    </Columns>
                    <EmptyDataTemplate>
                        <div class="text-center text-muted py-4">No occupancy data available for this movie yet.</div>
                    </EmptyDataTemplate>
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- Data Sources -->
    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT MOVIE_ID, MOVIE_TITLE FROM MOVIE ORDER BY MOVIE_TITLE">
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSource2" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT THEATRE_ID, THEATRE_NAME, THEATRE_CITY, HALL_ID, HALL_NUMBER, HALL_CAPACITY, SHOW_ID, MOVIE_TITLE, SHOW_DATE, SHOW_TIME, PAID_TICKETS, OCCUPANCY_PERCENTAGE FROM (SELECT t.THEATRE_ID, t.THEATRE_NAME, t.THEATRE_CITY, h.HALL_ID, h.HALL_NUMBER, h.HALL_CAPACITY, s.SHOW_ID, m.MOVIE_TITLE, s.SHOW_DATE, s.SHOW_TIME, COUNT(tk.TICKET_ID) AS PAID_TICKETS, ROUND((COUNT(tk.TICKET_ID) * 100.0) / h.HALL_CAPACITY, 2) AS OCCUPANCY_PERCENTAGE, ROW_NUMBER() OVER (ORDER BY (COUNT(tk.TICKET_ID) * 100.0) / h.HALL_CAPACITY DESC) AS RN FROM &quot;SHOW&quot; s JOIN HALL h ON s.HALL_ID = h.HALL_ID JOIN THEATRE t ON h.THEATRE_ID = t.THEATRE_ID JOIN MOVIE m ON s.MOVIE_ID = m.MOVIE_ID JOIN BOOKING b ON s.SHOW_ID = b.SHOW_ID JOIN TICKET tk ON b.BOOKING_ID = tk.BOOKING_ID WHERE s.MOVIE_ID = :MOVIE_ID AND tk.TICKET_STATUS = 'Paid' GROUP BY t.THEATRE_ID, t.THEATRE_NAME, t.THEATRE_CITY, h.HALL_ID, h.HALL_NUMBER, h.HALL_CAPACITY, s.SHOW_ID, m.MOVIE_TITLE, s.SHOW_DATE, s.SHOW_TIME) WHERE RN <= 3 ORDER BY OCCUPANCY_PERCENTAGE DESC">
        <SelectParameters>
            <asp:ControlParameter ControlID="DropDownList1" Name="MOVIE_ID" PropertyName="SelectedValue" Type="String" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>