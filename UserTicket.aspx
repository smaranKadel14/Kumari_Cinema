<%@ Page Title="User Tickets" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserTicket.aspx.cs" Inherits="Kumari_Cinema.UserTicket" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4 mt-3">
        <div class="col-12">
            <h2 class="fw-bold" style="color: var(--primary);">User Ticket Records</h2>
            <p class="text-muted">Review booking and ticket history for specific users.</p>
        </div>
    </div>

    <!-- Filter Card -->
    <div class="card dash-card mb-4">
        <div class="card-header" style="background-color: var(--secondary); color: white;">
            Select User
        </div>
        <div class="card-body">
            <div class="row align-items-center">
                <div class="col-md-4">
                    <label class="form-label fw-bold small text-muted">CHOOSE USER</label>
                    <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="USERNAME" DataValueField="USER_ID" CssClass="form-select">
                    </asp:DropDownList>
                </div>
            </div>
        </div>
    </div>

    <!-- User Details Layout -->
    <div class="row g-4 mb-5">
        <div class="col-md-4">
            <div class="card dash-card h-100">
                <div class="card-header">
                    User Profile
                </div>
                <div class="card-body">
                    <asp:DetailsView ID="DetailsView1" runat="server" AutoGenerateRows="False" DataKeyNames="USER_ID" DataSourceID="SqlDataSource2" CssClass="table table-borderless table-sm">
                        <Fields>
                            <asp:BoundField DataField="USER_ID" HeaderText="ID:" ReadOnly="True" SortExpression="USER_ID" HeaderStyle-CssClass="fw-bold text-muted w-25" />
                            <asp:BoundField DataField="USERNAME" HeaderText="Name:" SortExpression="USERNAME" HeaderStyle-CssClass="fw-bold text-muted" />
                            <asp:BoundField DataField="USER_ADDRESS" HeaderText="Address:" SortExpression="USER_ADDRESS" HeaderStyle-CssClass="fw-bold text-muted" />
                            <asp:BoundField DataField="USER_EMAIL" HeaderText="Email:" SortExpression="USER_EMAIL" HeaderStyle-CssClass="fw-bold text-muted" />
                            <asp:BoundField DataField="USER_PHONE" HeaderText="Phone:" SortExpression="USER_PHONE" HeaderStyle-CssClass="fw-bold text-muted" />
                        </Fields>
                    </asp:DetailsView>
                </div>
            </div>
        </div>

        <div class="col-md-8">
            <div class="card dash-card h-100">
                <div class="card-header">
                    Ticket History
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="TICKET_ID,BOOKING_ID,SHOW_ID" DataSourceID="SqlDataSource3" CssClass="table table-hover table-custom align-middle" GridLines="None" BorderStyle="None">
                            <Columns>
                                <asp:BoundField DataField="TICKET_ID" HeaderText="Ticket ID" ReadOnly="True" SortExpression="TICKET_ID" />
                                <asp:BoundField DataField="TICKET_STATUS" HeaderText="Status" SortExpression="TICKET_STATUS" />
                                <asp:BoundField DataField="BOOKING_ID" HeaderText="Booking" ReadOnly="True" SortExpression="BOOKING_ID" />
                                <asp:BoundField DataField="BOOKING_DATE" HeaderText="Book Date" SortExpression="BOOKING_DATE" DataFormatString="{0:dd-MM-yyyy}" HtmlEncode="false" />
                                <asp:BoundField DataField="MOVIE_TITLE" HeaderText="Movie" SortExpression="MOVIE_TITLE" />
                                <asp:BoundField DataField="SHOW_DATE" HeaderText="Show Date" SortExpression="SHOW_DATE" DataFormatString="{0:dd-MM-yyyy}" HtmlEncode="false" />
                                <asp:BoundField DataField="SHOW_TIME" HeaderText="Time" SortExpression="SHOW_TIME" />
                                <asp:BoundField DataField="TICKET_PRICE" HeaderText="Base Price" SortExpression="TICKET_PRICE" />
                            </Columns>
                            <EmptyDataTemplate>
                                <div class="text-center text-muted py-3">No tickets found for this user in the last 6 months.</div>
                            </EmptyDataTemplate>
                        </asp:GridView>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Data Sources -->
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT USER_ID, USERNAME FROM &quot;User&quot; ORDER BY USERNAME"></asp:SqlDataSource>
    
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT USER_ID, USERNAME, USER_ADDRESS, USER_EMAIL, USER_PHONE FROM &quot;User&quot; WHERE USER_ID = :USER_ID">
        <SelectParameters>
            <asp:ControlParameter ControlID="DropDownList1" DefaultValue="" Name="USER_ID" PropertyName="SelectedValue" />
        </SelectParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT t.TICKET_ID, t.TICKET_STATUS, b.BOOKING_ID, b.BOOKING_DATE, s.SHOW_ID, s.MOVIE_ID, m.MOVIE_TITLE, s.SHOW_DATE, s.SHOW_TIME, s.TICKET_PRICE FROM &quot;User&quot; u JOIN Booking b ON u.USER_ID = b.USER_ID JOIN Ticket t ON b.BOOKING_ID = t.BOOKING_ID JOIN Show s ON b.SHOW_ID = s.SHOW_ID JOIN Movie m ON s.MOVIE_ID = m.MOVIE_ID WHERE u.USER_ID = :USER_ID AND b.BOOKING_DATE &gt;= ADD_MONTHS(SYSDATE, -6) ORDER BY b.BOOKING_DATE DESC">
        <SelectParameters>
            <asp:ControlParameter ControlID="DropDownList1" Name="USER_ID" PropertyName="SelectedValue" />
        </SelectParameters>
    </asp:SqlDataSource>
</asp:Content>
