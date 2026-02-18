using System;
using System.Collections.Generic;
using System.Web.UI;

namespace SistemaReservas
{
    public partial class Formulario : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Llenar el DropDownList solo la primera vez
            if (!IsPostBack)
            {
                ddlEspacios.Items.Add("Aula 101");
                ddlEspacios.Items.Add("Laboratorio 1");
                ddlEspacios.Items.Add("Sala de Conferencias");
            }
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            // Crear lista si no existe en Session
            if (Session["Reservas"] == null)
            {
                Session["Reservas"] = new List<Reserva>();
            }

            // Obtener lista actual
            List<Reserva> reservas = (List<Reserva>)Session["Reservas"];

            // Crear nueva reserva
            Reserva nuevaReserva = new Reserva
            {
                Nombre = txtNombre.Text,
                Correo = txtCorreo.Text,
                Cantidad = Convert.ToInt32(txtCantidad.Text),
                Seccion = ddlEspacios.SelectedValue
            };

            // Agregar a la lista
            reservas.Add(nuevaReserva);

            // Guardar nuevamente en Session
            Session["Reservas"] = reservas;

            // Mostrar mensaje
            lblMensaje.ForeColor = System.Drawing.Color.Green;
            lblMensaje.Text = "Reserva guardada correctamente.";

            // Limpiar campos
            txtNombre.Text = "";
            txtCorreo.Text = "";
            txtCantidad.Text = "";
            ddlEspacios.SelectedIndex = 0;
        }

        protected void btnVolver_Click(object sender, EventArgs e)
        {
            Response.Redirect("Default.aspx");
        }
    }
}