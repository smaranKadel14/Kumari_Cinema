<%@ Page Title="Ticket Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TicketDetails.aspx.cs" Inherits="Kumari_Cinema.TicketDetails" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4 mt-3">
        <div class="col-12">
            <h2 class="fw-bold" style="color: var(--primary);">Ticket Management</h2>
            <p class="text-muted">Oversee ticket pricing, availability, and overall booking statuses.</p>
        </div>
    </div>

    <!-- Data Grid Card -->
    <div class="card dash-card mb-5">
        <div class="card-header">
            Issued Tickets
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="TICKET_ID"
                    DataSourceID="SqlDataSource1"
                    CssClass="table table-hover table-custom align-middle"
                    GridLines="None"
                    BorderStyle="None">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ControlStyle-CssClass="btn btn-sm btn-outline-secondary me-1" />
                        <asp:BoundField DataField="TICKET_ID" HeaderText="Ticket ID" ReadOnly="True" SortExpression="TICKET_ID" />
                        <asp:BoundField DataField="TICKET_STATUS" HeaderText="Status" SortExpression="TICKET_STATUS" />
                        <asp:BoundField DataField="BOOKING_ID" HeaderText="Booking ID" SortExpression="BOOKING_ID" />
                        <asp:BoundField DataField="SEAT_NUMBER" HeaderText="Seat Number" SortExpression="SEAT_NUMBER" />
                        <asp:BoundField DataField="FINAL_TICKET_PRICE" HeaderText="Final Price" SortExpression="FINAL_TICKET_PRICE" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- Add New Card -->
    <div class="card dash-card">
        <div class="card-header">
            Issue New Ticket
        </div>
        <div class="card-body">
            <asp:FormView ID="FormView1" runat="server"
                DataKeyNames="TICKET_ID"
                DataSourceID="SqlDataSource1"
                DefaultMode="Insert"
                RenderOuterTable="false">
                <InsertItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-4">
                            <label class="form-label fw-bold small text-muted">TICKET ID</label>
                            <asp:TextBox ID="TICKET_IDTextBox" runat="server" Text='<%# Bind("TICKET_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold small text-muted">STATUS</label>
                            <asp:TextBox ID="TICKET_STATUSTextBox" runat="server" Text='<%# Bind("TICKET_STATUS") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-4">
                            <label class="form-label fw-bold small text-muted">BOOKING ID</label>
                            <asp:DropDownList ID="DropDownList1" runat="server"
                                DataSourceID="SqlDataSource2"
                                DataTextField="BOOKING_ID"
                                DataValueField="BOOKING_ID"
                                SelectedValue='<%# Bind("BOOKING_ID") %>'
                                CssClass="form-select">
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-bold small text-muted">SEAT NUMBER</label>
                            <asp:TextBox ID="SEAT_NUMBERTextBox" runat="server" Text='<%# Bind("SEAT_NUMBER") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-bold small text-muted">FINAL PRICE</label>
                            <asp:TextBox ID="FINAL_TICKET_PRICETextBox" runat="server" Text='<%# Bind("FINAL_TICKET_PRICE") %>' CssClass="form-control" />
                        </div>
                        <div class="col-12 mt-4">
                            <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Issue Ticket" CssClass="btn btn-custom px-4" />
                            <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-outline-secondary ms-2" />
                        </div>
                    </div>
                </InsertItemTemplate>
                <ItemTemplate>
                    <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="Issue Ticket" CssClass="btn btn-custom" />
                </ItemTemplate>
            </asp:FormView>
        </div>
    </div>

    <!-- Data Sources -->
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
</asp:Content>