using System;
using System.ComponentModel;
using System.Data.SqlClient;
using System.Web.Configuration;

namespace MCPMaestrasIperc.DB
{

    internal class DBConexion : Component
    {
        private string xSqlRead = "";
        private string xSqlWrite = "";
        private string xSrvApps = "";
        private string xSrvPer = "";
        private string xSrvDB = "BD_SSOIPERC";
        private string mUserR = "User Id=sa_outsystems;Password=s4_09tsyst3m$14;";
        private string mUserW = "User Id=sa_outsystems;Password=s4_09tsyst3m$14;";
        private SqlConnection oCn = new SqlConnection();
        private Container components;

        public DBConexion(IContainer container)
        {
            container.Add((IComponent)this);
            InitializeComponent();
            xSrvApps = SQLServerName();
        }

        public DBConexion()
        {
            InitializeComponent();
            xSrvApps = SQLServerName();
        }


        /// <summary>Abre conexion en modo lectura (SELECT / consultas). Una sola apertura por uso.</summary>
        public SqlConnection AbrirModoLectura()
        {
            oCn = new SqlConnection();
            if (xSrvApps != "")
            {
                xSqlRead = "Data Source=" + xSrvApps + ";Initial Catalog=" + xSrvDB + ";" + mUserR + "Connection Timeout=50;";
                oCn.ConnectionString = xSqlRead;
                oCn.Open();
            }
            return oCn;
        }

        /// <summary>Abre conexion en modo escritura (INSERT/UPDATE/DELETE), usada dentro de transaccion.</summary>
        public SqlConnection AbrirModoEscritura()
        {
            oCn = new SqlConnection();
            xSqlWrite = "Data Source=" + xSrvApps + ";Initial Catalog=" + xSrvDB + ";" + mUserW + "Connection Timeout=30;";
            oCn.ConnectionString = xSqlWrite;
            oCn.Open();
            return oCn;
        }

        private void InitializeComponent() => components = new Container();

        protected override void Dispose(bool disposing)
        {
            if (disposing && components != null)
                components.Dispose();
            if (oCn != null)
            {
                oCn.Close();
                oCn.Dispose();
            }
            base.Dispose(disposing);
        }

        /// <summary>Lee el nombre/host del servidor SQL desde Web.config AppSettings["SQLServerName"].</summary>
        public string SQLServerName()
        {
            string servidor = WebConfigurationManager.AppSettings["SQLServerName"];
            if (string.IsNullOrEmpty(servidor))
                System.Diagnostics.Debug.WriteLine("ALERTA! No se encontro SQLServerName en Web.config");
            return servidor;
        }

    }
}
