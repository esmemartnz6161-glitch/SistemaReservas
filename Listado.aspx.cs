using System;
using System.Collections.Generic;
using System.Web.UI;

namespace SistemaReservas
{
    public partial class Listado : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Usuario"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                if (Session["Reservas"] != null)
                {
                    List<Reserva> reservas = (List<Reserva>)Session["Reservas"];
                    gvReservas.DataSource = reservas;
                    gvReservas.DataBind();
                }
            }
        }

        protected void btnCerrarSesion_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Default.aspx");
        }

        protected void btnVolver_Click(object sender, EventArgs e)
        {
            Response.Redirect("Default.aspx");
        }
    }
}