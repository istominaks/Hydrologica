using System;
using System.Data;
using System.Data.SqlClient;
using System.Windows;

namespace Hydrologica
{
    public partial class UsersWindow : Window
    {
        public UsersWindow()
        {
            InitializeComponent();
            Loaded += UsersWindow_Loaded;
        }

        private void UsersWindow_Loaded(object sender, RoutedEventArgs e)
        {
            txtRole.Text = CurrentUser.Login;
            imgAvatar.Source = CurrentUser.GetAvatar();

            if (!CurrentUser.CanSeeAdminFeatures)
            {
                separatorAdmin.Visibility = Visibility.Collapsed;
                btnUsers.Visibility = Visibility.Collapsed;
                btnDataGen.Visibility = Visibility.Collapsed;
            }

            LoadUsers();
        }

        private void LoadUsers()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                {
                    conn.Open();
                    // ДОБАВЛЕНО: Password в SELECT
                    string query = "SELECT Id, Login, Password, Role FROM Users ORDER BY Login";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);
                    dgUsers.ItemsSource = dt.DefaultView;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка загрузки: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void Add_Click(object sender, RoutedEventArgs e)
        {
            if (!CurrentUser.CanEdit) { MessageBox.Show("Гость не может изменять данные.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning); return; }

            var win = new UserEditWindow(null);
            win.Owner = this;
            if (win.ShowDialog() == true) LoadUsers();
        }

        private void Edit_Click(object sender, RoutedEventArgs e)
        {
            if (!CurrentUser.CanEdit) { MessageBox.Show("Гость не может изменять данные.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning); return; }
            if (dgUsers.SelectedItem is DataRowView row)
            {
                var win = new UserEditWindow(row);
                win.Owner = this;
                if (win.ShowDialog() == true) LoadUsers();
            }
            else
                MessageBox.Show("Выберите запись.", "Предупреждение", MessageBoxButton.OK, MessageBoxImage.Warning);
        }

        private void Delete_Click(object sender, RoutedEventArgs e)
        {
            if (!CurrentUser.CanEdit) { MessageBox.Show("Гость не может изменять данные.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning); return; }

            if (dgUsers.SelectedItem is DataRowView row)
            {
                int id = Convert.ToInt32(row["Id"]);
                string login = row["Login"].ToString();

                if (CurrentUser.Login == login)
                {
                    MessageBox.Show("Нельзя удалить самого себя.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                if (MessageBox.Show($"Удалить пользователя '{login}'?", "Подтверждение", MessageBoxButton.YesNo, MessageBoxImage.Question) == MessageBoxResult.Yes)
                {
                    try
                    {
                        using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                        {
                            conn.Open();
                            SqlCommand cmd = new SqlCommand("DELETE FROM Users WHERE Id = @id", conn);
                            cmd.Parameters.AddWithValue("@id", id);
                            cmd.ExecuteNonQuery();
                        }
                        LoadUsers();
                    }
                    catch (Exception ex)
                    {
                        MessageBox.Show($"Ошибка удаления: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                    }
                }
            }
            else
            {
                MessageBox.Show("Выберите запись.", "Предупреждение", MessageBoxButton.OK, MessageBoxImage.Warning);
            }
        }

        private void Measurements_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToMeasurements(this);
        private void Charts_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToCharts(this);
        private void Map_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToMap(this);
        private void WaterObjects_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToWaterObjects(this);
        private void Posts_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToPosts(this);
        private void Users_Click(object sender, RoutedEventArgs e) { }
        private void DataGeneration_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToDataGeneration(this);
        private void Logout_Click(object sender, RoutedEventArgs e) => NavigationHelper.Logout(this);
    }
}