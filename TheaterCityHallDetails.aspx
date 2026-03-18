<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TheaterCityHallDetails.aspx.cs" Inherits="Kumari_Cinema.TheaterCityHallDetails" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Theatercityhall Details</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Theatercityhall Details</h2>

            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                DataKeyNames="HALL_ID"
                DataSourceID="SqlDataSource1">
                <Columns>
                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                    <asp:BoundField DataField="HALL_ID" HeaderText="HALL_ID" ReadOnly="True" SortExpression="HALL_ID" />
                    <asp:BoundField DataField="HALL_NUMBER" HeaderText="HALL_NUMBER" SortExpression="HALL_NUMBER" />
                    <asp:BoundField DataField="HALL_CAPACITY" HeaderText="HALL_CAPACITY" SortExpression="HALL_CAPACITY" />
                    <asp:BoundField DataField="THEATRE_ID" HeaderText="THEATRE_ID" SortExpression="THEATRE_ID" ReadOnly="True" />
                    <asp:BoundField DataField="THEATRE_NAME" HeaderText="THEATRE_NAME" SortExpression="THEATRE_NAME" ReadOnly="True" />
                    <asp:BoundField DataField="THEATRE_CITY" HeaderText="THEATRE_CITY" SortExpression="THEATRE_CITY" ReadOnly="True" />
                </Columns>
            </asp:GridView>

            <br />

            <asp:FormView ID="FormView1" runat="server"
                DataSourceID="SqlDataSource1"
                DefaultMode="Insert">
                <InsertItemTemplate>
                    HALL_ID:
                    <asp:TextBox ID="HALL_IDTextBox" runat="server" Text='<%# Bind("HALL_ID") %>' />
                    <br />

                    HALL_NUMBER:
                    <asp:TextBox ID="HALL_NUMBERTextBox" runat="server" Text='<%# Bind("HALL_NUMBER") %>' />
                    <br />

                    HALL_CAPACITY:
                    <asp:TextBox ID="HALL_CAPACITYTextBox" runat="server" Text='<%# Bind("HALL_CAPACITY") %>' />
                    <br />

                    THEATRE_ID:
                    <asp:DropDownList ID="DropDownList1" runat="server"
                        DataSourceID="SqlDataSource2"
                        DataTextField="THEATRE_NAME"
                        DataValueField="THEATRE_ID"
                        SelectedValue='<%# Bind("THEATRE_ID") %>'>
                    </asp:DropDownList>
                    <br /><br />

                    <asp:LinkButton ID="InsertButton" runat="server"
                        CausesValidation="True"
                        CommandName="Insert"
                        Text="Insert" />
                    &nbsp;
                    <asp:LinkButton ID="InsertCancelButton" runat="server"
                        CausesValidation="False"
                        CommandName="Cancel"
                        Text="Cancel" />
                </InsertItemTemplate>
            </asp:FormView>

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
        </div>
    </form>
</body>
</html>