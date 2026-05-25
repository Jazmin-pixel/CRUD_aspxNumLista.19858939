using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.OleDb;

namespace RestauranteFamiliar_19858939
{
    public partial class Product : System.Web.UI.Page
    {

        OleDbConnection con = new OleDbConnection(@"Provider=Microsoft.ACE.OLEDB.12.0;Data Source=C:\Users\aliss\Desktop\Docentes\Prof.Arci\Practica_05\BD_N°LISTA_19858939\RestauranteFam.19858939.accdb");


        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            con.Open();

            //Eliminé "ProductID" de la lista de campos, porque es Autonumérico.
            string query = "INSERT INTO Product (CategoryID, SupplierID, Product, Description, [Image], Price, NumberInStock, NumberOnOrder, RecorderLevel) VALUES (?,?,?,?,?,?,?,?,?)";

            OleDbCommand cmd = new OleDbCommand(query, con);

            //Empieza directo con CategoryID
            cmd.Parameters.AddWithValue("?", int.Parse(txtCategoryP.Text));
            cmd.Parameters.AddWithValue("?", int.Parse(txtSupP.Text));
            cmd.Parameters.AddWithValue("?", txtproduct.Text);
            cmd.Parameters.AddWithValue("?", txtDescriP.Text);
            cmd.Parameters.AddWithValue("?", txtImageP.Text);
            cmd.Parameters.AddWithValue("?", decimal.Parse(txtPriceP.Text));
            cmd.Parameters.AddWithValue("?", int.Parse(txtnumberStock.Text));
            cmd.Parameters.AddWithValue("?", int.Parse(txtnumberOrder.Text));
            cmd.Parameters.AddWithValue("?", int.Parse(txtLevel.Text));

            cmd.ExecuteNonQuery();
            con.Close();

            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "msg", "alert('Producto guardado correctamente')", true);
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            con.Open();

            
            string query = "UPDATE Product SET CategoryID=?, SupplierID=?, Product=?, Description=?, [Image]=?, Price=?, NumberInStock=?, NumberOnOrder=?, RecorderLevel=? WHERE ProductID=?";
            OleDbCommand cmd = new OleDbCommand(query, con);

            // Primero agregamos los campos que se van a modificar
            cmd.Parameters.AddWithValue("?", int.Parse(txtCategoryP.Text));
            cmd.Parameters.AddWithValue("?", int.Parse(txtSupP.Text));
            cmd.Parameters.AddWithValue("?", txtproduct.Text);
            cmd.Parameters.AddWithValue("?", txtDescriP.Text);
            cmd.Parameters.AddWithValue("?", txtImageP.Text);
            cmd.Parameters.AddWithValue("?", decimal.Parse(txtPriceP.Text));
            cmd.Parameters.AddWithValue("?", int.Parse(txtnumberStock.Text));
            cmd.Parameters.AddWithValue("?", int.Parse(txtnumberOrder.Text));
            cmd.Parameters.AddWithValue("?", int.Parse(txtLevel.Text));

            cmd.Parameters.AddWithValue("?", int.Parse(txtProductP.Text));

            cmd.ExecuteNonQuery();
            con.Close();

            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "msg", "alert('Producto actualizado correctamente')", true);
        }

        protected void Button5_Click(object sender, EventArgs e)
        {
            con.Open();

            string query = "DELETE FROM Product WHERE ProductID=?";
            OleDbCommand cmd = new OleDbCommand(query, con);
            cmd.Parameters.AddWithValue("?", int.Parse(txtProductP.Text));
            cmd.ExecuteNonQuery();
            con.Close();

            txtProductP.Text = "";
            txtCategoryP.Text = "";
            txtSupP.Text = "";
            txtproduct.Text = "";
            txtDescriP.Text = "";
            txtImageP.Text = "";
            txtPriceP.Text = "";
            txtnumberStock.Text = "";
            txtnumberOrder.Text = "";
            txtLevel.Text = "";

            ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "msg", "alert('Registro borrado y campos limpiados')", true);
        }

        protected void Button2_Click(object sender, EventArgs e)
        {

            txtProductP.Text = "";
            txtCategoryP.Text = "";
            txtSupP.Text = "";
            txtproduct.Text = "";
            txtDescriP.Text = "";
            txtImageP.Text = "";
            txtPriceP.Text = "";
            txtnumberStock.Text = "";
            txtnumberOrder.Text = "";
            txtLevel.Text = "";

            txtProductP.Focus();
        }

        protected void Button6_Click(object sender, EventArgs e)
        {
            con.Open();

            string query = "SELECT * FROM Product";

            OleDbDataAdapter da = new OleDbDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);
           
            GridView1.DataSource = dt;
            GridView1.DataBind();

            con.Close();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            con.Open();

            string query = "SELECT * FROM Product WHERE ProductID=?";
            OleDbCommand cmd = new OleDbCommand(query, con);

            cmd.Parameters.AddWithValue("?", int.Parse(txtProductP.Text));

            OleDbDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                txtCategoryP.Text = dr["CategoryID"].ToString();
                txtSupP.Text = dr["SupplierID"].ToString();
                txtproduct.Text = dr["Product"].ToString();
                txtDescriP.Text = dr["Description"].ToString();
                txtImageP.Text = dr["Image"].ToString();
                txtPriceP.Text = dr["Price"].ToString();
                txtnumberStock.Text = dr["NumberInStock"].ToString();
                txtnumberOrder.Text = dr["NumberOnOrder"].ToString();
                txtLevel.Text = dr["RecorderLevel"].ToString();
            }
            else
            {
                ScriptManager.RegisterClientScriptBlock(this, this.GetType(), "msg", "alert('Producto no encontrado')", true);
            }

            con.Close();
        }
    }
}