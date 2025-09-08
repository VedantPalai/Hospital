<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ItemAdd.aspx.cs" Inherits="asptut.WebForm4" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <title>Hospital Management</title>
    <style>
        html, body {
    margin: 0;
    padding: 0;
    height: 100%;
}


.container {
    width: 100%;
    height: 100vh; 
    display: flex; 
    margin: 0;
    padding:0;
    max-width:none;
}

.main-content {
    width: 80%;
    height:100vh;
    border: 1px solid black;
    background: linear-gradient(#e5f0ff,#e5f0ff,#d6eae2);   
}

.navigation-bar {
    width: 20%;
    height:100vh;
    border: 1px solid black;
    background: linear-gradient(#97aae0,#e5f0ff);
}
.Home{
    width:100%;
    height:10vh;
    display:flex;
    justify-content:center;
    align-content:center;
    align-items:center;
    background: transparent;
  

}
a{
    text-decoration:none;
}
ul{
    padding:0;
    margin:0;
}

ul li{
    text-decoration:none;
    display:block;
    padding:20px;
    text-align:center;
    transition:background 2s ease-in;
    max-width:none;
    list-style:none;
    border-radius:10px



}
ul li:hover{
    background:linear-gradient(#bffcf9,#00aaa8);


}
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container"> 
            <div class="navigation-bar">
                <div class="Home"> 
                    <h3 style="color:paleturquoise">HOSPITAL MANAGEMENT</h3>
                </div>
                <ul>
                    <li><a href="Index.aspx" class="list">Home</a></li>
                    <li><a href="ItemAdd.aspx" class="list">Add Patient</a></li>
                    <li><a href="DoctorStatus.aspx" class="list">Doctor Info</a></li>
                    <li><a href="" class="list">Rooms</a></li>
                    <li><a href="" class="list">Payment</a></li>
                </ul>
            </div>
            <div class="main-content">
                <asp:GridView ID="PatientData" AutoGenerateColumns="false" runat="server" 
                    CssClass="table table-borderless table-success" DataKeyNames="PatientId" 
                    ShowFooter="true" OnRowUpdating="PatientData_RowUpdating" 
                    OnRowDeleting="PatientData_RowDeleting" OnRowEditing="PatientData_RowEditing" 
                    OnRowCancelingEdit="PatientData_RowCancelingEdit" OnRowCommand="PatientData_RowCommand">
                    <Columns>
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:Button ID="Editbtn" Text="Edit" runat="server" CommandName="Edit" CssClass="btn btn-warning"/>
                                <asp:Button ID="deletebtn" Text="Delete" runat="server" CommandName="Delete" CssClass="btn btn-dark"
                                   />
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:Button ID="updatebtn" Text="Update" runat="server" CommandName="Update" CssClass="btn btn-success" />
                                <asp:Button ID="cancelbtn" Text="Cancel" runat="server" CommandName="Cancel" CssClass="btn btn-danger" />
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:Button ID="Addbtn" CommandName="Add" Text="Add" runat="server" CssClass="btn btn-primary" />
                            </FooterTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="PatientID">
                            <ItemTemplate>
                                <asp:Label ID="PatientIdtxt" Text='<%# Eval("PatientId") %>' CssClass="text-primary fw-bold" runat="server"/>
                            </ItemTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="Name">
                            <EditItemTemplate>
                                <asp:TextBox ID="Name" Text='<%# Bind("Name") %>' runat="server" CssClass="form-control"/>
                            </EditItemTemplate>
                            <ItemTemplate>
                                <asp:Label ID="Nametxt" Text='<%# Eval("Name") %>' CssClass="text-primary fw-bold" runat="server"/>
                            </ItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="Nameinp" runat="server" CssClass="form-control" Placeholder="Name"/>
                            </FooterTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="Department">
                            <ItemTemplate>
                                <asp:Label ID="Departmenttxt" Text='<%# Eval("Department") %>' CssClass="text-primary fw-bold" runat="server"/>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:DropDownList ID="DepartmentDdlUpdate" SelectedValue='<%# Bind("Department") %>' runat="server" CssClass="form-select">
                                    <asp:ListItem Value="0" Text="----select Department-----" />
                                    <asp:ListItem Value="ER" Text="ER" />
                                    <asp:ListItem Value="OPD" Text="OPD" />
                                    <asp:ListItem Value="Surgical" Text="Surgical" />
                                    <asp:ListItem Value="ENT" Text="ENT" />
                                </asp:DropDownList>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:DropDownList ID="Dept" runat="server" CssClass="form-select">
                                    <asp:ListItem Value="0" Text="----select Department-----" />
                                    <asp:ListItem Value="ER" Text="ER" />
                                    <asp:ListItem Value="OPD" Text="OPD" />
                                    <asp:ListItem Value="Surgical" Text="Surgical" />
                                    <asp:ListItem Value="ENT" Text="ENT" />
                                </asp:DropDownList>
                            </FooterTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="Disease">
                            <ItemTemplate>
                                <%# Eval("Disease") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="Disease" Text='<%# Bind("Disease") %>' runat="server" CssClass="form-control"/>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="Diseaseinp" Placeholder="Enter Disease" runat="server" CssClass="form-control"/>
                            </FooterTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="Doctor">
                            <ItemTemplate>
                                <%# Eval("Doctor") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="Doctor" Text='<%# Bind("Doctor") %>' runat="server" CssClass="form-control"/>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="Doctorinp" Placeholder="Enter Doctor Name" runat="server" CssClass="form-control"/>
                            </FooterTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="RoomNo">
                            <ItemTemplate>
                                <%# Eval("RoomNo") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="RoomUpdate" Text='<%# Bind("RoomNo") %>' runat="server" CssClass="form-control"/>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="Roominp" Placeholder="Enter RoomNo" runat="server" CssClass="form-control"/>
                            </FooterTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>