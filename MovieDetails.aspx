<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MovieDetails.aspx.cs" Inherits="Kumari_Cinema.MovieDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Movie Details</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Movie Details</h2>

            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="MOVIE_ID"
                DataSourceID="SqlDataSource1">
                <Columns>
                    <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                    <asp:BoundField DataField="MOVIE_ID" HeaderText="MOVIE_ID" ReadOnly="True" SortExpression="MOVIE_ID" />
                    <asp:BoundField DataField="MOVIE_TITLE" HeaderText="MOVIE_TITLE" SortExpression="MOVIE_TITLE" />
                    <asp:BoundField DataField="MOVIE_DURATION" HeaderText="MOVIE_DURATION" SortExpression="MOVIE_DURATION" />
                    <asp:BoundField DataField="MOVIE_LANGUAGE" HeaderText="MOVIE_LANGUAGE" SortExpression="MOVIE_LANGUAGE" />
                    <asp:BoundField DataField="RELEASE_DATE" HeaderText="RELEASE_DATE" SortExpression="RELEASE_DATE"
                        DataFormatString="{0:dd-MM-yyyy}" HtmlEncode="false" />
                    <asp:BoundField DataField="GENRE_ID" HeaderText="GENRE_ID" SortExpression="GENRE_ID" />
                </Columns>
            </asp:GridView>

            <br />

            <asp:FormView ID="FormView1" runat="server"
                DataKeyNames="MOVIE_ID"
                DataSourceID="SqlDataSource1"
                DefaultMode="Insert">
                <InsertItemTemplate>
                    MOVIE_ID:
                    <asp:TextBox ID="MOVIE_IDTextBox" runat="server" Text='<%# Bind("MOVIE_ID") %>' />
                    <br />

                    MOVIE_TITLE:
                    <asp:TextBox ID="MOVIE_TITLETextBox" runat="server" Text='<%# Bind("MOVIE_TITLE") %>' />
                    <br />

                    MOVIE_DURATION:
                    <asp:TextBox ID="MOVIE_DURATIONTextBox" runat="server" Text='<%# Bind("MOVIE_DURATION") %>' />
                    <br />

                    MOVIE_LANGUAGE:
                    <asp:TextBox ID="MOVIE_LANGUAGETextBox" runat="server" Text='<%# Bind("MOVIE_LANGUAGE") %>' />
                    <br />

                    RELEASE_DATE:
                    <asp:TextBox ID="RELEASE_DATETextBox" runat="server" Text='<%# Bind("RELEASE_DATE", "{0:dd-MM-yyyy}") %>' />
                    <br />

                    GENRE_ID:
                    <asp:DropDownList ID="DropDownList1" runat="server"
                        DataSourceID="SqlDataSource2"
                        DataTextField="GENRE_NAME"
                        DataValueField="GENRE_ID"
                        SelectedValue='<%# Bind("GENRE_ID") %>'>
                    </asp:DropDownList>
                    <br />

                    <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insert" />
                    &nbsp;
                    <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" />
                </InsertItemTemplate>

                <ItemTemplate>
                    <asp:LinkButton ID="NewButton" runat="server" CausesValidation="False" CommandName="New" Text="Insert" />
                </ItemTemplate>
            </asp:FormView>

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
        </div>
    </form>
</body>
</html>