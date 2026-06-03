using System;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Windows;
using System.Windows.Controls;

namespace Hydrologica
{
    public partial class MeasurementsWindow : Window
    {
        public class WaterObjectItem { public int Id { get; set; } public string Name { get; set; } }
        public class PostItem { public int Id { get; set; } public string Name { get; set; } public int WaterObjectId { get; set; } }
        private bool _isFullyLoaded = false;

        public MeasurementsWindow()
        {
            InitializeComponent();
            Loaded += MeasurementsWindow_Loaded;
        }

        private async void MeasurementsWindow_Loaded(object sender, RoutedEventArgs e)
        {
            txtRole.Text = CurrentUser.Login;
            imgAvatar.Source = CurrentUser.GetAvatar();

            if (!CurrentUser.CanSeeAdminFeatures)
            {
                separatorAdmin.Visibility = Visibility.Collapsed;
                btnUsers.Visibility = Visibility.Collapsed;
                btnDataGen.Visibility = Visibility.Collapsed;
            }

            await LoadWaterObjects();
            await LoadPosts();
            await LoadMeasurements(null, null, null, null, null);
            _isFullyLoaded = true;
        }

        private async System.Threading.Tasks.Task LoadWaterObjects()
        {
            using (SqlConnection conn = new SqlConnection(App.ConnectionString))
            {
                await conn.OpenAsync();
                SqlCommand cmd = new SqlCommand("SELECT Id, Name FROM WaterObjects ORDER BY Name", conn);
                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adapter.Fill(dt);
                cbWaterObjects.Items.Clear();
                cbWaterObjects.Items.Add(new WaterObjectItem { Id = 0, Name = "-- Выберите объект --" });
                foreach (DataRow row in dt.Rows)
                    cbWaterObjects.Items.Add(new WaterObjectItem { Id = Convert.ToInt32(row["Id"]), Name = row["Name"].ToString() });
                cbWaterObjects.SelectedIndex = 0;
            }
        }

        private async System.Threading.Tasks.Task LoadPosts()
        {
            using (SqlConnection conn = new SqlConnection(App.ConnectionString))
            {
                await conn.OpenAsync();
                SqlCommand cmd = new SqlCommand("SELECT Id, Name, WaterObjectId FROM Posts ORDER BY Name", conn);
                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adapter.Fill(dt);
                cbPosts.Items.Clear();
                cbPosts.Items.Add(new PostItem { Id = 0, Name = "-- Выберите пост --", WaterObjectId = 0 });
                foreach (DataRow row in dt.Rows)
                    cbPosts.Items.Add(new PostItem { Id = Convert.ToInt32(row["Id"]), Name = row["Name"].ToString(), WaterObjectId = Convert.ToInt32(row["WaterObjectId"]) });
                cbPosts.SelectedIndex = 0;
            }
        }

        private async void WaterObjects_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            if (!_isFullyLoaded) return;
            var obj = cbWaterObjects.SelectedItem as WaterObjectItem;
            if (obj == null) return;

            if (obj.Id > 0)
            {
                await FilterPostsByWaterObject(obj.Id);
                await ApplyFilters(obj.Id, null);
            }
            else
            {
                await LoadPosts();
                await ApplyFilters(null, null);
            }
        }

        private async void Posts_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            if (!_isFullyLoaded) return;
            var post = cbPosts.SelectedItem as PostItem;
            if (post == null) return;

            int? woId = (cbWaterObjects.SelectedItem as WaterObjectItem)?.Id > 0 ? (cbWaterObjects.SelectedItem as WaterObjectItem).Id : (int?)null;
            int? postId = post.Id > 0 ? post.Id : (int?)null;
            await ApplyFilters(woId, postId);
        }

        private async void MeasurementType_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            if (!_isFullyLoaded) return;
            await ApplyFilters(null, null);
        }

        private async void ResetFilters_Click(object sender, RoutedEventArgs e)
        {
            dpDateFrom.SelectedDate = null;
            dpDateTo.SelectedDate = null;
            cbWaterObjects.SelectedIndex = 0;
            cbPosts.SelectedIndex = 0;
            cbMeasurementType.SelectedIndex = 0;
            await LoadPosts();
            await LoadMeasurements(null, null, null, null, null);
        }

        private async System.Threading.Tasks.Task FilterPostsByWaterObject(int waterObjectId)
        {
            cbPosts.Items.Clear();
            cbPosts.Items.Add(new PostItem { Id = 0, Name = "-- Выберите пост --", WaterObjectId = 0 });
            if (waterObjectId > 0)
            {
                using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                {
                    await conn.OpenAsync();
                    SqlCommand cmd = new SqlCommand("SELECT Id, Name, WaterObjectId FROM Posts WHERE WaterObjectId = @woId ORDER BY Name", conn);
                    cmd.Parameters.AddWithValue("@woId", waterObjectId);
                    SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);
                    foreach (DataRow row in dt.Rows)
                        cbPosts.Items.Add(new PostItem { Id = Convert.ToInt32(row["Id"]), Name = row["Name"].ToString(), WaterObjectId = Convert.ToInt32(row["WaterObjectId"]) });
                }
            }
            cbPosts.SelectedIndex = 0;
        }

        private async System.Threading.Tasks.Task ApplyFilters(int? waterObjectId, int? postId)
        {
            DateTime? dateFrom = dpDateFrom.SelectedDate;
            DateTime? dateTo = dpDateTo.SelectedDate;
            string measurementType = cbMeasurementType.SelectedItem is ComboBoxItem item && item.Content.ToString() != "-- Все типы --" ? item.Content.ToString() : null;
            await LoadMeasurements(waterObjectId, postId, dateFrom, dateTo, measurementType);
        }

        private async System.Threading.Tasks.Task LoadMeasurements(int? waterObjectId, int? postId, DateTime? dateFrom, DateTime? dateTo, string measurementType)
        {
            using (SqlConnection conn = new SqlConnection(App.ConnectionString))
            {
                await conn.OpenAsync();
                string query = @"SELECT m.Id, wo.Name AS WaterObject, p.Name AS Post, m.MeasurementType AS [Type], m.Value, m.MeasureDate AS [Date], u.Login AS [User] 
                                 FROM Measurements m 
                                 LEFT JOIN WaterObjects wo ON m.WaterObjectId = wo.Id 
                                 LEFT JOIN Posts p ON m.PostId = p.Id 
                                 LEFT JOIN Users u ON m.UserId = u.Id 
                                 WHERE 1=1";

                if (waterObjectId.HasValue && waterObjectId.Value > 0)
                {
                    query += " AND m.WaterObjectId = @woId";
                }
                if (postId.HasValue && postId.Value > 0)
                {
                    query += " AND m.PostId = @postId";
                }
                if (dateFrom.HasValue)
                {
                    query += " AND m.MeasureDate >= @dateFrom";
                }
                if (dateTo.HasValue)
                {
                    query += " AND m.MeasureDate < @dateTo";
                }
                if (!string.IsNullOrEmpty(measurementType))
                {
                    query += " AND m.MeasurementType = @measurementType";
                }
                query += " ORDER BY m.MeasureDate DESC";

                SqlCommand cmd = new SqlCommand(query, conn);
                if (waterObjectId.HasValue && waterObjectId.Value > 0)
                    cmd.Parameters.AddWithValue("@woId", waterObjectId.Value);
                if (postId.HasValue && postId.Value > 0)
                    cmd.Parameters.AddWithValue("@postId", postId.Value);
                if (dateFrom.HasValue)
                    cmd.Parameters.AddWithValue("@dateFrom", dateFrom.Value);
                if (dateTo.HasValue)
                    cmd.Parameters.AddWithValue("@dateTo", dateTo.Value.AddDays(1));
                if (!string.IsNullOrEmpty(measurementType))
                    cmd.Parameters.AddWithValue("@measurementType", measurementType);

                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adapter.Fill(dt);
                dgMeasurements.ItemsSource = dt.DefaultView;
            }
        }

        private async void Add_Click(object sender, RoutedEventArgs e)
        {
            if (!CurrentUser.CanEdit) { MessageBox.Show("Гость не может изменять данные.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning); return; }

            var win = new AddMeasurementWindow();
            if (win.ShowDialog() == true)
            {
                await ApplyFilters(null, null);
            }
        }

        private async void Edit_Click(object sender, RoutedEventArgs e)
        {
            if (!CurrentUser.CanEdit) { MessageBox.Show("Гость не может изменять данные.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning); return; }

            if (dgMeasurements.SelectedItem is DataRowView row)
            {
                int id = Convert.ToInt32(row["Id"]);
                var win = new EditMeasurementWindow(id);
                if (win.ShowDialog() == true)
                {
                    await ApplyFilters(null, null);
                }
            }
            else
            {
                MessageBox.Show("Выберите измерение для редактирования.", "Предупреждение", MessageBoxButton.OK, MessageBoxImage.Warning);
            }
        }

        private async void Delete_Click(object sender, RoutedEventArgs e)
        {
            if (!CurrentUser.CanDelete) { MessageBox.Show("У вас нет прав для удаления измерений.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning); return; }

            if (dgMeasurements.SelectedItem is DataRowView row)
            {
                int id = Convert.ToInt32(row["Id"]);
                string type = row["Type"].ToString();
                DateTime date = Convert.ToDateTime(row["Date"]);

                var result = MessageBox.Show(
                    $"Удалить измерение?\n\nТип: {type}\nДата: {date:dd.MM.yyyy HH:mm}",
                    "Подтверждение удаления",
                    MessageBoxButton.YesNo,
                    MessageBoxImage.Question);

                if (result == MessageBoxResult.Yes)
                {
                    try
                    {
                        using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                        {
                            await conn.OpenAsync();
                            SqlCommand cmd = new SqlCommand("DELETE FROM Measurements WHERE Id = @id", conn);
                            cmd.Parameters.AddWithValue("@id", id);
                            await cmd.ExecuteNonQueryAsync();
                        }
                        await ApplyFilters(null, null);
                        MessageBox.Show("Измерение успешно удалено.", "Информация", MessageBoxButton.OK, MessageBoxImage.Information);
                    }
                    catch (Exception ex)
                    {
                        MessageBox.Show($"Ошибка при удалении: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                    }
                }
            }
            else
            {
                MessageBox.Show("Выберите измерение для удаления.", "Предупреждение", MessageBoxButton.OK, MessageBoxImage.Warning);
            }
        }

        private void Chart_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToCharts(this);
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