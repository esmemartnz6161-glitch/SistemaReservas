<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Formulario.aspx.cs" Inherits="SistemaReservas.Formulario" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container" style="margin-top:40px;">
        <div class="card shadow-lg p-5">

            <h2 class="text-center mb-4">Formulario de Reserva</h2>

            <!-- VALIDATION SUMMARY -->
            <asp:ValidationSummary 
                ID="ValidationSummary1"
                runat="server"
                ForeColor="Red" />

            <!-- NOMBRE -->
            <div class="mb-3">
                <label class="form-label">Nombre:</label>

                <asp:TextBox 
                    ID="txtNombre" 
                    runat="server" 
                    CssClass="form-control" />

                <asp:RequiredFieldValidator 
                    ID="rfvNombre" 
                    runat="server"
                    ControlToValidate="txtNombre"
                    ErrorMessage="El nombre es obligatorio"
                    ForeColor="Red" />

                <asp:RegularExpressionValidator 
                    ID="revNombre"
                    runat="server"
                    ControlToValidate="txtNombre"
                    ValidationExpression="^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$"
                    ErrorMessage="Ingrese un nombre válido"
                    ForeColor="Red" />
            </div>

            <!-- CORREO -->
            <div class="mb-3">
                <label class="form-label">Correo:</label>

                <asp:TextBox 
                    ID="txtCorreo" 
                    runat="server" 
                    CssClass="form-control" />

                <asp:RequiredFieldValidator 
                    ID="rfvCorreo" 
                    runat="server"
                    ControlToValidate="txtCorreo"
                    ErrorMessage="El correo es obligatorio"
                    ForeColor="Red" />

                <asp:RegularExpressionValidator 
                    ID="revCorreo"
                    runat="server"
                    ControlToValidate="txtCorreo"
                    ValidationExpression="^\w+([.-]?\w+)*@\w+([.-]?\w+)*(\.\w{2,3})+$"
                    ErrorMessage="Este correo no es válido"
                    ForeColor="Red" />
            </div>

            <!-- CANTIDAD -->
            <div class="mb-3">
                <label class="form-label">Cantidad (1-50):</label>

                <asp:TextBox 
                    ID="txtCantidad" 
                    runat="server" 
                    CssClass="form-control" />

                <asp:RequiredFieldValidator 
                    ID="rfvCantidad"
                    runat="server"
                    ControlToValidate="txtCantidad"
                    ErrorMessage="La cantidad es obligatoria"
                    ForeColor="Red" />

                <asp:RangeValidator
                    ID="rvCantidad"
                    runat="server"
                    ControlToValidate="txtCantidad"
                    MinimumValue="1"
                    MaximumValue="50"
                    Type="Integer"
                    ErrorMessage="La cantidad debe ser entre 1 y 50"
                    ForeColor="Red" />
            </div>

            <!-- ESPACIO -->
            <div class="mb-4">
                <label class="form-label">Espacio:</label>

                <asp:DropDownList 
                    ID="ddlEspacios" 
                    runat="server" 
                    CssClass="form-select" />
            </div>

            <!-- BOTONES -->
            <div class="text-center">
                <asp:Button 
                    ID="btnGuardar" 
                    runat="server" 
                    Text="Guardar Reserva"
                    CssClass="btn btn-primary btn-lg me-2"
                    OnClick="btnGuardar_Click"
                    CausesValidation="true" />

                <asp:Button 
                    ID="btnVolver" 
                    runat="server" 
                    Text="Volver"
                    CssClass="btn btn-secondary btn-lg"
                    OnClick="btnVolver_Click"
                    CausesValidation="false" />
            </div>

            <br />

            <!-- MENSAJE -->
            <div class="text-center">
                <asp:Label 
                    ID="lblMensaje" 
                    runat="server" 
                    Font-Bold="true">
                </asp:Label>
            </div>

        </div>
    </div>

</asp:Content>