<%@ Page Title="Theater & Hall Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TheaterCityHallDetails.aspx.cs" Inherits="Kumari_Cinema.TheaterCityHallDetails" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4 mt-3">
        <div class="col-12">
            <h2 class="fw-bold" style="color: var(--primary);">Theater & Halls</h2>
            <p class="text-muted">Manage theater locations, seating capacities, and hall details.</p>
        </div>
    </div>

    <!-- Data Grid Card -->
    <div class="card dash-card mb-5">
        <div class="card-header">
            Theater Halls Directory
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="HALL_ID"
                    DataSourceID="SqlDataSource1"
                    CssClass="table table-hover table-custom align-middle"
                    GridLines="None"
                    BorderStyle="None">
                    <Columns>
                        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" ControlStyle-CssClass="btn btn-sm btn-outline-secondary me-1" />
                        <asp:BoundField DataField="HALL_ID" HeaderText="Hall ID" ReadOnly="True" SortExpression="HALL_ID" />
                        <asp:BoundField DataField="HALL_NUMBER" HeaderText="Hall Number" SortExpression="HALL_NUMBER" />
                        <asp:BoundField DataField="HALL_CAPACITY" HeaderText="Capacity" SortExpression="HALL_CAPACITY" />
                        <asp:BoundField DataField="THEATRE_ID" HeaderText="Theater ID" SortExpression="THEATRE_ID" ReadOnly="True" />
                        <asp:BoundField DataField="THEATRE_NAME" HeaderText="Theater Name" SortExpression="THEATRE_NAME" ReadOnly="True" />
                        <asp:BoundField DataField="THEATRE_CITY" HeaderText="City" SortExpression="THEATRE_CITY" ReadOnly="True" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- Add New Card -->
    <div class="card dash-card">
        <div class="card-header">
            Add New Hall
        </div>
        <div class="card-body">
            <asp:FormView ID="FormView1" runat="server"
                DataSourceID="SqlDataSource1"
                DefaultMode="Insert"
                RenderOuterTable="false">
                <InsertItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label fw-bold small text-muted">HALL ID</label>
                            <asp:TextBox ID="HALL_IDTextBox" runat="server" Text='<%# Bind("HALL_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-bold small text-muted">THEATER</label>
                            <asp:DropDownList ID="DropDownList1" runat="server"
                                DataSourceID="SqlDataSource2"
                                DataTextField="THEATRE_NAME"
                                DataValueField="THEATRE_ID"
                                SelectedValue='<%# Bind("THEATRE_ID") %>'
                                CssClass="form-select">
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-bold small text-muted">HALL NUMBER</label>
                            <asp:TextBox ID="HALL_NUMBERTextBox" runat="server" Text='<%# Bind("HALL_NUMBER") %>' CssClass="form-control" TextMode="Number" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-bold small text-muted">CAPACITY</label>
                            <asp:TextBox ID="HALL_CAPACITYTextBox" runat="server" Text='<%# Bind("HALL_CAPACITY") %>' CssClass="form-control" TextMode="Number" />
                        </div>
                        <div class="col-12 mt-4">
                            <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Add Hall" CssClass="btn btn-custom px-4" />
                            <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-outline-secondary ms-2" />
                        </div>
                    </div>
                </InsertItemTemplate>
            </asp:FormView>
        </div>
    </div>

    <!-- Data Sources -->
    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT h.HALL_ID, h.HALL_NUMBER, h.HALL_CAPACITY, h.THEATRE_ID, t.THEATRE_NAME, t.THEATRE_CITY FROM HALL h JOIN THEATRE t ON h.THEATRE_ID = t.THEATRE_ID ORDER BY h.HALL_ID"
        InsertCommand="INSERT INTO HALL (HALL_ID, HALL_NUMBER, HALL_CAPACITY, THEATRE_ID) VALUES (:HALL_ID, :HALL_NUMBER, :HALL_CAPACITY, :THEATRE_ID)"
        UpdateCommand="UPDATE HALL SET HALL_NUMBER = :HALL_NUMBER, HALL_CAPACITY = :HALL_CAPACITY, THEATRE_ID = :THEATRE_ID WHERE HALL_ID = :HALL_ID"
        DeleteCommand="DELETE FROM HALL WHERE HALL_ID = :HALL_ID">
        <InsertParameters>
            <asp:Parameter Name="HALL_ID" Type="String" />
            <asp:Parameter Name="HALL_NUMBER" Type="Int32" />
            <asp:Parameter Name="HALL_CAPACITY" Type="Int32" />
            <asp:Parameter Name="THEATRE_ID" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="HALL_NUMBER" Type="Int32" />
            <asp:Parameter Name="HALL_CAPACITY" Type="Int32" />
            <asp:Parameter Name="THEATRE_ID" Type="String" />
            <asp:Parameter Name="HALL_ID" Type="String" />
        </UpdateParameters>
        <DeleteParameters>
            <asp:Parameter Name="HALL_ID" Type="String" />
        </DeleteParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSource2" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT THEATRE_ID, THEATRE_NAME FROM THEATRE ORDER BY THEATRE_NAME">
    </asp:SqlDataSource>
</asp:Content>