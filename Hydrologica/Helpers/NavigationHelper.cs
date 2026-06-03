using System.Windows;

namespace Hydrologica
{
    public static class NavigationHelper
    {
        public static void Navigate<T>(Window currentWindow) where T : Window, new()
        {
            T newWindow = new T();
            newWindow.Show();
            currentWindow.Close();
        }

        public static void NavigateToMeasurements(Window w) => Navigate<MeasurementsWindow>(w);
        public static void NavigateToCharts(Window w) => Navigate<ChartWindow>(w);
        public static void NavigateToMap(Window w) => Navigate<MapViewWindow>(w);
        public static void NavigateToWaterObjects(Window w) => Navigate<WaterObjectsWindow>(w);
        public static void NavigateToPosts(Window w) => Navigate<HydrologicalPostsWindow>(w);
        public static void NavigateToUsers(Window w) => Navigate<UsersWindow>(w);
        public static void NavigateToDataGeneration(Window w) => Navigate<DataGenerationWindow>(w);

        public static void Logout(Window currentWindow)
        {
            CurrentUser.Logout();
            LoginWindow login = new LoginWindow();
            login.Show();
            currentWindow.Close();
        }
    }
}