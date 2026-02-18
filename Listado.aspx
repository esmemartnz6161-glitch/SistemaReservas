<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Listado.aspx.cs" Inherits="SistemaReservas.Listado" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Listado de Reservas</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body style="background-color:#f8f9fa;">

    <form id="form1" runat="server">
        <div class="container" style="margin-top:60px;">

            <div class="card shadow-lg p-4">

                <h2 class="text-center mb-4">Listado de Reservas</h2>

                <asp:GridView
                    ID="gvReservas"
                    runat="server"
                    AutoGenerateColumns="true"
                    CssClass="table table-striped table-bordered text-center">
                </asp:GridView>

                <div class="text-center mt-4">

                    <asp:Button
                        ID="btnCerrarSesion"
                        runat="server"
                        Text="Cerrar Sesión"
                        CssClass="btn btn-danger me-2"
                        OnClick="btnCerrarSesion_Click" />

                    <asp:Button
                        ID="btnVolver"
                        runat="server"
                        Text="Volver al Inicio"
                        CssClass="btn btn-secondary"
                        OnClick="btnVolver_Click" />

                </div>

            </div>

        </div>
    </form>

</body>
</html>
