using System;
using System.Data;
using System.Data.SqlClient;
using System.Windows;
using System.Windows.Controls;

namespace Hydrologica
{
    public partial class EditMeasurementWindow : Window
    {
        private int _measurementId;
        private DataRow _originalData;

        public EditMeasurementWindow(int measurementId)
        {
            InitializeComponent();
            _measurementId = measurementId;
            Loaded += EditMeasurementWindow_Loaded;
        }

        private async void EditMeasurementWindow_Loaded(object sender, RoutedEventArgs e)
        {
            await LoadData();
        }

        private async System.Threading.Tasks.Task LoadData()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                {
                    await conn.OpenAsync();
                    string query = "SELECT * FROM Measurements WHERE Id = @id";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@id", _measurementId);

                    SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        _originalData = dt.Rows[0];

                        // Загружаем водные объекты
                        await LoadWaterObjects();

                        // Загружаем посты
                        await LoadPosts();

                        // Заполняем форму
                        int woId = Convert.ToInt32(_originalData["WaterObjectId"]);
                        int postId = Convert.ToInt32(_originalData["PostId"]);

                        cbWaterObjects.SelectedValue = woId;
                        cbPosts.SelectedValue = postId;

                        // Небольшая задержка для установки значения
                        await System.Threading.Tasks.Task.Delay(100);

                        cbMeasurementType.Text = _originalData["MeasurementType"].ToString();
                        txtValue.Text = Convert.ToDecimal(_originalData["Value"]).ToString("F2");
                        dpMeasureDate.SelectedDate = Convert.ToDateTime(_originalData["MeasureDate"]).Date;

                        // Устанавливаем время
                        DateTime measureTime = Convert.ToDateTime(_originalData["MeasureDate"]);
                        txtTime.Text = $"{measureTime.Hour:D2}:{measureTime.Minute:D2}";
                    }
                    else
                    {
                        MessageBox.Show("Измерение не найдено.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                        DialogResult = false;
                        Close();
                    }
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка загрузки данных: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                DialogResult = false;
                Close();
            }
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
            }
        }

        private async void Save_Click(object sender, RoutedEventArgs e)
        {
            try
            {
                // Валидация
                if (cbWaterObjects.SelectedValue == null || cbPosts.SelectedValue == null)
                {
                    MessageBox.Show("Выберите водный объект и пост.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                if (!decimal.TryParse(txtValue.Text, out decimal value))
                {
                    MessageBox.Show("Введите корректное значение.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                if (!DateTime.TryParse(txtTime.Text, out DateTime time))
                {
                    MessageBox.Show("Введите корректное время (ЧЧ:ММ).", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                if (dpMeasureDate.SelectedDate == null)
                {
                    MessageBox.Show("Выберите дату.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                    return;
                }

                DateTime measureDate = dpMeasureDate.SelectedDate.Value.Date.AddHours(time.Hour).AddMinutes(time.Minute);

                using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                {
                    await conn.OpenAsync();
                    string query = @"UPDATE Measurements SET 
                                    WaterObjectId = @woId, 
                                    PostId = @postId, 
                                    MeasurementType = @type, 
                                    Value = @value, 
                                    MeasureDate = @date 
                                    WHERE Id = @id";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@woId", Convert.ToInt32(cbWaterObjects.SelectedValue));
                    cmd.Parameters.AddWithValue("@postId", Convert.ToInt32(cbPosts.SelectedValue));
                    cmd.Parameters.AddWithValue("@type", cbMeasurementType.Text);
                    cmd.Parameters.AddWithValue("@value", value);
                    cmd.Parameters.AddWithValue("@date", measureDate);
                    cmd.Parameters.AddWithValue("@id", _measurementId);

                    await cmd.ExecuteNonQueryAsync();
                }

                MessageBox.Show("Измерение успешно обновлено.", "Информация", MessageBoxButton.OK, MessageBoxImage.Information);
                DialogResult = true;
                Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка сохранения: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void Cancel_Click(object sender, RoutedEventArgs e)
        {
            DialogResult = false;
            Close();
        }
    }
}