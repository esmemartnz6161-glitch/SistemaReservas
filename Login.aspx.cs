using System;
using System.Web.UI;

namespace SistemaReservas
{
    public partial class Login : Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // Usuario de prueba para el catedrático
            if (txtUsuario.Text == "admin" && txtPassword.Text == "1234")
            {
                Session["Usuario"] = "admin";
                Response.Redirect("Default.aspx");
            }
            else
            {
                lblError.Text = "Usuario o contraseña incorrectos";
            }
        }
    }
}