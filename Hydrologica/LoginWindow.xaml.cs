using System.Data.SqlClient;
using System.Windows;

namespace Hydrologica
{
    public partial class LoginWindow : Window
    {
        public LoginWindow()
        {
            InitializeComponent();
            txtPassword.KeyDown += (s, e) => { if (e.Key == System.Windows.Input.Key.Enter) Login_Click(this, e); };
        }

        private void GuestLogin_Click(object sender, RoutedEventArgs e)
        {
            CurrentUser.SetAsGuest();
            OpenMainWindow();
        }

        private void Login_Click(object sender, RoutedEventArgs e)
        {
            string login = txtLogin.Text.Trim();
            string password = txtPassword.Password;

            if (string.IsNullOrEmpty(login) || string.IsNullOrEmpty(password))
            {
                MessageBox.Show("Введите логин и пароль.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                {
                    conn.Open();
                    string query = "SELECT Id, Login, Role FROM Users WHERE Login = @login AND Password = @password";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@login", login);
                        cmd.Parameters.AddWithValue("@password", password);
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                int id = reader.GetInt32(0);
                                string role = reader.GetString(2);

                                if (role == "Admin")
                                    CurrentUser.SetAsAdmin(id, login);
                                else if (role == "Hydrologist")
                                    CurrentUser.SetAsHydrologist(id, login);
                                else if (role == "Operator")
                                    CurrentUser.SetAsOperator(id, login);
                                else
                                {
                                    MessageBox.Show($"Неизвестная роль: {role}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                                    return;
                                }

                                OpenMainWindow();
                            }
                            else
                            {
                                MessageBox.Show("Неверный логин или пароль!\n\nТестовые аккаунты:\nadmin / admin\nhydrolog / hydrolog\noperator / operator",
                                    "Ошибка входа", MessageBoxButton.OK, MessageBoxImage.Error);
                            }
                        }
                    }
                }
            }
            catch (SqlException ex)
            {
                MessageBox.Show($"Ошибка подключения к БД: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void OpenMainWindow()
        {
            MainWindow mainWindow = new MainWindow();
            mainWindow.Show();
            this.Close();
        }
    }
}