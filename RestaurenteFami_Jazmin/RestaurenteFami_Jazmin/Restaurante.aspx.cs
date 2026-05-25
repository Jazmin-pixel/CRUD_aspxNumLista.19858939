using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.OleDb;

namespace RestaurenteFami_Jazmin
{
    public partial class Restaurante : System.Web.UI.Page
    {
        OleDbConnection con = new OleDbConnection(@"Provider=Microsoft.ACE.OLEDB.12.0;Data Source='C:\Users\aliss\Desktop\Docentes\Prof.Arci\Practica_05\BD_LISTA_19858939\RestauranteFami.19858939.accdb'");
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarTiemposComida();
            }
        }

        private void CargarTiemposComida()
        {
            ddlTiempoComida.Items.Clear();
            ddlTiempoComida.Items.Add(new ListItem("-- Seleccione --", "0"));
            ddlTiempoComida.Items.Add(new ListItem("Desayuno", "Desayuno"));
            ddlTiempoComida.Items.Add(new ListItem("Almuerzo", "Almuerzo"));
            ddlTiempoComida.Items.Add(new ListItem("Cena", "Cena"));
        }

        protected void ddlTiempoComida_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlComida.Items.Clear();
            ddlBebida.Items.Clear();

            string tiempo = ddlTiempoComida.SelectedValue;

            if (tiempo == "0")
            {
                ddlComida.Items.Add(new ListItem("-- Seleccione primero el tiempo --", "0"));
                ddlBebida.Items.Add(new ListItem("-- Seleccione primero el tiempo --", "0"));
                return;
            }

            // Llenamos las opciones de COMIDA de forma dinámica según la selección
            if (tiempo == "Desayuno")
            {
                ddlComida.Items.Add(new ListItem("Pupusas", "Pupusas"));
                ddlComida.Items.Add(new ListItem("Desayuno Típico (Huevos, plátano, frijol)", "Desayuno Típico"));
                ddlComida.Items.Add(new ListItem("Tamales de gallina", "Tamales de gallina"));

                ddlBebida.Items.Add(new ListItem("Café caliente", "Café caliente"));
                ddlBebida.Items.Add(new ListItem("Jugo de naranja", "Jugo de naranja"));
                ddlBebida.Items.Add(new ListItem("Chocolate", "Chocolate"));
            }
            else if (tiempo == "Almuerzo")
            {
                ddlComida.Items.Add(new ListItem("Sopa de gallina", "Sopa de gallina"));
                ddlComida.Items.Add(new ListItem("Carne asada", "Carne asada"));
                // Puedes cambiar o añadir más opciones aquí en medio:
                ddlComida.Items.Add(new ListItem("Pollo entomatado", "Pollo entomatado"));

                ddlBebida.Items.Add(new ListItem("Gaseosa", "Gaseosa"));
                ddlBebida.Items.Add(new ListItem("Fresco de Horchata", "Fresco de Horchata"));
                ddlBebida.Items.Add(new ListItem("Fresco de Ensalada", "Fresco de Ensalada"));
            }
            else if (tiempo == "Cena")
            {
                ddlComida.Items.Add(new ListItem("Pupusas", "Pupusas"));
                ddlComida.Items.Add(new ListItem("Plátano frito con crema", "Plátano frito con crema"));
                ddlComida.Items.Add(new ListItem("Panes con pollo", "Panes con pollo"));

                ddlBebida.Items.Add(new ListItem("Café caliente", "Café caliente"));
                ddlBebida.Items.Add(new ListItem("Te helado", "Te helado"));
                ddlBebida.Items.Add(new ListItem("Gaseosa", "Gaseosa"));
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            con.Open();
            string query = "SELECT * FROM Fami_jaz WHERE IdOrden=?";
            OleDbCommand cmd = new OleDbCommand(query, con);
            cmd.Parameters.AddWithValue("?", int.Parse(txtOrden.Text));

            OleDbDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                // 1. Asignar el tiempo de comida y forzar a que se carguen los sub-menús
                ddlTiempoComida.SelectedValue = dr["Tiempo de comida"].ToString();
                ddlTiempoComida_SelectedIndexChanged(null, null); // Truco para llenar comida y bebida

                // 2. Ahora que los dropdowns tienen opciones, seleccionamos los valores guardados
                ddlComida.SelectedValue = dr["Comida"].ToString();
                ddlBebida.SelectedValue = dr["Bebida"].ToString();

                // 3. Llenamos el resto de campos ordinarios
                txtCantidad.Text = dr["Cantidad"].ToString();
                txtTotal.Text = Convert.ToDecimal(dr["Total"]).ToString("F2");
            }
            else
            {
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "msg", "alert('Orden no encontrada')", true);
            }
            con.Close();
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            txtOrden.Text = "";
            CargarTiemposComida(); // Resetea a "-- Seleccione --"

            ddlComida.Items.Clear();
            ddlComida.Items.Add(new ListItem("-- Seleccione primero el tiempo --", "0"));

            ddlBebida.Items.Clear();
            ddlBebida.Items.Add(new ListItem("-- Seleccione primero el tiempo --", "0"));

            txtCantidad.Text = "";
            txtTotal.Text = "";
            txtOrden.Focus();
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            con.Open();
            // Nota: Si IdOrden es Autonumérico en tu Access, quítalo del INSERT. 
            // Como en tu captura vi que es tipo "Número" manual, lo dejo aquí:
            string query = "INSERT INTO Fami_jaz (IdOrden, [Tiempo de comida], Comida, Bebida, Cantidad, Total) VALUES (?,?,?,?,?,?)";
            OleDbCommand cmd = new OleDbCommand(query, con);

            cmd.Parameters.AddWithValue("?", int.Parse(txtOrden.Text));
            cmd.Parameters.AddWithValue("?", ddlTiempoComida.SelectedValue);
            cmd.Parameters.AddWithValue("?", ddlComida.SelectedValue);
            cmd.Parameters.AddWithValue("?", ddlBebida.SelectedValue);
            cmd.Parameters.AddWithValue("?", int.Parse(txtCantidad.Text));
            cmd.Parameters.AddWithValue("?", decimal.Parse(txtTotal.Text));

            cmd.ExecuteNonQuery();
            con.Close();

            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "msg", "alert('Orden guardada correctamente')", true);
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            con.Open();
            string query = "UPDATE Fami_jaz SET [Tiempo de comida]=?, Comida=?, Bebida=?, Cantidad=?, Total=? WHERE IdOrden=?";
            OleDbCommand cmd = new OleDbCommand(query, con);

            cmd.Parameters.AddWithValue("?", ddlTiempoComida.SelectedValue);
            cmd.Parameters.AddWithValue("?", ddlComida.SelectedValue);
            cmd.Parameters.AddWithValue("?", ddlBebida.SelectedValue);
            cmd.Parameters.AddWithValue("?", int.Parse(txtCantidad.Text));
            cmd.Parameters.AddWithValue("?", decimal.Parse(txtTotal.Text));

            // El WHERE usa el IdOrden
            cmd.Parameters.AddWithValue("?", int.Parse(txtOrden.Text));

            cmd.ExecuteNonQuery();
            con.Close();

            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "msg", "alert('Orden actualizada correctamente')", true);
        }

        protected void Button5_Click(object sender, EventArgs e)
        {
            con.Open();
            string query = "DELETE FROM Fami_jaz WHERE IdOrden=?";
            OleDbCommand cmd = new OleDbCommand(query, con);
            cmd.Parameters.AddWithValue("?", int.Parse(txtOrden.Text));

            cmd.ExecuteNonQuery();
            con.Close();

            Button2_Click(null, null);

            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "msg", "alert('Orden borrada correctamente')", true);
        }

        protected void Button6_Click(object sender, EventArgs e)
        {
            con.Open();
            string query = "SELECT * FROM Fami_jaz";
            OleDbDataAdapter da = new OleDbDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            GridView1.DataSource = dt;
            GridView1.DataBind();
            con.Close();
        }
    }
}