<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="SistemaReservas.Login" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body style="background-color:#f8f9fa;">

    <form id="form1" runat="server">
        <div class="container" style="margin-top:120px; max-width:400px;">
            <div class="card p-4 shadow">

                <h3 class="text-center mb-4">Iniciar Sesión</h3>

                <asp:TextBox 
                    ID="txtUsuario" 
                    runat="server" 
                    CssClass="form-control mb-3" 
                    Placeholder="Usuario" />

                <asp:TextBox 
                    ID="txtPassword" 
                    runat="server" 
                    CssClass="form-control mb-3" 
                    TextMode="Password" 
                    Placeholder="Contraseña" />

                <asp:Button 
                    ID="btnLogin" 
                    runat="server" 
                    Text="Ingresar" 
                    CssClass="btn btn-primary w-100"
                    OnClick="btnLogin_Click" />

                <br /><br />

                <asp:Label 
                    ID="lblError" 
                    runat="server" 
                    ForeColor="Red" />

            </div>
        </div>
    </form>

</body>
</html>