<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MateriaCrud.aspx.cs" Inherits="Crud2.MateriaCrud" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>CRUD Materia</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-4">
            <h2 class="mb-4">Mantenimiento de Materias</h2>
            
            <div class="mb-3">
                <a href="AlumnoCrud.aspx" class="btn btn-secondary">Ir a CRUD Alumnos</a>
            </div>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:SportsPlayNatt %>"
                SelectCommand="SELECT * FROM Materia"
                InsertCommand="INSERT INTO Materia (CodigoMateria, NombreMateria, UV, Prerequisites) 
                               VALUES (@CodigoMateria, @NombreMateria, @UV, @Prerequisites)"
                UpdateCommand="UPDATE Materia SET NombreMateria=@NombreMateria, UV=@UV, 
                               Prerequisites=@Prerequisites WHERE CodigoMateria=@CodigoMateria"
                DeleteCommand="DELETE FROM Materia WHERE CodigoMateria=@CodigoMateria">

                <InsertParameters>
                    <asp:Parameter Name="CodigoMateria" Type="String" />
                    <asp:Parameter Name="NombreMateria" Type="String" />
                    <asp:Parameter Name="UV" Type="Int32" />
                    <asp:Parameter Name="Prerequisites" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="CodigoMateria" Type="String" />
                    <asp:Parameter Name="NombreMateria" Type="String" />
                    <asp:Parameter Name="UV" Type="Int32" />
                    <asp:Parameter Name="Prerequisites" Type="String" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="CodigoMateria" Type="String" />
                </DeleteParameters>
            </asp:SqlDataSource>

            <asp:ListView ID="ListView1" runat="server" DataSourceID="SqlDataSource1" 
                DataKeyNames="CodigoMateria" InsertItemPosition="LastItem">

                <LayoutTemplate>
                    <table class="table table-bordered table-striped">
                        <thead class="table-dark">
                            <tr>
                                <th>Código</th>
                                <th>Nombre Materia</th>
                                <th>UV</th>
                                <th>Prerrequisitos</th>
                                <th>Acciones</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr runat="server" id="itemPlaceholder"></tr>
                        </tbody>
                    </table>
                </LayoutTemplate>

                <ItemTemplate>
                    <tr>
                        <td><%# Eval("CodigoMateria") %></td>
                        <td><%# Eval("NombreMateria") %></td>
                        <td><%# Eval("UV") %></td>
                        <td><%# Eval("Prerequisites") %></td>
                        <td>
                            <asp:Button ID="btnEditar" runat="server" CommandName="Edit" Text="Editar" 
                                CssClass="btn btn-warning btn-sm" CausesValidation="false" />
                            <asp:Button ID="btnEliminar" runat="server" CommandName="Delete" Text="Eliminar" 
                                CssClass="btn btn-danger btn-sm" CausesValidation="false" />
                        </td>
                    </tr>
                </ItemTemplate>

                <EditItemTemplate>
                    <tr>
                        <td>
                            <asp:TextBox ID="txtCodigoMateria" runat="server" Text='<%# Bind("CodigoMateria") %>' 
                                ReadOnly="true" CssClass="form-control" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtNombreMateria" runat="server" Text='<%# Bind("NombreMateria") %>' 
                                CssClass="form-control" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtNombreMateria" 
                                ErrorMessage="Requerido" ForeColor="Red" ValidationGroup="Editar" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtUV" runat="server" Text='<%# Bind("UV") %>' 
                                CssClass="form-control" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtUV" 
                                ErrorMessage="Requerido" ForeColor="Red" ValidationGroup="Editar" />
                            <asp:RangeValidator runat="server" ControlToValidate="txtUV" 
                                MinimumValue="1" MaximumValue="30" Type="Integer" 
                                ErrorMessage="UV 1-30" ForeColor="Red" ValidationGroup="Editar" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtPrerequisites" runat="server" Text='<%# Bind("Prerequisites") %>' 
                                CssClass="form-control" />
                        </td>
                        <td>
                            <asp:Button ID="btnActualizar" runat="server" CommandName="Update" Text="Actualizar" 
                                CssClass="btn btn-success btn-sm" ValidationGroup="Editar" />
                            <asp:Button ID="btnCancelar" runat="server" CommandName="Cancel" Text="Cancelar" 
                                CssClass="btn btn-secondary btn-sm" CausesValidation="false" />
                        </td>
                    </tr>
                </EditItemTemplate>

                <InsertItemTemplate>
                    <tr>
                        <td>
                            <asp:TextBox ID="txtCodigoMateriaInsert" runat="server" Text='<%# Bind("CodigoMateria") %>' 
                                CssClass="form-control" MaxLength="5" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtCodigoMateriaInsert" 
                                ErrorMessage="Requerido" ForeColor="Red" ValidationGroup="Insertar" />
                            <asp:RegularExpressionValidator runat="server" ControlToValidate="txtCodigoMateriaInsert" 
                                ValidationExpression="^[A-Za-z0-9]{5}$" ErrorMessage="5 caracteres" 
                                ForeColor="Red" ValidationGroup="Insertar" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtNombreMateriaInsert" runat="server" Text='<%# Bind("NombreMateria") %>' 
                                CssClass="form-control" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtNombreMateriaInsert" 
                                ErrorMessage="Requerido" ForeColor="Red" ValidationGroup="Insertar" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtUVInsert" runat="server" Text='<%# Bind("UV") %>' 
                                CssClass="form-control" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtUVInsert" 
                                ErrorMessage="Requerido" ForeColor="Red" ValidationGroup="Insertar" />
                            <asp:RangeValidator runat="server" ControlToValidate="txtUVInsert" 
                                MinimumValue="1" MaximumValue="30" Type="Integer" 
                                ErrorMessage="UV 1-30" ForeColor="Red" ValidationGroup="Insertar" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtPrerequisitesInsert" runat="server" Text='<%# Bind("Prerequisites") %>' 
                                CssClass="form-control" />
                        </td>
                        <td>
                            <asp:Button ID="btnInsertar" runat="server" CommandName="Insert" Text="Insertar" 
                                CssClass="btn btn-primary btn-sm" ValidationGroup="Insertar" />
                            <asp:Button ID="btnCancelarInsert" runat="server" CommandName="Cancel" Text="Cancelar" 
                                CssClass="btn btn-secondary btn-sm" CausesValidation="false" />
                        </td>
                    </tr>
                </InsertItemTemplate>
            </asp:ListView>

            
            <asp:ValidationSummary runat="server" ValidationGroup="Editar" 
                CssClass="alert alert-danger mt-3" />
            <asp:ValidationSummary runat="server" ValidationGroup="Insertar" 
                CssClass="alert alert-danger mt-3" />

        </div>
    </form>
</body>
</html>