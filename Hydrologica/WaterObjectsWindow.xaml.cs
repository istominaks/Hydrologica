using System;
using System.Data;
using System.Data.SqlClient;
using System.Windows;
using System.Windows.Controls;

namespace Hydrologica
{
    public partial class WaterObjectsWindow : Window
    {
        public WaterObjectsWindow()
        {
            InitializeComponent();
            Loaded += WaterObjectsWindow_Loaded;
        }

        private async void WaterObjectsWindow_Loaded(object sender, RoutedEventArgs e)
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
                    string query = "SELECT Id, Name, Type, Latitude, Longitude, Description FROM WaterObjects ORDER BY Name";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);
                    dgWaterObjects.ItemsSource = dt.DefaultView;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка загрузки: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void DataGrid_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            if (dgWaterObjects.SelectedItem is DataRowView row)
            {
                string info = $"ВЫБРАН ВОДНЫЙ ОБЪЕКТ:\n\nID: {row["Id"]}\nНазвание: {row["Name"]}\nТип: {row["Type"]}\nКоординаты: {row["Latitude"]}, {row["Longitude"]}";
                MessageBox.Show(info, "Выбор водного объекта", MessageBoxButton.OK, MessageBoxImage.Information);
            }
        }

        private async void Add_Click(object sender, RoutedEventArgs e)
        {
            if (!CurrentUser.CanManageObjects)
            {
                MessageBox.Show("У вас нет прав для добавления объектов.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            var win = new EditWaterObjectWindow();
            if (win.ShowDialog() == true)
            {
                await LoadData();
            }
        }

        private async void Edit_Click(object sender, RoutedEventArgs e)
        {
            if (!CurrentUser.CanManageObjects)
            {
                MessageBox.Show("У вас нет прав для редактирования объектов.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (dgWaterObjects.SelectedItem is DataRowView row)
            {
                int id = Convert.ToInt32(row["Id"]);
                var win = new EditWaterObjectWindow(id);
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
                MessageBox.Show("У вас нет прав для удаления объектов.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (dgWaterObjects.SelectedItem is DataRowView row)
            {
                int id = Convert.ToInt32(row["Id"]);
                string name = row["Name"].ToString();

                var result = MessageBox.Show(
                    $"Удалить водный объект '{name}'?\n\nВсе связанные посты и измерения также будут удалены!",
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
                            SqlCommand cmd = new SqlCommand("DELETE FROM WaterObjects WHERE Id = @id", conn);
                            cmd.Parameters.AddWithValue("@id", id);
                            await cmd.ExecuteNonQueryAsync();
                        }
                        await LoadData();
                        MessageBox.Show("Водный объект успешно удалён.", "Информация", MessageBoxButton.OK, MessageBoxImage.Information);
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