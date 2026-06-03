using System;
using System.ComponentModel;
using System.Data.SqlClient;
using System.Globalization;
using System.Text.RegularExpressions;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Input;
using Hydrologica.Helpers;

namespace Hydrologica
{
    public partial class DataGenerationWindow : Window
    {
        public DataGenerationWindow()
        {
            InitializeComponent();
            Loaded += DataGenerationWindow_Loaded;
        }

        private void DataGenerationWindow_Loaded(object sender, RoutedEventArgs e)
        {
            txtRole.Text = CurrentUser.Login;
            imgAvatar.Source = CurrentUser.GetAvatar();

            if (!CurrentUser.CanSeeAdminFeatures)
            {
                separatorAdmin.Visibility = Visibility.Collapsed;
                btnUsers.Visibility = Visibility.Collapsed;
                btnDataGen.Visibility = Visibility.Collapsed;
            }
        }

        private async void Generate_Click(object sender, RoutedEventArgs e)
        {
            if (!CurrentUser.CanSeeAdminFeatures) { MessageBox.Show("Доступно только администратору.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning); return; }

            if (!TryParseInput(out int count, out DateTime dateStart, out DateTime dateEnd, out int? waterObjectId, out int? postId, out string error))
            {
                MessageBox.Show(error, "Ошибка ввода", MessageBoxButton.OK, MessageBoxImage.Warning);
                return;
            }

            btnGenerate.IsEnabled = false;
            pbProgress.Visibility = Visibility.Visible;
            txtProgressStatus.Visibility = Visibility.Visible;
            txtProgressStatus.Text = "Подключение к БД...";

            try
            {
                var progress = new Progress<int>(value =>
                {
                    pbProgress.Value = Math.Min(value * 100 / count, 100);
                    txtProgressStatus.Text = $"Сгенерировано: {value} из {count} записей...";
                });

                int generated = await DataGenerator.GenerateAsync(count, dateStart, dateEnd, waterObjectId, postId, App.ConnectionString, progress);

                pbProgress.Value = 100;
                txtProgressStatus.Text = "Готово!";
                MessageBox.Show($"✅ Успешно сгенерировано {generated} записей!\nДанные добавлены в таблицу Measurements.", "Генерация завершена", MessageBoxButton.OK, MessageBoxImage.Information);
            }
            catch (SqlException sqlEx)
            {
                txtProgressStatus.Text = "Ошибка БД";
                MessageBox.Show($"❌ Ошибка базы данных:\n{sqlEx.Message}", "Ошибка SQL", MessageBoxButton.OK, MessageBoxImage.Error);
            }
            catch (Exception ex)
            {
                txtProgressStatus.Text = "Ошибка";
                MessageBox.Show($"❌ Ошибка: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
            finally
            {
                btnGenerate.IsEnabled = true;
            }
        }

        private bool TryParseInput(out int count, out DateTime dateStart, out DateTime dateEnd, out int? waterObjectId, out int? postId, out string error)
        {
            count = 0; dateStart = DateTime.MinValue; dateEnd = DateTime.MinValue; waterObjectId = null; postId = null; error = string.Empty;

            if (!int.TryParse(txtCount.Text, out count) || count <= 0 || count > 100000) { error = "Введите корректное количество записей (1 - 100 000)"; return false; }
            var culture = new CultureInfo("ru-RU");
            if (!DateTime.TryParse(txtDateStart.Text, culture, DateTimeStyles.None, out dateStart)) { error = "Неверный формат даты начала (ожидается ДД.ММ.ГГГГ)"; return false; }
            if (!DateTime.TryParse(txtDateEnd.Text, culture, DateTimeStyles.None, out dateEnd)) { error = "Неверный формат даты окончания (ожидается ДД.ММ.ГГГГ)"; return false; }
            if (dateStart >= dateEnd) { error = "Дата начала должна быть раньше даты окончания"; return false; }

            if (!string.IsNullOrWhiteSpace(txtWaterObjectId.Text)) { if (int.TryParse(txtWaterObjectId.Text, out int woId) && woId > 0) waterObjectId = woId; else { error = "Неверный ID водного объекта"; return false; } }
            if (!string.IsNullOrWhiteSpace(txtPostId.Text)) { if (int.TryParse(txtPostId.Text, out int pId) && pId > 0) postId = pId; else { error = "Неверный ID поста"; return false; } }
            return true;
        }

        private void Cancel_Click(object sender, RoutedEventArgs e) => this.Close();
        private void NumbersOnly_PreviewTextInput(object sender, TextCompositionEventArgs e) => e.Handled = !Regex.IsMatch(e.Text, "^[0-9]+$");

        private void Measurements_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToMeasurements(this);
        private void Charts_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToCharts(this);
        private void Map_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToMap(this);
        private void WaterObjects_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToWaterObjects(this);
        private void Posts_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToPosts(this);
        private void Users_Click(object sender, RoutedEventArgs e) { if (CurrentUser.CanSeeAdminFeatures) NavigationHelper.NavigateToUsers(this); else MessageBox.Show("Доступно только администратору.", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Warning); }
        private void DataGeneration_Click(object sender, RoutedEventArgs e) { }
        private void Logout_Click(object sender, RoutedEventArgs e) => NavigationHelper.Logout(this);
    }
}