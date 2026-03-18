<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ShowtimeDetails.aspx.cs" Inherits="Kumari_Cinema.ShowtimeDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Showtime Details</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Showtime Details</h2>

            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="SHOW_ID"
                DataSourceID="SqlDataSource1">
                <Columns>
                    <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                    <asp:BoundField DataField="SHOW_ID" HeaderText="SHOW_ID" ReadOnly="True" SortExpression="SHOW_ID" />
                    <asp:BoundField DataField="SHOW_DATE" HeaderText="SHOW_DATE" SortExpression="SHOW_DATE"
                        DataFormatString="{0:dd-MM-yyyy}" HtmlEncode="false" />
                    <asp:BoundField DataField="SHOW_TIME" HeaderText="SHOW_TIME" SortExpression="SHOW_TIME" />
                    <asp:BoundField DataField="TICKET_PRICE" HeaderText="TICKET_PRICE" SortExpression="TICKET_PRICE" />
                    <asp:BoundField DataField="MOVIE_ID" HeaderText="MOVIE_ID" SortExpression="MOVIE_ID" />
                    <asp:BoundField DataField="HALL_ID" HeaderText="HALL_ID" SortExpression="HALL_ID" />
                    <asp:BoundField DataField="HOLIDAY_SURCHARGE" HeaderText="HOLIDAY_SURCHARGE" SortExpression="HOLIDAY_SURCHARGE" />
                    <asp:BoundField DataField="NEW_RELEASE_SURCHARGE" HeaderText="NEW_RELEASE_SURCHARGE" SortExpression="NEW_RELEASE_SURCHARGE" />
                </Columns>
            </asp:GridView>

            <br />

            <asp:FormView ID="FormView1" runat="server"
                DataKeyNames="SHOW_ID"
                DataSourceID="SqlDataSource1"
                DefaultMode="Insert">
                <InsertItemTemplate>
                    SHOW_ID:
                    <asp:TextBox ID="SHOW_IDTextBox" runat="server" Text='<%# Bind("SHOW_ID") %>' />
                    <br />

                    SHOW_DATE:
                    <asp:TextBox ID="SHOW_DATETextBox" runat="server" Text='<%# Bind("SHOW_DATE", "{0:dd-MM-yyyy}") %>' />
                    <br />

                    SHOW_TIME:
                    <asp:TextBox ID="SHOW_TIMETextBox" runat="server" Text='<%# Bind("SHOW_TIME") %>' />
                    <br />

                    TICKET_PRICE:
                    <asp:TextBox ID="TICKET_PRICETextBox" runat="server" Text='<%# Bind("TICKET_PRICE") %>' />
                    <br />

                    MOVIE_ID:
                    <asp:DropDownList ID="DropDownList2" runat="server"
                        DataSourceID="SqlDataSource2"
                        DataTextField="MOVIE_TITLE"
                        DataValueField="MOVIE_ID"
                        SelectedValue='<%# Bind("MOVIE_ID") %>'>
                    </asp:DropDownList>
                    <br />

                    HALL_ID:
                    <asp:DropDownList ID="DropDownList1" runat="server"
                        DataSourceID="SqlDataSource3"
                        DataTextField="HALL_ID"
                        DataValueField="HALL_ID"
                        SelectedValue='<%# Bind("HALL_ID") %>'>
                    </asp:DropDownList>
                    <br />

                    HOLIDAY_SURCHARGE:
                    <asp:TextBox ID="HOLIDAY_SURCHARGETextBox" runat="server" Text='<%# Bind("HOLIDAY_SURCHARGE") %>' />
                    <br />

                    NEW_RELEASE_SURCHARGE:
                    <asp:TextBox ID="NEW_RELEASE_SURCHARGETextBox" runat="server" Text='<%# Bind("NEW_RELEASE_SURCHARGE") %>' />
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
        </div>
    </form>
</body>
</html>