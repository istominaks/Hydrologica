using System;
using System.Data.SqlClient;
using System.Windows;
using System.Windows.Controls;

namespace Hydrologica
{
    public partial class UserEditWindow : Window
    {
        private System.Data.DataRowView _row;

        public UserEditWindow(System.Data.DataRowView row)
        {
            InitializeComponent();
            _row = row;

            if (row != null)
            {
                Title = "Редактирование пользователя";
                txtLogin.Text = row["Login"].ToString();

                // БЕЗОПАСНОЕ получение пароля (если колонка существует)
                if (row.Row.Table.Columns.Contains("Password") && row["Password"] != DBNull.Value)
                {
                    txtPassword.Password = row["Password"].ToString();
                }
                else
                {
                    txtPassword.Password = "";
                }

                // Устанавливаем выбранную роль
                string role = row["Role"].ToString();
                if (cmbRole.Items.Count > 0)
                {
                    foreach (var item in cmbRole.Items)
                    {
                        var comboItem = item as ComboBoxItem;
                        if (comboItem != null && comboItem.Content.ToString() == role)
                        {
                            cmbRole.SelectedItem = comboItem;
                            break;
                        }
                    }
                }
            }
            else
            {
                Title = "Новый пользователь";
                if (cmbRole.Items.Count > 0)
                    cmbRole.SelectedIndex = 0;
            }
        }

        private void Save_Click(object sender, RoutedEventArgs e)
        {
            string login = txtLogin.Text.Trim();
            string password = txtPassword.Password;

            // Получаем значение роли из ComboBoxItem
            string role = null;
            var selectedItem = cmbRole.SelectedItem as ComboBoxItem;
            if (selectedItem != null)
                role = selectedItem.Content.ToString();

            if (string.IsNullOrEmpty(login) || string.IsNullOrEmpty(password) || string.IsNullOrEmpty(role))
            {
                MessageBox.Show("Заполните все поля.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                {
                    conn.Open();

                    if (_row == null)
                    {
                        // Добавление нового пользователя
                        using (SqlCommand cmd = new SqlCommand(
                            "INSERT INTO Users (Login, Password, Role) VALUES (@l, @p, @r)", conn))
                        {
                            cmd.Parameters.AddWithValue("@l", login);
                            cmd.Parameters.AddWithValue("@p", password);
                            cmd.Parameters.AddWithValue("@r", role);
                            cmd.ExecuteNonQuery();
                        }
                    }
                    else
                    {
                        // Редактирование существующего
                        int id = Convert.ToInt32(_row["Id"]);
                        using (SqlCommand cmd = new SqlCommand(
                            "UPDATE Users SET Login=@l, Password=@p, Role=@r WHERE Id=@id", conn))
                        {
                            cmd.Parameters.AddWithValue("@l", login);
                            cmd.Parameters.AddWithValue("@p", password);
                            cmd.Parameters.AddWithValue("@r", role);
                            cmd.Parameters.AddWithValue("@id", id);
                            cmd.ExecuteNonQuery();
                        }
                    }
                }
                DialogResult = true;
                Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void Cancel_Click(object sender, RoutedEventArgs e)
        {
            DialogResult = false;
            Close();
        }
    }
}