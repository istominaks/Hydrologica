using System.Windows.Media.Imaging;

namespace Hydrologica
{
    public static class CurrentUser
    {
        public static int Id { get; private set; }
        public static string Login { get; private set; }
        public static string Role { get; private set; }

        public static bool IsAdmin => Role == "Admin";
        public static bool IsHydrologist => Role == "Hydrologist";
        public static bool IsOperator => Role == "Operator";
        public static bool IsGuest => Role == "Guest";

        // Может ли редактировать данные (Admin, Hydrologist, Operator)
        public static bool CanEdit => IsAdmin || IsHydrologist || IsOperator;

        // Может ли удалять (только Admin и Hydrologist)
        public static bool CanDelete => IsAdmin || IsHydrologist;

        // Может ли видеть admin-кнопки (только Admin)
        public static bool CanSeeAdminFeatures => IsAdmin;

        // Может ли управлять объектами (только Admin и Hydrologist)
        public static bool CanManageObjects => IsAdmin || IsHydrologist;

        public static void SetAsAdmin(int id, string login)
        {
            Id = id;
            Login = login;
            Role = "Admin";
        }

        public static void SetAsHydrologist(int id, string login)
        {
            Id = id;
            Login = login;
            Role = "Hydrologist";
        }

        public static void SetAsOperator(int id, string login)
        {
            Id = id;
            Login = login;
            Role = "Operator";
        }

        public static void SetAsGuest()
        {
            Id = 0;
            Login = "гость";
            Role = "Guest";
        }

        public static void Logout()
        {
            Id = 0;
            Login = null;
            Role = null;
        }

        public static BitmapImage GetAvatar()
        {
            string imageName = IsAdmin ? "admin.png" :
                              IsHydrologist ? "hydrologist.png" :
                              IsOperator ? "operator.png" : "guest.png";
            return new BitmapImage(new System.Uri($"pack://application:,,,/Images/{imageName}"));
        }

        public static string GetDisplayName()
        {
            if (IsAdmin) return "admin";
            if (IsHydrologist) return "гидролог";
            if (IsOperator) return "оператор";
            return "гость";
        }
    }
}