using System.Configuration;
using System.Data.SqlClient;
using System.Windows;

namespace Hydrologica
{
    public partial class App : Application
    {
        public static string ConnectionString =
            @"Data Source=TASHIROTH\DIE;Initial Catalog=HydrologicaDB;Integrated Security=True";

        protected override void OnStartup(StartupEventArgs e)
        {
            base.OnStartup(e);

            // Запуск приложения с окна входа
            LoginWindow loginWindow = new LoginWindow();
            loginWindow.Show();
        }
    }
}