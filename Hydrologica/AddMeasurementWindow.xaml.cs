using System;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Windows;
using System.Windows.Controls;

namespace Hydrologica
{
    public partial class AddMeasurementWindow : Window
    {
        public AddMeasurementWindow()
        {
            InitializeComponent();
            Loaded += AddMeasurementWindow_Loaded;
        }

        private async void AddMeasurementWindow_Loaded(object sender, RoutedEventArgs e)
        {

            await LoadWaterObjects();
            await LoadPosts();
            LoadMeasurementTypes();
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
                cbWaterObjects.DisplayMemberPath = "Name";
                cbWaterObjects.SelectedValuePath = "Id";
                cbWaterObjects.ItemsSource = dt.DefaultView;

                if (dt.Rows.Count > 0)
                    cbWaterObjects.SelectedIndex = 0;
            }
        }

        private async System.Threading.Tasks.Task LoadPosts()
        {
            using (SqlConnection conn = new SqlConnection(App.ConnectionString))
            {
                await conn.OpenAsync();
                SqlCommand cmd = new SqlCommand("SELECT Id, Name FROM Posts ORDER BY Name", conn);
                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                adapter.Fill(dt);

                cbPosts.Items.Clear();
                cbPosts.DisplayMemberPath = "Name";
                cbPosts.SelectedValuePath = "Id";
                cbPosts.ItemsSource = dt.DefaultView;

                if (dt.Rows.Count > 0)
                    cbPosts.SelectedIndex = 0;
            }
        }

        private void LoadMeasurementTypes()
        {
            cbMeasurementType.Items.Clear();
            cbMeasurementType.Items.Add("Уровень воды");
            cbMeasurementType.Items.Add("Температура воды");
            cbMeasurementType.Items.Add("Скорость течения");
            cbMeasurementType.Items.Add("Мутность");
            cbMeasurementType.Items.Add("Расход воды");
            cbMeasurementType.Items.Add("Химический состав");
            cbMeasurementType.SelectedIndex = 0;
        }

        private async void Save_Click(object sender, RoutedEventArgs e)
        {
            if (!CurrentUser.CanEdit)
            {
                MessageBox.Show("У вас нет прав для добавления измерений.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            // Валидация
            if (cbWaterObjects.SelectedValue == null)
            {
                MessageBox.Show("Выберите водный объект.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (cbPosts.SelectedValue == null)
            {
                MessageBox.Show("Выберите пост.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (cbMeasurementType.SelectedItem == null)
            {
                MessageBox.Show("Выберите тип измерения.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (!decimal.TryParse(txtValue.Text.Replace(".", ","), out decimal value))
            {
                MessageBox.Show("Введите корректное значение измерения.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            DateTime measureDate;
            if (dpMeasureDate.SelectedDate == null)
            {
                MessageBox.Show("Выберите дату измерения.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (!TimeSpan.TryParse(txtTime.Text, out TimeSpan timeSpan))
            {
                MessageBox.Show("Введите корректное время (ЧЧ:ММ).", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            measureDate = dpMeasureDate.SelectedDate.Value.Date.Add(timeSpan);

            try
            {
                using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                {
                    await conn.OpenAsync();
                    string query = @"INSERT INTO Measurements 
                                    (WaterObjectId, PostId, MeasurementType, Value, MeasureDate, UserId, CreatedAt) 
                                    VALUES (@woId, @pId, @type, @val, @date, @userId, GETDATE())";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@woId", Convert.ToInt32(cbWaterObjects.SelectedValue));
                    cmd.Parameters.AddWithValue("@pId", Convert.ToInt32(cbPosts.SelectedValue));
                    cmd.Parameters.AddWithValue("@type", cbMeasurementType.SelectedItem.ToString());
                    cmd.Parameters.AddWithValue("@val", value);
                    cmd.Parameters.AddWithValue("@date", measureDate);
                    cmd.Parameters.AddWithValue("@userId", CurrentUser.Id);

                    await cmd.ExecuteNonQueryAsync();
                }

                MessageBox.Show("Измерение успешно добавлено!", "Информация", MessageBoxButton.OK, MessageBoxImage.Information);
                DialogResult = true;
                Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка при сохранении: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void Cancel_Click(object sender, RoutedEventArgs e)
        {
            DialogResult = false;
            Close();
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