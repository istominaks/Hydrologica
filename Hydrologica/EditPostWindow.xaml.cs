using System;
using System.Data;
using System.Data.SqlClient;
using System.Windows;
using System.Windows.Controls;
using System.Xml.Linq;
using static System.Runtime.CompilerServices.RuntimeHelpers;

namespace Hydrologica
{
    public partial class EditPostWindow : Window
    {
        private int? _postId;

        public EditPostWindow(int? postId = null)
        {
            InitializeComponent();
            _postId = postId;
            Loaded += EditPostWindow_Loaded;
        }

        private async void EditPostWindow_Loaded(object sender, RoutedEventArgs e)
        {
            await LoadWaterObjects();

            if (_postId.HasValue)
            {
                Title = "Редактирование гидропоста";
                await LoadData();
            }
            else
            {
                Title = "Новый гидропост";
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

                cbWaterObject.Items.Clear();
                cbWaterObject.DisplayMemberPath = "Name";
                cbWaterObject.SelectedValuePath = "Id";
                cbWaterObject.ItemsSource = dt.DefaultView;

                if (dt.Rows.Count > 0)
                    cbWaterObject.SelectedIndex = 0;
            }
        }

        private async System.Threading.Tasks.Task LoadData()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                {
                    await conn.OpenAsync();
                    string query = "SELECT Name, WaterObjectId, Code, Latitude, Longitude FROM Posts WHERE Id = @id";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@id", _postId.Value);

                    using (SqlDataReader reader = await cmd.ExecuteReaderAsync())
                    {
                        if (await reader.ReadAsync())
                        {
                            txtName.Text = reader["Name"].ToString();
                            cbWaterObject.SelectedValue = reader["WaterObjectId"];
                            txtCode.Text = reader["Code"] != DBNull.Value ? reader["Code"].ToString() : "";
                            txtLat.Text = reader["Latitude"].ToString();
                            txtLon.Text = reader["Longitude"].ToString();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка загрузки: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private async void Save_Click(object sender, RoutedEventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtName.Text))
            {
                MessageBox.Show("Введите название поста.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (cbWaterObject.SelectedValue == null)
            {
                MessageBox.Show("Выберите водный объект.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            try
            {
                decimal? lat = null, lon = null;
                if (!string.IsNullOrWhiteSpace(txtLat.Text) && decimal.TryParse(txtLat.Text.Replace(".", ","), out decimal latVal))
                    lat = latVal;
                if (!string.IsNullOrWhiteSpace(txtLon.Text) && decimal.TryParse(txtLon.Text.Replace(".", ","), out decimal lonVal))
                    lon = lonVal;

                using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                {
                    await conn.OpenAsync();

                    if (_postId.HasValue)
                    {
                        string query = @"UPDATE Posts SET 
                                        Name = @name, WaterObjectId = @woId, 
                                        Code = @code, Latitude = @lat, Longitude = @lon 
                                        WHERE Id = @id";
                        SqlCommand cmd = new SqlCommand(query, conn);
                        cmd.Parameters.AddWithValue("@name", txtName.Text.Trim());
                        cmd.Parameters.AddWithValue("@woId", Convert.ToInt32(cbWaterObject.SelectedValue));
                        cmd.Parameters.AddWithValue("@code", string.IsNullOrWhiteSpace(txtCode.Text) ? (object)DBNull.Value : txtCode.Text.Trim());
                        cmd.Parameters.AddWithValue("@lat", (object)lat ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@lon", (object)lon ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@id", _postId.Value);
                        await cmd.ExecuteNonQueryAsync();
                    }
                    else
                    {
                        string query = @"INSERT INTO Posts (Name, WaterObjectId, Code, Latitude, Longitude) 
                                        VALUES (@name, @woId, @code, @lat, @lon)";
                        SqlCommand cmd = new SqlCommand(query, conn);
                        cmd.Parameters.AddWithValue("@name", txtName.Text.Trim());
                        cmd.Parameters.AddWithValue("@woId", Convert.ToInt32(cbWaterObject.SelectedValue));
                        cmd.Parameters.AddWithValue("@code", string.IsNullOrWhiteSpace(txtCode.Text) ? (object)DBNull.Value : txtCode.Text.Trim());
                        cmd.Parameters.AddWithValue("@lat", (object)lat ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@lon", (object)lon ?? DBNull.Value);
                        await cmd.ExecuteNonQueryAsync();
                    }
                }

                MessageBox.Show("Пост успешно сохранён!", "Информация", MessageBoxButton.OK, MessageBoxImage.Information);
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