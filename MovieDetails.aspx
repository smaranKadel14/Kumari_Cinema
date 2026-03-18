<%@ Page Title="Movie Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MovieDetails.aspx.cs" Inherits="Kumari_Cinema.MovieDetails" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row mb-4 mt-3">
        <div class="col-12">
            <h2 class="fw-bold" style="color: var(--primary);">Movie Management</h2>
            <p class="text-muted">Manage the catalog of movies and add new titles.</p>
        </div>
    </div>

    <!-- Data Grid Card -->
    <div class="card dash-card mb-5">
        <div class="card-header">
            Movie Catalog
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="MOVIE_ID"
                    DataSourceID="SqlDataSource1"
                    CssClass="table table-hover table-custom align-middle"
                    GridLines="None"
                    BorderStyle="None">
                    <Columns>
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ControlStyle-CssClass="btn btn-sm btn-outline-secondary me-1" />
                        <asp:BoundField DataField="MOVIE_ID" HeaderText="Movie ID" ReadOnly="True" SortExpression="MOVIE_ID" />
                        <asp:BoundField DataField="MOVIE_TITLE" HeaderText="Title" SortExpression="MOVIE_TITLE" />
                        <asp:BoundField DataField="MOVIE_DURATION" HeaderText="Duration" SortExpression="MOVIE_DURATION" />
                        <asp:BoundField DataField="MOVIE_LANGUAGE" HeaderText="Language" SortExpression="MOVIE_LANGUAGE" />
                        <asp:BoundField DataField="RELEASE_DATE" HeaderText="Release Date" SortExpression="RELEASE_DATE" DataFormatString="{0:dd-MM-yyyy}" HtmlEncode="false" />
                        <asp:BoundField DataField="GENRE_ID" HeaderText="Genre ID" SortExpression="GENRE_ID" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- Add New Card -->
    <div class="card dash-card">
        <div class="card-header">
            Add New Movie
        </div>
        <div class="card-body">
            <asp:FormView ID="FormView1" runat="server"
                DataKeyNames="MOVIE_ID"
                DataSourceID="SqlDataSource1"
                DefaultMode="Insert"
                RenderOuterTable="false">
                <InsertItemTemplate>
                    <div class="row g-3">
                        <div class="col-md-6">
                            <label class="form-label fw-bold small text-muted">MOVIE ID</label>
                            <asp:TextBox ID="MOVIE_IDTextBox" runat="server" Text='<%# Bind("MOVIE_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-6">
                            <label class="form-label fw-bold small text-muted">TITLE</label>
                            <asp:TextBox ID="MOVIE_TITLETextBox" runat="server" Text='<%# Bind("MOVIE_TITLE") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label fw-bold small text-muted">DURATION (MINS)</label>
                            <asp:TextBox ID="MOVIE_DURATIONTextBox" runat="server" Text='<%# Bind("MOVIE_DURATION") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label fw-bold small text-muted">LANGUAGE</label>
                            <asp:TextBox ID="MOVIE_LANGUAGETextBox" runat="server" Text='<%# Bind("MOVIE_LANGUAGE") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label fw-bold small text-muted">RELEASE DATE</label>
                            <asp:TextBox ID="RELEASE_DATETextBox" runat="server" Text='<%# Bind("RELEASE_DATE", "{0:dd-MM-yyyy}") %>' CssClass="form-control" />
                        </div>
                        <div class="col-md-3">
                            <label class="form-label fw-bold small text-muted">GENRE</label>
                            <asp:DropDownList ID="DropDownList1" runat="server"
                                DataSourceID="SqlDataSource2"
                                DataTextField="GENRE_NAME"
                                DataValueField="GENRE_ID"
                                SelectedValue='<%# Bind("GENRE_ID") %>'
                                CssClass="form-select">
                            </asp:DropDownList>
                        </div>
                        <div class="col-12 mt-4">
                            <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Add Movie" CssClass="btn btn-custom px-4" />
                            <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-outline-secondary ms-2" />
                        </div>
                    </div>
                </InsertItemTemplate>
                <ItemTemplate>
                    <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="Add Movie" CssClass="btn btn-custom" />
                </ItemTemplate>
            </asp:FormView>
        </div>
    </div>

    <!-- Data Sources -->
    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT * FROM &quot;MOVIE&quot;"
        InsertCommand="INSERT INTO &quot;MOVIE&quot; (&quot;MOVIE_ID&quot;, &quot;MOVIE_TITLE&quot;, &quot;MOVIE_DURATION&quot;, &quot;MOVIE_LANGUAGE&quot;, &quot;RELEASE_DATE&quot;, &quot;GENRE_ID&quot;) VALUES (:MOVIE_ID, :MOVIE_TITLE, :MOVIE_DURATION, :MOVIE_LANGUAGE, :RELEASE_DATE, :GENRE_ID)"
        UpdateCommand="UPDATE &quot;MOVIE&quot; SET &quot;MOVIE_TITLE&quot; = :MOVIE_TITLE, &quot;MOVIE_DURATION&quot; = :MOVIE_DURATION, &quot;MOVIE_LANGUAGE&quot; = :MOVIE_LANGUAGE, &quot;RELEASE_DATE&quot; = :RELEASE_DATE, &quot;GENRE_ID&quot; = :GENRE_ID WHERE &quot;MOVIE_ID&quot; = :MOVIE_ID"
        DeleteCommand="DELETE FROM &quot;MOVIE&quot; WHERE &quot;MOVIE_ID&quot; = :MOVIE_ID">
        <DeleteParameters>
            <asp:Parameter Name="MOVIE_ID" Type="String" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="MOVIE_ID" Type="String" />
            <asp:Parameter Name="MOVIE_TITLE" Type="String" />
            <asp:Parameter Name="MOVIE_DURATION" Type="Decimal" />
            <asp:Parameter Name="MOVIE_LANGUAGE" Type="String" />
            <asp:Parameter Name="RELEASE_DATE" Type="DateTime" />
            <asp:Parameter Name="GENRE_ID" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="MOVIE_TITLE" Type="String" />
            <asp:Parameter Name="MOVIE_DURATION" Type="Decimal" />
            <asp:Parameter Name="MOVIE_LANGUAGE" Type="String" />
            <asp:Parameter Name="RELEASE_DATE" Type="DateTime" />
            <asp:Parameter Name="GENRE_ID" Type="String" />
            <asp:Parameter Name="MOVIE_ID" Type="String" />
        </UpdateParameters>
    </asp:SqlDataSource>

    <asp:SqlDataSource ID="SqlDataSource2" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT &quot;GENRE_ID&quot;, &quot;GENRE_NAME&quot; FROM &quot;GENRE&quot;">
    </asp:SqlDataSource>
</asp:Content>