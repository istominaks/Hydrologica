using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Media;
using System.Windows.Shapes;

namespace Hydrologica
{
    public partial class MapViewWindow : Window
    {
        private const double MapLeft = 80;
        private const double MapRight = 1180;
        private const double MapTop = 60;
        private const double MapBottom = 620;

        private List<WaterObjectItem> _objects = new List<WaterObjectItem>();
        private List<PostItem> _posts = new List<PostItem>();
        private double _minLat, _maxLat, _minLon, _maxLon;

        public class WaterObjectItem
        {
            public int Id { get; set; }
            public string Name { get; set; }
            public string Type { get; set; }
            public double Lat { get; set; }
            public double Lon { get; set; }
            public double X { get; set; }
            public double Y { get; set; }
        }

        public class PostItem
        {
            public int Id { get; set; }
            public string Name { get; set; }
            public int WaterObjectId { get; set; }
            public double Lat { get; set; }
            public double Lon { get; set; }
            public double X { get; set; }
            public double Y { get; set; }
        }

        public MapViewWindow()
        {
            InitializeComponent();
            Loaded += MapViewWindow_Loaded;
        }

        private async void MapViewWindow_Loaded(object sender, RoutedEventArgs e)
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
            if (_objects.Any() || _posts.Any())
                DrawMap();
        }

        private async System.Threading.Tasks.Task LoadData()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(App.ConnectionString))
                {
                    await conn.OpenAsync();

                    // Водные объекты - только с координатами
                    using (SqlCommand cmd = new SqlCommand(
                        "SELECT Id, Name, Type, Latitude, Longitude FROM WaterObjects WHERE Latitude IS NOT NULL AND Longitude IS NOT NULL", conn))
                    using (SqlDataReader r = await cmd.ExecuteReaderAsync())
                    {
                        while (await r.ReadAsync())
                        {
                            // Безопасное чтение координат через GetValue с приведением
                            double lat = Convert.ToDouble(r.GetValue(3));
                            double lon = Convert.ToDouble(r.GetValue(4));

                            _objects.Add(new WaterObjectItem
                            {
                                Id = r.GetInt32(0),
                                Name = r.GetString(1),
                                Type = r.GetString(2),
                                Lat = lat,
                                Lon = lon
                            });
                        }
                    }

                    // Посты - только с координатами
                    using (SqlCommand cmd = new SqlCommand(
                        "SELECT Id, Name, WaterObjectId, Latitude, Longitude FROM Posts WHERE Latitude IS NOT NULL AND Longitude IS NOT NULL", conn))
                    using (SqlDataReader r = await cmd.ExecuteReaderAsync())
                    {
                        while (await r.ReadAsync())
                        {
                            // Безопасное чтение координат через GetValue с приведением
                            double lat = Convert.ToDouble(r.GetValue(3));
                            double lon = Convert.ToDouble(r.GetValue(4));

                            _posts.Add(new PostItem
                            {
                                Id = r.GetInt32(0),
                                Name = r.GetString(1),
                                WaterObjectId = r.GetInt32(2),
                                Lat = lat,
                                Lon = lon
                            });
                        }
                    }
                }

                // Проверка на пустые данные
                if (!_objects.Any() && !_posts.Any())
                {
                    MessageBox.Show("Нет данных с координатами для отображения на карте.\n\n" +
                        "Добавьте водные объекты и посты с координатами (Latitude/Longitude).",
                        "Нет данных", MessageBoxButton.OK, MessageBoxImage.Information);
                    return;
                }

                // Вычислить диапазон координат
                double allMinLat = double.MaxValue, allMaxLat = double.MinValue;
                double allMinLon = double.MaxValue, allMaxLon = double.MinValue;

                foreach (var o in _objects)
                {
                    allMinLat = Math.Min(allMinLat, o.Lat);
                    allMaxLat = Math.Max(allMaxLat, o.Lat);
                    allMinLon = Math.Min(allMinLon, o.Lon);
                    allMaxLon = Math.Max(allMaxLon, o.Lon);
                }
                foreach (var p in _posts)
                {
                    allMinLat = Math.Min(allMinLat, p.Lat);
                    allMaxLat = Math.Max(allMaxLat, p.Lat);
                    allMinLon = Math.Min(allMinLon, p.Lon);
                    allMaxLon = Math.Max(allMaxLon, p.Lon);
                }

                // Добавим padding (10%)
                double latPad = (allMaxLat - allMinLat) * 0.1;
                double lonPad = (allMaxLon - allMinLon) * 0.1;

                if (latPad == 0) latPad = 0.1; // если все координаты одинаковые
                if (lonPad == 0) lonPad = 0.1;

                _minLat = allMinLat - latPad;
                _maxLat = allMaxLat + latPad;
                _minLon = allMinLon - lonPad;
                _maxLon = allMaxLon + lonPad;

                // Пересчитать координаты
                foreach (var o in _objects) { o.X = ToX(o.Lon); o.Y = ToY(o.Lat); }
                foreach (var p in _posts) { p.X = ToX(p.Lon); p.Y = ToY(p.Lat); }
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка загрузки данных карты: {ex.Message}\n\nStackTrace: {ex.StackTrace}",
                    "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private double ToX(double lon) => MapLeft + (lon - _minLon) / (_maxLon - _minLon) * (MapRight - MapLeft);
        private double ToY(double lat) => MapTop + (_maxLat - lat) / (_maxLat - _minLat) * (MapBottom - MapTop);

        private void DrawMap()
        {
            layerObjects.Children.Clear();
            layerPosts.Children.Clear();
            layerLines.Children.Clear();
            layerContours.Children.Clear();

            // === Слой водных объектов ===
            foreach (var o in _objects)
            {
                var color = GetColorByType(o.Type);
                var ellipse = new Ellipse { Width = 22, Height = 22, Fill = new SolidColorBrush(color), Stroke = Brushes.White, StrokeThickness = 2 };
                Canvas.SetLeft(ellipse, o.X - 11);
                Canvas.SetTop(ellipse, o.Y - 11);
                layerObjects.Children.Add(ellipse);

                var txt = new TextBlock
                {
                    Text = o.Name,
                    Foreground = Brushes.White,
                    FontSize = 12,
                    FontWeight = FontWeights.Bold,
                    Background = new SolidColorBrush(Color.FromArgb(180, 30, 30, 60))
                };
                Canvas.SetLeft(txt, o.X + 15);
                Canvas.SetTop(txt, o.Y - 10);
                layerObjects.Children.Add(txt);
            }

            // === Слой контуров участков ===
            foreach (var o in _objects)
            {
                var points = GetContourPoints(o.Type);
                var polygon = new Polygon
                {
                    Fill = new SolidColorBrush(Color.FromArgb(60, GetColorByType(o.Type).R, GetColorByType(o.Type).G, GetColorByType(o.Type).B)),
                    Stroke = new SolidColorBrush(GetColorByType(o.Type)),
                    StrokeThickness = 1.5,
                    StrokeDashArray = new DoubleCollection { 4, 2 }
                };
                foreach (var pt in points)
                    polygon.Points.Add(new System.Windows.Point(o.X + pt.X, o.Y + pt.Y));
                layerContours.Children.Add(polygon);
            }

            // === Слой линий съёмки ===
            foreach (var obj in _objects)
            {
                var objPosts = _posts.Where(p => p.WaterObjectId == obj.Id).ToList();
                if (objPosts.Count < 2) continue;

                for (int i = 0; i < objPosts.Count - 1; i++)
                {
                    var line = new Line
                    {
                        X1 = objPosts[i].X,
                        Y1 = objPosts[i].Y,
                        X2 = objPosts[i + 1].X,
                        Y2 = objPosts[i + 1].Y,
                        Stroke = new SolidColorBrush(Color.FromArgb(200, 255, 152, 0)),
                        StrokeThickness = 2,
                        StrokeDashArray = new DoubleCollection { 6, 3 }
                    };
                    layerLines.Children.Add(line);
                }

                if (objPosts.Count >= 3)
                {
                    var line = new Line
                    {
                        X1 = objPosts[objPosts.Count - 1].X,
                        Y1 = objPosts[objPosts.Count - 1].Y,
                        X2 = objPosts[0].X,
                        Y2 = objPosts[0].Y,
                        Stroke = new SolidColorBrush(Color.FromArgb(200, 255, 152, 0)),
                        StrokeThickness = 2,
                        StrokeDashArray = new DoubleCollection { 6, 3 }
                    };
                    layerLines.Children.Add(line);
                }
            }

            // === Слой постов ===
            foreach (var p in _posts)
            {
                var tri = new Path
                {
                    Data = Geometry.Parse($"M {p.X - 8} {p.Y + 8} L {p.X + 8} {p.Y + 8} L {p.X} {p.Y - 8} Z"),
                    Fill = Brushes.Red,
                    Stroke = Brushes.White,
                    StrokeThickness = 1.5
                };
                layerPosts.Children.Add(tri);

                var txt = new TextBlock
                {
                    Text = p.Name,
                    Foreground = Brushes.White,
                    FontSize = 10,
                    Background = new SolidColorBrush(Color.FromArgb(180, 120, 30, 30))
                };
                Canvas.SetLeft(txt, p.X + 12);
                Canvas.SetTop(txt, p.Y - 5);
                layerPosts.Children.Add(txt);
            }

            ApplyLayerVisibility();
        }

        private void ApplyLayerVisibility()
        {
            layerObjects.Visibility = cbShowObjects.IsChecked == true ? Visibility.Visible : Visibility.Collapsed;
            layerPosts.Visibility = cbShowPosts.IsChecked == true ? Visibility.Visible : Visibility.Collapsed;
            layerLines.Visibility = cbShowLines.IsChecked == true ? Visibility.Visible : Visibility.Collapsed;
            layerContours.Visibility = cbShowContours.IsChecked == true ? Visibility.Visible : Visibility.Collapsed;
        }

        private void Layers_Changed(object sender, RoutedEventArgs e) => ApplyLayerVisibility();

        private Color GetColorByType(string type)
        {
            if (type == null) return Colors.Gray;
            string t = type.ToLower();
            if (t.Contains("река")) return Color.FromRgb(33, 150, 243);
            if (t.Contains("озеро")) return Color.FromRgb(0, 188, 212);
            if (t.Contains("водохранилищ")) return Color.FromRgb(76, 175, 80);
            return Colors.Gray;
        }

        private List<System.Windows.Point> GetContourPoints(string type)
        {
            if (type == null) return new List<System.Windows.Point>();
            string t = type.ToLower();

            if (t.Contains("река"))
            {
                return new List<System.Windows.Point>
                {
                    new System.Windows.Point(-20, -60), new System.Windows.Point(20, -65),
                    new System.Windows.Point(45, -40), new System.Windows.Point(55, -10),
                    new System.Windows.Point(50, 20), new System.Windows.Point(35, 50),
                    new System.Windows.Point(10, 70), new System.Windows.Point(-15, 65),
                    new System.Windows.Point(-40, 40), new System.Windows.Point(-50, 10),
                    new System.Windows.Point(-45, -20), new System.Windows.Point(-30, -50)
                };
            }
            if (t.Contains("озеро"))
            {
                var pts = new List<System.Windows.Point>();
                for (int i = 0; i < 12; i++)
                {
                    double angle = i * Math.PI * 2 / 12;
                    double rx = 70 * (1 + 0.15 * Math.Sin(angle * 3));
                    double ry = 50 * (1 + 0.1 * Math.Cos(angle * 2));
                    pts.Add(new System.Windows.Point(Math.Cos(angle) * rx, Math.Sin(angle) * ry));
                }
                return pts;
            }
            if (t.Contains("водохранилищ"))
            {
                return new List<System.Windows.Point>
                {
                    new System.Windows.Point(-60, -20), new System.Windows.Point(-30, -50),
                    new System.Windows.Point(20, -55), new System.Windows.Point(60, -40),
                    new System.Windows.Point(80, -10), new System.Windows.Point(70, 25),
                    new System.Windows.Point(40, 50), new System.Windows.Point(0, 60),
                    new System.Windows.Point(-40, 45), new System.Windows.Point(-70, 15)
                };
            }
            return new List<System.Windows.Point>();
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