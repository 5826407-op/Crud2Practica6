<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AlumnoCrud.aspx.cs" Inherits="Crud2.AlumnoCrud" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>CRUD Alumno</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-4">
            <h2>Mantenimiento de Alumnos</h2>
            <a href="MateriaCrud.aspx" class="btn btn-secondary mb-3">
                Ir a Materias
            </a>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:SportsPlayNatt %>"
                SelectCommand="SELECT * FROM Alumno"
                InsertCommand="INSERT INTO Alumno (CodigoAlumno, PrimerNombre, SegundoNombre, PrimerApellido, SegundoApellido, Edad, Direccion)
                               VALUES (@CodigoAlumno, @PrimerNombre, @SegundoNombre, @PrimerApellido, @SegundoApellido, @Edad, @Direccion)"
                UpdateCommand="UPDATE Alumno SET PrimerNombre=@PrimerNombre, SegundoNombre=@SegundoNombre,
                               PrimerApellido=@PrimerApellido, SegundoApellido=@SegundoApellido,
                               Edad=@Edad, Direccion=@Direccion
                               WHERE CodigoAlumno=@CodigoAlumno"
                DeleteCommand="DELETE FROM Alumno WHERE CodigoAlumno=@CodigoAlumno">
                <InsertParameters>
                    <asp:Parameter Name="CodigoAlumno" Type="String" />
                    <asp:Parameter Name="PrimerNombre" Type="String" />
                    <asp:Parameter Name="SegundoNombre" Type="String" />
                    <asp:Parameter Name="PrimerApellido" Type="String" />
                    <asp:Parameter Name="SegundoApellido" Type="String" />
                    <asp:Parameter Name="Edad" Type="Int32" />
                    <asp:Parameter Name="Direccion" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="CodigoAlumno" Type="String" />
                    <asp:Parameter Name="PrimerNombre" Type="String" />
                    <asp:Parameter Name="SegundoNombre" Type="String" />
                    <asp:Parameter Name="PrimerApellido" Type="String" />
                    <asp:Parameter Name="SegundoApellido" Type="String" />
                    <asp:Parameter Name="Edad" Type="Int32" />
                    <asp:Parameter Name="Direccion" Type="String" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="CodigoAlumno" Type="String" />
                </DeleteParameters>
            </asp:SqlDataSource>

            <asp:ListView ID="ListView1" runat="server" DataSourceID="SqlDataSource1"
                DataKeyNames="CodigoAlumno" InsertItemPosition="LastItem">

                <LayoutTemplate>
                    <table class="table table-bordered table-striped">
                        <thead class="table-dark">
                            <tr>
                                <th>Código</th>
                                <th>Primer Nombre</th>
                                <th>Segundo Nombre</th>
                                <th>Primer Apellido</th>
                                <th>Segundo Apellido</th>
                                <th>Edad</th>
                                <th>Dirección</th>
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
                        <td><%# Eval("CodigoAlumno") %></td>
                        <td><%# Eval("PrimerNombre") %></td>
                        <td><%# Eval("SegundoNombre") %></td>
                        <td><%# Eval("PrimerApellido") %></td>
                        <td><%# Eval("SegundoApellido") %></td>
                        <td><%# Eval("Edad") %></td>
                        <td><%# Eval("Direccion") %></td>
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
                            <asp:TextBox ID="txtCodigoAlumno" runat="server" Text='<%# Bind("CodigoAlumno") %>'
                                ReadOnly="true" CssClass="form-control" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtPrimerNombre" runat="server" Text='<%# Bind("PrimerNombre") %>'
                                CssClass="form-control" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPrimerNombre"
                                ErrorMessage="*" ForeColor="Red" ValidationGroup="Editar" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtSegundoNombre" runat="server" Text='<%# Bind("SegundoNombre") %>'
                                CssClass="form-control" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtPrimerApellido" runat="server" Text='<%# Bind("PrimerApellido") %>'
                                CssClass="form-control" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPrimerApellido"
                                ErrorMessage="*" ForeColor="Red" ValidationGroup="Editar" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtSegundoApellido" runat="server" Text='<%# Bind("SegundoApellido") %>'
                                CssClass="form-control" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtEdad" runat="server" Text='<%# Bind("Edad") %>'
                                CssClass="form-control" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEdad"
                                ErrorMessage="*" ForeColor="Red" ValidationGroup="Editar" />
                            <asp:RangeValidator runat="server" ControlToValidate="txtEdad"
                                MinimumValue="1" MaximumValue="120" Type="Integer"
                                ErrorMessage="Edad inválida" ForeColor="Red" ValidationGroup="Editar" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtDireccion" runat="server" Text='<%# Bind("Direccion") %>'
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
                            <asp:TextBox ID="txtCodigoAlumnoInsert" runat="server" Text='<%# Bind("CodigoAlumno") %>'
                                CssClass="form-control" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtCodigoAlumnoInsert"
                                ErrorMessage="Código requerido" ForeColor="Red" ValidationGroup="Insertar" />
                            <asp:RegularExpressionValidator runat="server" ControlToValidate="txtCodigoAlumnoInsert"
                                ValidationExpression="^[A-Za-z0-9]{1,8}$" ErrorMessage="Máximo 8 caracteres"
                                ForeColor="Red" ValidationGroup="Insertar" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtPrimerNombreInsert" runat="server" Text='<%# Bind("PrimerNombre") %>'
                                CssClass="form-control" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPrimerNombreInsert"
                                ErrorMessage="Requerido" ForeColor="Red" ValidationGroup="Insertar" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtSegundoNombreInsert" runat="server" Text='<%# Bind("SegundoNombre") %>'
                                CssClass="form-control" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtPrimerApellidoInsert" runat="server" Text='<%# Bind("PrimerApellido") %>'
                                CssClass="form-control" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPrimerApellidoInsert"
                                ErrorMessage="Requerido" ForeColor="Red" ValidationGroup="Insertar" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtSegundoApellidoInsert" runat="server" Text='<%# Bind("SegundoApellido") %>'
                                CssClass="form-control" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtEdadInsert" runat="server" Text='<%# Bind("Edad") %>'
                                CssClass="form-control" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEdadInsert"
                                ErrorMessage="Edad requerida" ForeColor="Red" ValidationGroup="Insertar" />
                            <asp:RangeValidator runat="server" ControlToValidate="txtEdadInsert"
                                MinimumValue="1" MaximumValue="120" Type="Integer"
                                ErrorMessage="Edad entre 1 y 120" ForeColor="Red" ValidationGroup="Insertar" />
                        </td>
                        <td>
                            <asp:TextBox ID="txtDireccionInsert" runat="server" Text='<%# Bind("Direccion") %>'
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