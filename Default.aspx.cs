using System;
using System.Web.UI;

namespace SistemaReservas
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Usuario"] != null)
            {
                lblUsuario.Text = "👋 Bienvenido: " + Session["Usuario"].ToString();
            }
            else
            {
                lblUsuario.Text = "";
            }
        }

        protected void btnIrFormulario_Click(object sender, EventArgs e)
        {
            Response.Redirect("Formulario.aspx");
        }

        protected void btnIrListado_Click(object sender, EventArgs e)
        {
            Response.Redirect("Listado.aspx");
        }
    }
}