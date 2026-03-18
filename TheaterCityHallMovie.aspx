<%@ Page Title="Theater Movies" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TheaterCityHallMovie.aspx.cs" Inherits="Kumari_Cinema.TheaterCityHallMovie" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4 mt-3">
        <div class="col-12">
            <h2 class="fw-bold" style="color: var(--primary);">Hall Screenings</h2>
            <p class="text-muted">View scheduled movies and details for a specific theater hall.</p>
        </div>
    </div>

    <!-- Filter Card -->
    <div class="card dash-card mb-4">
        <div class="card-header" style="background-color: var(--secondary); color: white;">
            Select Hall
        </div>
        <div class="card-body">
            <div class="row align-items-center">
                <div class="col-md-4">
                    <label class="form-label fw-bold small text-muted">CHOOSE HALL</label>
                    <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="HALL_ID" DataValueField="HALL_ID" CssClass="form-select">
                    </asp:DropDownList>
                </div>
            </div>
        </div>
    </div>

    <!-- Details View Layout -->
    <div class="row g-4 mb-5">
        <div class="col-md-4">
            <div class="card dash-card h-100">
                <div class="card-header">
                    Hall Information
                </div>
                <div class="card-body">
                    <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" DataKeyNames="HALL_ID,THEATRE_ID" DataSourceID="SqlDataSource2" CssClass="table table-borderless table-sm">
                        <Fields>
                            <asp:BoundField DataField="HALL_ID" HeaderText="Hall ID:" ReadOnly="True" SortExpression="HALL_ID" HeaderStyle-CssClass="fw-bold text-muted w-50" />
                            <asp:BoundField DataField="HALL_NUMBER" HeaderText="Number:" SortExpression="HALL_NUMBER" HeaderStyle-CssClass="fw-bold text-muted" />
                            <asp:BoundField DataField="HALL_CAPACITY" HeaderText="Capacity:" SortExpression="HALL_CAPACITY" HeaderStyle-CssClass="fw-bold text-muted" />
                            <asp:BoundField DataField="THEATRE_NAME" HeaderText="Theater:" SortExpression="THEATRE_NAME" HeaderStyle-CssClass="fw-bold text-muted" />
                            <asp:BoundField DataField="THEATRE_CITY" HeaderText="City:" SortExpression="THEATRE_CITY" HeaderStyle-CssClass="fw-bold text-muted" />
                        </Fields>
                    </asp:DetailsView>
                </div>
            </div>
        </div>

        <div class="col-md-8">
            <div class="card dash-card h-100">
                <div class="card-header">
                    Scheduled Movies
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="SHOW_ID" DataSourceID="SqlDataSource3" CssClass="table table-hover table-custom align-middle" GridLines="None" BorderStyle="None">
                            <Columns>
                                <asp:BoundField DataField="SHOW_ID" HeaderText="Show ID" ReadOnly="True" SortExpression="SHOW_ID" />
                                <asp:BoundField DataField="MOVIE_TITLE" HeaderText="Movie Title" SortExpression="MOVIE_TITLE" />
                                <asp:BoundField DataField="SHOW_DATE" DataFormatString="{0:dd-MM-yyyy}" HeaderText="Date" HtmlEncode="False" SortExpression="SHOW_DATE" />
                                <asp:BoundField DataField="SHOW_TIME" HeaderText="Time" SortExpression="SHOW_TIME" />
                                <asp:BoundField DataField="TICKET_PRICE" HeaderText="Base Price" SortExpression="TICKET_PRICE" />
                                <asp:BoundField DataField="HOLIDAY_SURCHARGE" HeaderText="Holiday Sur." SortExpression="HOLIDAY_SURCHARGE" />
                                <asp:BoundField DataField="NEW_RELEASE_SURCHARGE" HeaderText="New Rel Sur." SortExpression="NEW_RELEASE_SURCHARGE" />
                            </Columns>
                            <EmptyDataTemplate>
                                <div class="text-center text-muted py-3">No movies scheduled for this hall right now.</div>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Data Sources -->
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT HALL_ID, HALL_NUMBER FROM HALL ORDER BY HALL_ID"></asp:SqlDataSource>
    
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT h.HALL_ID, h.HALL_NUMBER, h.HALL_CAPACITY, t.THEATRE_ID, t.THEATRE_NAME, t.THEATRE_CITY FROM HALL h JOIN THEATRE t ON h.THEATRE_ID = t.THEATRE_ID WHERE h.HALL_ID = :HALL_ID">
        <SelectParameters>
            <asp:ControlParameter ControlID="DropDownList1" Name="HALL_ID" PropertyName="SelectedValue" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT s.SHOW_ID, m.MOVIE_TITLE, s.SHOW_DATE, s.SHOW_TIME, s.TICKET_PRICE, s.HOLIDAY_SURCHARGE, s.NEW_RELEASE_SURCHARGE FROM Show s JOIN Movie m ON s.MOVIE_ID = m.MOVIE_ID WHERE s.HALL_ID = :HALL_ID ORDER BY s.SHOW_DATE, s.SHOW_TIME">
        <SelectParameters>
            <asp:ControlParameter ControlID="DropDownList1" Name="HALL_ID" PropertyName="SelectedValue" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
