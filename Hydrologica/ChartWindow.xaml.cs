using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
using LiveCharts;
using LiveCharts.Wpf;

namespace Hydrologica
{
    public partial class ChartWindow : Window
    {
        public class WaterObjectItem { public int Id { get; set; } public string Name { get; set; } }
        public class PostItem { public int Id { get; set; } public string Name { get; set; } public int WaterObjectId { get; set; } }

        private bool _isLoaded = false;
        public SeriesCollection SeriesCollection { get; set; } = new SeriesCollection();

        private static readonly Dictionary<string, System.Windows.Media.Color> TypeColors = new Dictionary<string, System.Windows.Media.Color>
        {
            ["Уровень воды"] = System.Windows.Media.Color.FromRgb(33, 150, 243),
            ["Температура воды"] = System.Windows.Media.Color.FromRgb(255, 87, 34),
            ["Скорость течения"] = System.Windows.Media.Color.FromRgb(76, 175, 80),
            ["Мутность"] = System.Windows.Media.Color.FromRgb(156, 39, 176),
            ["Расход воды"] = System.Windows.Media.Color.FromRgb(255, 193, 7),
            ["Химический состав"] = System.Windows.Media.Color.FromRgb(0, 188, 212)
        };

        public ChartWindow()
        {
            InitializeComponent();
            DataContext = this;
            Loaded += ChartWindow_Loaded;
        }

        private async void ChartWindow_Loaded(object sender, RoutedEventArgs e)
        {
            txtRole.Text = CurrentUser.Login;
            imgAvatar.Source = CurrentUser.GetAvatar();
            if (!CurrentUser.CanSeeAdminFeatures)
            {
                separatorAdmin.Visibility = Visibility.Collapsed;
                btnUsers.Visibility = Visibility.Collapsed;
                btnDataGen.Visibility = Visibility.Collapsed;
            }

            await LoadFilters();
            _isLoaded = true;
            await UpdateChart();
        }

        private async System.Threading.Tasks.Task LoadFilters()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                {
                    await conn.OpenAsync();

                    using (SqlCommand cmd = new SqlCommand("SELECT Id, Name FROM WaterObjects ORDER BY Name", conn))
                    using (SqlDataReader r = await cmd.ExecuteReaderAsync())
                    {
                        cbWaterObjects.Items.Add(new WaterObjectItem { Id = 0, Name = "-- Все объекты --" });
                        while (await r.ReadAsync())
                            cbWaterObjects.Items.Add(new WaterObjectItem { Id = r.GetInt32(0), Name = r.GetString(1) });
                        cbWaterObjects.SelectedIndex = 0;
                    }

                    using (SqlCommand cmd = new SqlCommand("SELECT Id, Name, WaterObjectId FROM Posts ORDER BY Name", conn))
                    using (SqlDataReader r = await cmd.ExecuteReaderAsync())
                    {
                        cbPosts.Items.Add(new PostItem { Id = 0, Name = "-- Все посты --", WaterObjectId = 0 });
                        while (await r.ReadAsync())
                            cbPosts.Items.Add(new PostItem { Id = r.GetInt32(0), Name = r.GetString(1), WaterObjectId = r.GetInt32(2) });
                        cbPosts.SelectedIndex = 0;
                    }

                    cbTypes.Items.Add("-- Все типы --");
                    using (SqlCommand cmd = new SqlCommand("SELECT DISTINCT MeasurementType FROM Measurements ORDER BY MeasurementType", conn))
                    using (SqlDataReader r = await cmd.ExecuteReaderAsync())
                    {
                        while (await r.ReadAsync())
                            cbTypes.Items.Add(r.GetString(0));
                    }
                    cbTypes.SelectedIndex = 0;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка загрузки фильтров: {ex.Message}", "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private async void Filter_Changed(object sender, SelectionChangedEventArgs e)
        {
            if (!_isLoaded) return;
            await UpdateChart();
        }

        private async void Refresh_Click(object sender, RoutedEventArgs e) => await UpdateChart();

        private async System.Threading.Tasks.Task UpdateChart()
        {
            try
            {
                int woId = 0, postId = 0;
                string typeName = null;
                DateTime? dateFrom = null, dateTo = null;

                if (cbWaterObjects.SelectedItem is WaterObjectItem wo && wo.Id > 0) woId = wo.Id;
                if (cbPosts.SelectedItem is PostItem p && p.Id > 0) postId = p.Id;
                if (cbTypes.SelectedItem is string t && t != "-- Все типы --") typeName = t;

                var culture = new CultureInfo("ru-RU");
                if (DateTime.TryParse(txtDateFrom.Text, culture, DateTimeStyles.None, out DateTime df)) dateFrom = df;
                if (DateTime.TryParse(txtDateTo.Text, culture, DateTimeStyles.None, out DateTime dt)) dateTo = dt;

                string sql = @"SELECT m.MeasurementType, m.MeasureDate, m.Value, wo.Name AS WO, p.Name AS P
                               FROM Measurements m
                               LEFT JOIN WaterObjects wo ON m.WaterObjectId = wo.Id
                               LEFT JOIN Posts p ON m.PostId = p.Id
                               WHERE 1=1";
                var parameters = new List<SqlParameter>();
                if (woId > 0) { sql += " AND m.WaterObjectId = @woId"; parameters.Add(new SqlParameter("@woId", woId)); }
                if (postId > 0) { sql += " AND m.PostId = @postId"; parameters.Add(new SqlParameter("@postId", postId)); }
                if (typeName != null) { sql += " AND m.MeasurementType = @type"; parameters.Add(new SqlParameter("@type", typeName)); }
                if (dateFrom.HasValue) { sql += " AND m.MeasureDate >= @dFrom"; parameters.Add(new SqlParameter("@dFrom", dateFrom.Value)); }
                if (dateTo.HasValue) { sql += " AND m.MeasureDate <= @dTo"; parameters.Add(new SqlParameter("@dTo", dateTo.Value.AddDays(1).AddSeconds(-1))); }
                sql += " ORDER BY m.MeasureDate ASC";

                var rawData = new List<(string Type, DateTime Date, double Value, string WO, string P)>();
                using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                {
                    await conn.OpenAsync();
                    using (SqlCommand cmd = new SqlCommand(sql, conn))
                    {
                        foreach (var par in parameters) cmd.Parameters.Add(par);
                        using (SqlDataReader r = await cmd.ExecuteReaderAsync())
                        {
                            while (await r.ReadAsync())
                            {
                                rawData.Add((
                                    r.GetString(0),
                                    r.GetDateTime(1),
                                    Convert.ToDouble(r.GetValue(2)),
                                    r.IsDBNull(3) ? "" : r.GetString(3),
                                    r.IsDBNull(4) ? "" : r.GetString(4)
                                ));
                            }
                        }
                    }
                }

                if (!rawData.Any())
                {
                    SeriesCollection.Clear();
                    txtChartTitle.Text = "Нет данных для отображения";
                    return;
                }

                var groups = rawData.GroupBy(x => x.Type).OrderBy(g => g.Key).ToList();
                var allDates = rawData.Select(x => x.Date.Date).Distinct().OrderBy(d => d).ToList();

                // НОРМАЛИЗАЦИЯ: для каждого типа вычислим min/max
                var typeRanges = new Dictionary<string, (double Min, double Max)>();
                foreach (var group in groups)
                {
                    var values = group.Select(x => x.Value).ToList();
                    typeRanges[group.Key] = (values.Min(), values.Max());
                }

                SeriesCollection.Clear();
                foreach (var group in groups)
                {
                    var color = TypeColors.ContainsKey(group.Key) ? TypeColors[group.Key] : System.Windows.Media.Colors.Gray;
                    var values = new ChartValues<double>();
                    var (minVal, maxVal) = typeRanges[group.Key];
                    double range = maxVal - minVal;
                    if (range == 0) range = 1;

                    foreach (var date in allDates)
                    {
                        var dayValues = group.Where(x => x.Date.Date == date).Select(x => x.Value).ToList();
                        if (dayValues.Any())
                        {
                            double avg = dayValues.Average();
                            // Нормализация к диапазону 0-100
                            double normalized = ((avg - minVal) / range) * 100;
                            values.Add(normalized);
                        }
                    }

                    if (!values.Any()) continue;

                    var lineSeries = new LineSeries
                    {
                        Title = $"{group.Key} (норм.)",
                        Values = values,
                        PointGeometrySize = 6,
                        StrokeThickness = 2,
                        Fill = System.Windows.Media.Brushes.Transparent,
                        Stroke = new System.Windows.Media.SolidColorBrush(color)
                    };
                    SeriesCollection.Add(lineSeries);
                }

                var xLabels = allDates.Select(d => d.ToString("dd.MM.yy")).ToList();
                if (xLabels.Any())
                    chart.AxisX[0].Labels = xLabels;
                else
                    chart.AxisX[0].Labels = new List<string> { "Нет данных" };

                txtChartTitle.Text = $"Измерений найдено: {rawData.Count} (нормализованные значения 0-100)";
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка построения графика: {ex.Message}\n\nStackTrace: {ex.StackTrace}",
                    "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void Back_Click(object sender, RoutedEventArgs e) => NavigationHelper.NavigateToMeasurements(this);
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