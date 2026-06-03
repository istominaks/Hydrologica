using System;
using System.Data;
using System.Data.SqlClient;
using System.Windows;
using System.Windows.Controls;

namespace Hydrologica
{
    public partial class HydrologicalPostsWindow : Window
    {
        public HydrologicalPostsWindow()
        {
            InitializeComponent();
            Loaded += HydrologicalPostsWindow_Loaded;
        }

        private async void HydrologicalPostsWindow_Loaded(object sender, RoutedEventArgs e)
        {
            txtRole.Text = CurrentUser.Login;
            imgAvatar.Source = CurrentUser.GetAvatar();

            if (!CurrentUser.CanSeeAdminFeatures)
            {
                separatorAdmin.Visibility = Visibility.Collapsed;
                btnUsers.Visibility = Visibility.Collapsed;
                btnDataGen.Visibility = Visibility.Collapsed;
            }

            await LoadData();
        }

        private async System.Threading.Tasks.Task LoadData()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                {
                    await conn.OpenAsync();
                    string query = "SELECT p.Id, p.Name AS PostName, wo.Name AS WaterObjectName, p.Code, p.Latitude, p.Longitude FROM Posts p LEFT JOIN WaterObjects wo ON p.WaterObjectId = wo.Id ORDER BY p.Name";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);
                    dgPosts.ItemsSource = dt.DefaultView;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка загрузки: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void DataGrid_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            if (dgPosts.SelectedItem is DataRowView row)
            {
                string info = $"ВЫБРАН ГИДРОЛОГИЧЕСКИЙ ПОСТ:\n\nID: {row["Id"]}\nНазвание: {row["PostName"]}\nВодный объект: {row["WaterObjectName"]}\nКод: {row["Code"]}";
                MessageBox.Show(info, "Выбор гидропоста", MessageBoxButton.OK, MessageBoxImage.Information);
            }
        }

        private async void Add_Click(object sender, RoutedEventArgs e)
        {
            if (!CurrentUser.CanManageObjects)
            {
                MessageBox.Show("У вас нет прав для добавления постов.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            var win = new EditPostWindow();
            if (win.ShowDialog() == true)
            {
                await LoadData();
            }
        }

        private async void Edit_Click(object sender, RoutedEventArgs e)
        {
            if (!CurrentUser.CanManageObjects)
            {
                MessageBox.Show("У вас нет прав для редактирования постов.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (dgPosts.SelectedItem is DataRowView row)
            {
                int id = Convert.ToInt32(row["Id"]);
                var win = new EditPostWindow(id);
                if (win.ShowDialog() == true)
                {
                    await LoadData();
                }
            }
            else
            {
                MessageBox.Show("Выберите запись для редактирования.", "Предупреждение", MessageBoxButton.OK, MessageBoxImage.Warning);
            }
        }

        private async void Delete_Click(object sender, RoutedEventArgs e)
        {
            if (!CurrentUser.CanDelete)
            {
                MessageBox.Show("У вас нет прав для удаления постов.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (dgPosts.SelectedItem is DataRowView row)
            {
                int id = Convert.ToInt32(row["Id"]);
                string name = row["PostName"].ToString();

                var result = MessageBox.Show(
                    $"Удалить гидропост '{name}'?\n\nВсе связанные измерения также будут удалены!",
                    "Подтверждение удаления",
                    MessageBoxButton.YesNo,
                    MessageBoxImage.Warning);

                if (result == MessageBoxResult.Yes)
                {
                    try
                    {
                        using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                        {
                            await conn.OpenAsync();
                            SqlCommand cmd = new SqlCommand("DELETE FROM Posts WHERE Id = @id", conn);
                            cmd.Parameters.AddWithValue("@id", id);
                            await cmd.ExecuteNonQueryAsync();
                        }
                        await LoadData();
                        MessageBox.Show("Гидропост успешно удалён.", "Информация", MessageBoxButton.OK, MessageBoxImage.Information);
                    }
                    catch (Exception ex)
                    {
                        MessageBox.Show($"Ошибка при удалении: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                    }
                }
            }
            else
            {
                MessageBox.Show("Выберите запись для удаления.", "Предупреждение", MessageBoxButton.OK, MessageBoxImage.Warning);
            }
        }

        private void Measurements_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToMeasurements(this);
        private void Charts_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToCharts(this);
        private void Map_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToMap(this);
        private void WaterObjects_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToWaterObjects(this);
        private void Posts_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToPosts(this);
        private void Users_Click(object sender, RoutedEventArgs e)
        {
            if (CurrentUser.CanSeeAdminFeatures) NavigationHelper.NavigateToUsers(this);
            else MessageBox.Show("Доступно только администратору.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
        }
        private void DataGeneration_Click(object sender, RoutedEventArgs e)
        {
            if (CurrentUser.CanSeeAdminFeatures) NavigationHelper.NavigateToDataGeneration(this);
            else MessageBox.Show("Доступно только администратору.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
        }
        private void Logout_Click(object sender, RoutedEventArgs e) => NavigationHelper.Logout(this);
    }
}