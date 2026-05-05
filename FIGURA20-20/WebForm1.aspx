<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="FIGURA20_20.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:SqlDataSource runat="server" ID="sdsListBoxProduct" ConnectionString ="<%$ ConnectionStrings:SportsPlay %>"
                SelectCommand="SELECT ProductID, Product
                FROM Product WHERE CategoryID = @CategoryID ORDER BY Product;">

                <SelectParameters>
                    <asp:SessionParameter Direction="Input" Name="CategoryID" SessionField="intCategoryID" Type ="Int32" />
                </SelectParameters>
            </asp:SqlDataSource>

            <asp:Label runat="server" Text="Product" /><br />
            <asp:ListBox runat ="server" ID="libProduct"
                DataSourceID="sdsListBoxProduct" DataTextField="Product" DataValueField="ProductID" Rows ="7" Width="293px" />
        
        </div>
    </form>
</body>
</html>
