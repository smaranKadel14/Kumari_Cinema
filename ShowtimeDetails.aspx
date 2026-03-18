<%@ Page Title="Showtimes" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ShowtimeDetails.aspx.cs" Inherits="Kumari_Cinema.ShowtimeDetails" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4 mt-3">
        <div class="col-12">
            <h2 class="fw-bold" style="color: var(--primary);">Showtimes Management</h2>
            <p class="text-muted">Schedule movie screenings and allocate them to specific theater halls.</p>
        </div>
    </div>

    <!-- Data Grid Card -->
    <div class="card dash-card mb-5">
        <div class="card-header">
            Current Showtimes
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="SHOW_ID"
                    DataSourceID="SqlDataSource1"
                    CssClass="table table-hover table-custom align-middle"
                    GridLines="None"
                    BorderStyle="None">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ControlStyle-CssClass="btn btn-sm btn-outline-secondary me-1" />
                        <asp:BoundField DataField="SHOW_ID" HeaderText="Show ID" ReadOnly="True" SortExpression="SHOW_ID" />
                        <asp:BoundField DataField="SHOW_DATE" HeaderText="Date" SortExpression="SHOW_DATE" DataFormatString="{0:dd-MM-yyyy}" HtmlEncode="false" />
                        <asp:BoundField DataField="SHOW_TIME" HeaderText="Time" SortExpression="SHOW_TIME" />
                        <asp:BoundField DataField="TICKET_PRICE" HeaderText="Base Price" SortExpression="TICKET_PRICE" />
                        <asp:BoundField DataField="MOVIE_ID" HeaderText="Movie" SortExpression="MOVIE_ID" />
                        <asp:BoundField DataField="HALL_ID" HeaderText="Hall" SortExpression="HALL_ID" />
                        <asp:BoundField DataField="HOLIDAY_SURCHARGE" HeaderText="Holiday Sur." SortExpression="HOLIDAY_SURCHARGE" />
                        <asp:BoundField DataField="NEW_RELEASE_SURCHARGE" HeaderText="New Rel Sur." SortExpression="NEW_RELEASE_SURCHARGE" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- Add New Card -->
    <div class="card dash-card">
        <div class="card-header">
            Create New Showtime
        </div>
        <div class="card-body">
            <asp:FormView ID="FormView1" runat="server"
                DataKeyNames="SHOW_ID"
                DataSourceID="SqlDataSource1"
                DefaultMode="Insert"
                RenderOuterTable="false">
                <InsertItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-3">
                            <label class="form-label fw-bold small text-muted">SHOW ID</label>
                            <asp:TextBox ID="SHOW_IDTextBox" runat="server" Text='<%# Bind("SHOW_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label fw-bold small text-muted">DATE</label>
                            <asp:TextBox ID="SHOW_DATETextBox" runat="server" Text='<%# Bind("SHOW_DATE", "{0:dd-MM-yyyy}") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label fw-bold small text-muted">TIME</label>
                            <asp:TextBox ID="SHOW_TIMETextBox" runat="server" Text='<%# Bind("SHOW_TIME") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label fw-bold small text-muted">TICKET PRICE</label>
                            <asp:TextBox ID="TICKET_PRICETextBox" runat="server" Text='<%# Bind("TICKET_PRICE") %>' CssClass="form-control" />
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-bold small text-muted">MOVIE</label>
                            <asp:DropDownList ID="DropDownList2" runat="server"
                                DataSourceID="SqlDataSource2"
                                DataTextField="MOVIE_TITLE"
                                DataValueField="MOVIE_ID"
                                SelectedValue='<%# Bind("MOVIE_ID") %>'
                                CssClass="form-select">
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-bold small text-muted">HALL</label>
                            <asp:DropDownList ID="DropDownList1" runat="server"
                                DataSourceID="SqlDataSource3"
                                DataTextField="HALL_ID"
                                DataValueField="HALL_ID"
                                SelectedValue='<%# Bind("HALL_ID") %>'
                                CssClass="form-select">
                            </asp:DropDownList>
                        </div>

                        <div class="col-md-6">
                            <label class="form-label fw-bold small text-muted">HOLIDAY SURCHARGE</label>
                            <asp:TextBox ID="HOLIDAY_SURCHARGETextBox" runat="server" Text='<%# Bind("HOLIDAY_SURCHARGE") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-bold small text-muted">NEW RELEASE SURCHARGE</label>
                            <asp:TextBox ID="NEW_RELEASE_SURCHARGETextBox" runat="server" Text='<%# Bind("NEW_RELEASE_SURCHARGE") %>' CssClass="form-control" />
                        </div>

                        <div class="col-12 mt-4">
                            <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Add Showtime" CssClass="btn btn-custom px-4" />
                            <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-outline-secondary ms-2" />
                        </div>
                    </div>
                </InsertItemTemplate>
                <ItemTemplate>
                    <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="Add Showtime" CssClass="btn btn-custom" />
                </ItemTemplate>
            </asp:FormView>
        </div>
    </div>

    <!-- Data Sources -->
    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT * FROM &quot;SHOW&quot;"
        InsertCommand="INSERT INTO &quot;SHOW&quot; (&quot;SHOW_ID&quot;, &quot;SHOW_DATE&quot;, &quot;SHOW_TIME&quot;, &quot;TICKET_PRICE&quot;, &quot;MOVIE_ID&quot;, &quot;HALL_ID&quot;, &quot;HOLIDAY_SURCHARGE&quot;, &quot;NEW_RELEASE_SURCHARGE&quot;) VALUES (:SHOW_ID, :SHOW_DATE, :SHOW_TIME, :TICKET_PRICE, :MOVIE_ID, :HALL_ID, :HOLIDAY_SURCHARGE, :NEW_RELEASE_SURCHARGE)"
        UpdateCommand="UPDATE &quot;SHOW&quot; SET &quot;SHOW_DATE&quot; = :SHOW_DATE, &quot;SHOW_TIME&quot; = :SHOW_TIME, &quot;TICKET_PRICE&quot; = :TICKET_PRICE, &quot;MOVIE_ID&quot; = :MOVIE_ID, &quot;HALL_ID&quot; = :HALL_ID, &quot;HOLIDAY_SURCHARGE&quot; = :HOLIDAY_SURCHARGE, &quot;NEW_RELEASE_SURCHARGE&quot; = :NEW_RELEASE_SURCHARGE WHERE &quot;SHOW_ID&quot; = :SHOW_ID"
        DeleteCommand="DELETE FROM &quot;SHOW&quot; WHERE &quot;SHOW_ID&quot; = :SHOW_ID">
        <DeleteParameters>
            <asp:Parameter Name="SHOW_ID" Type="String" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="SHOW_ID" Type="String" />
            <asp:Parameter Name="SHOW_DATE" Type="DateTime" />
            <asp:Parameter Name="SHOW_TIME" Type="String" />
            <asp:Parameter Name="TICKET_PRICE" Type="String" />
            <asp:Parameter Name="MOVIE_ID" Type="String" />
            <asp:Parameter Name="HALL_ID" Type="String" />
            <asp:Parameter Name="HOLIDAY_SURCHARGE" Type="String" />
            <asp:Parameter Name="NEW_RELEASE_SURCHARGE" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="SHOW_DATE" Type="DateTime" />
            <asp:Parameter Name="SHOW_TIME" Type="String" />
            <asp:Parameter Name="TICKET_PRICE" Type="String" />
            <asp:Parameter Name="MOVIE_ID" Type="String" />
            <asp:Parameter Name="HALL_ID" Type="String" />
            <asp:Parameter Name="HOLIDAY_SURCHARGE" Type="String" />
            <asp:Parameter Name="NEW_RELEASE_SURCHARGE" Type="String" />
            <asp:Parameter Name="SHOW_ID" Type="String" />
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSource2" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT &quot;MOVIE_ID&quot;, &quot;MOVIE_TITLE&quot; FROM &quot;MOVIE&quot;">
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSource3" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT &quot;HALL_ID&quot; FROM &quot;HALL&quot;">
    </asp:SqlDataSource>
</asp:Content>