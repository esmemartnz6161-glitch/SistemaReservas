<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="SistemaReservas._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container text-center" style="margin-top:50px;">
        
        <div class="card shadow-lg p-5">
            
            <h1 class="mb-4">Sistema de Reservas</h1>
            <p class="lead">Gestiona tus espacios de manera fácil y rápida.</p>

            <asp:Label
                ID="lblUsuario"
                runat="server"
                CssClass="fw-bold text-success">
            </asp:Label>

            <br /><br /> 

            <asp:Button 
                ID="btnIrFormulario" 
                runat="server" 
                Text="Ir al Formulario"
                CssClass="btn btn-primary btn-lg m-2"
                OnClick="btnIrFormulario_Click" />

            <asp:Button 
                ID="btnIrListado" 
                runat="server" 
                Text="Ver Listado"
                CssClass="btn btn-success btn-lg m-2"
                OnClick="btnIrListado_Click" />

        </div>

    </div>

</asp:Content>