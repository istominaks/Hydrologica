using System;
using System.Data;
using System.Data.SqlClient;
using System.Windows;
using System.Xml.Linq;

namespace Hydrologica
{
    public partial class EditWaterObjectWindow : Window
    {
        private int? _objectId;

        public EditWaterObjectWindow(int? objectId = null)
        {
            InitializeComponent();
            _objectId = objectId;
            Loaded += EditWaterObjectWindow_Loaded;
        }

        private void EditWaterObjectWindow_Loaded(object sender, RoutedEventArgs e)
        {
            if (_objectId.HasValue)
            {
                Title = "Редактирование водного объекта";
                LoadData();
            }
            else
            {
                Title = "Новый водный объект";
                cmbType.SelectedIndex = 0;
            }
        }

        private void LoadData()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                {
                    conn.Open();
                    string query = "SELECT Name, Type, Latitude, Longitude, Description FROM WaterObjects WHERE Id = @id";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@id", _objectId.Value);

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            txtName.Text = reader["Name"].ToString();
                            cmbType.Text = reader["Type"].ToString();
                            txtLat.Text = reader["Latitude"].ToString();
                            txtLon.Text = reader["Longitude"].ToString();
                            txtDescription.Text = reader["Description"] != DBNull.Value ? reader["Description"].ToString() : "";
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
                MessageBox.Show("Введите название объекта.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            if (cmbType.SelectedItem == null)
            {
                MessageBox.Show("Выберите тип объекта.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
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

                    if (_objectId.HasValue)
                    {
                        string query = @"UPDATE WaterObjects SET 
                                        Name = @name, Type = @type, 
                                        Latitude = @lat, Longitude = @lon, 
                                        Description = @desc 
                                        WHERE Id = @id";
                        SqlCommand cmd = new SqlCommand(query, conn);
                        cmd.Parameters.AddWithValue("@name", txtName.Text.Trim());
                        cmd.Parameters.AddWithValue("@type", cmbType.Text);
                        cmd.Parameters.AddWithValue("@lat", (object)lat ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@lon", (object)lon ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@desc", string.IsNullOrWhiteSpace(txtDescription.Text) ? (object)DBNull.Value : txtDescription.Text.Trim());
                        cmd.Parameters.AddWithValue("@id", _objectId.Value);
                        await cmd.ExecuteNonQueryAsync();
                    }
                    else
                    {
                        string query = @"INSERT INTO WaterObjects (Name, Type, Latitude, Longitude, Description) 
                                        VALUES (@name, @type, @lat, @lon, @desc)";
                        SqlCommand cmd = new SqlCommand(query, conn);
                        cmd.Parameters.AddWithValue("@name", txtName.Text.Trim());
                        cmd.Parameters.AddWithValue("@type", cmbType.Text);
                        cmd.Parameters.AddWithValue("@lat", (object)lat ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@lon", (object)lon ?? DBNull.Value);
                        cmd.Parameters.AddWithValue("@desc", string.IsNullOrWhiteSpace(txtDescription.Text) ? (object)DBNull.Value : txtDescription.Text.Trim());
                        await cmd.ExecuteNonQueryAsync();
                    }
                }

                MessageBox.Show("Объект успешно сохранён!", "Информация", MessageBoxButton.OK, MessageBoxImage.Information);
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