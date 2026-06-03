using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Threading.Tasks;

namespace Hydrologica.Helpers
{
    /// <summary>
    /// Класс для генерации синтетических гидрологических данных
    /// </summary>
    public static class DataGenerator
    {
        private static readonly Random _rnd = new Random();

        // Допустимые типы измерений
        private static readonly string[] _measurementTypes =
        {
            "Уровень воды",
            "Температура воды",
            "Скорость течения",
            "Мутность",
            "Расход воды",
            "Химический состав"
        };

        /// <summary>
        /// Асинхронная генерация данных с равномерным распределением по дням
        /// </summary>
        public static async Task<int> GenerateAsync(
            int count,
            DateTime startDate,
            DateTime endDate,
            int? waterObjectId,
            int? postId,
            string connectionString,
            IProgress<int> progress = null)
        {
            int generated = 0;
            const int BATCH_SIZE = 100;

            // Получаем существующие ID из БД
            List<int> validWaterObjectIds = new List<int>();
            List<int> validPostIds = new List<int>();
            Dictionary<int, int> postToWaterObject = new Dictionary<int, int>();

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                await conn.OpenAsync();

                // Получаем водные объекты
                using (SqlCommand cmd = new SqlCommand("SELECT Id FROM WaterObjects", conn))
                using (SqlDataReader reader = await cmd.ExecuteReaderAsync())
                {
                    while (await reader.ReadAsync())
                        validWaterObjectIds.Add(reader.GetInt32(0));
                }

                // Получаем посты с их водными объектами
                using (SqlCommand cmd = new SqlCommand("SELECT Id, WaterObjectId FROM Posts", conn))
                using (SqlDataReader reader = await cmd.ExecuteReaderAsync())
                {
                    while (await reader.ReadAsync())
                    {
                        int postIdDb = reader.GetInt32(0);
                        int woId = reader.GetInt32(1);
                        validPostIds.Add(postIdDb);
                        postToWaterObject[postIdDb] = woId;
                    }
                }

                if (validWaterObjectIds.Count == 0 || validPostIds.Count == 0)
                {
                    throw new Exception(
                        "В базе нет данных в таблицах WaterObjects или Posts!\n" +
                        "Сначала добавьте водные объекты и посты.");
                }

                // Генерируем данные с равномерным распределением
                using (SqlTransaction transaction = conn.BeginTransaction())
                {
                    try
                    {
                        using (SqlCommand cmd = new SqlCommand(
                            @"INSERT INTO Measurements 
                              (WaterObjectId, PostId, MeasurementType, Value, MeasureDate, UserId, CreatedAt) 
                              VALUES (@woId, @pId, @type, @val, @date, @userId, GETDATE())",
                            conn, transaction))
                        {
                            var pWoId = cmd.Parameters.Add("@woId", SqlDbType.Int);
                            var pPid = cmd.Parameters.Add("@pId", SqlDbType.Int);
                            var pType = cmd.Parameters.Add("@type", SqlDbType.NVarChar, 100);
                            var pVal = cmd.Parameters.Add("@val", SqlDbType.Decimal);
                            var pDate = cmd.Parameters.Add("@date", SqlDbType.DateTime);
                            var pUserId = cmd.Parameters.Add("@userId", SqlDbType.Int);
                            pUserId.Value = 1;

                            // Проходим по всем дням в диапазоне
                            int totalDays = (endDate - startDate).Days + 1;
                            DateTime currentDate = startDate;

                            while (currentDate <= endDate && generated < count)
                            {
                                // Для каждого дня генерируем измерения
                                foreach (var type in _measurementTypes)
                                {
                                    if (generated >= count) break;

                                    // Выбираем случайный пост
                                    int randomPostIndex = _rnd.Next(validPostIds.Count);
                                    int selectedPostId = postId ?? validPostIds[randomPostIndex];

                                    // Определяем водный объект для этого поста
                                    int selectedWoId = waterObjectId ?? postToWaterObject[selectedPostId];

                                    // Генерируем значение для этого типа
                                    decimal value = GenerateRealisticValue(type, currentDate);

                                    // Добавляем случайное время в течение дня (8:00 - 20:00)
                                    int hour = _rnd.Next(8, 21);
                                    int minute = _rnd.Next(0, 60);
                                    DateTime measureDate = currentDate.Date.AddHours(hour).AddMinutes(minute);

                                    // Выполняем вставку
                                    pWoId.Value = selectedWoId;
                                    pPid.Value = selectedPostId;
                                    pType.Value = type;
                                    pVal.Value = value;
                                    pDate.Value = measureDate;

                                    await cmd.ExecuteNonQueryAsync();
                                    generated++;

                                    // Прогресс
                                    if (generated % BATCH_SIZE == 0 && progress != null)
                                    {
                                        progress.Report(generated);
                                        await Task.Delay(10);
                                    }
                                }

                                // Переходим к следующему дню
                                currentDate = currentDate.AddDays(1);
                            }
                        }

                        transaction.Commit();
                        return generated;
                    }
                    catch
                    {
                        transaction.Rollback();
                        throw;
                    }
                }
            }
        }

        /// <summary>
        /// Генерация реалистичного значения с учётом сезона
        /// </summary>
        private static decimal GenerateRealisticValue(string type, DateTime date)
        {
            int month = date.Month;
            double seasonalFactor = GetSeasonalFactor(month);

            switch (type)
            {
                case "Уровень воды":
                    // Весной выше (паводок), зимой ниже
                    double level = 2.0 + 8.0 * seasonalFactor + _rnd.NextDouble() * 3.0;
                    return Math.Round((decimal)level, 2);

                case "Температура воды":
                    // Летом теплее, зимой холоднее
                    double temp = 5.0 + 20.0 * seasonalFactor + _rnd.NextDouble() * 5.0;
                    return Math.Round((decimal)temp, 2);

                case "Скорость течения":
                    // Весной быстрее (паводок)
                    double speed = 0.5 + 3.0 * seasonalFactor + _rnd.NextDouble() * 1.5;
                    return Math.Round((decimal)speed, 2);

                case "Мутность":
                    // Весной мутнее (паводок)
                    double turbidity = 50 + 300 * seasonalFactor + _rnd.NextDouble() * 100;
                    return Math.Round((decimal)turbidity, 0);

                case "Расход воды":
                    // Весной больше расход
                    double flow = 100 + 3000 * seasonalFactor + _rnd.NextDouble() * 1000;
                    return Math.Round((decimal)flow, 0);

                case "Химический состав":
                    // Более стабильный показатель
                    double chem = 2.0 + _rnd.NextDouble() * 6.0;
                    return Math.Round((decimal)chem, 2);

                default:
                    return Math.Round((decimal)(_rnd.NextDouble() * 100), 2);
            }
        }

        /// <summary>
        /// Сезонный фактор: 0 = зима, 1 = весна/лето
        /// </summary>
        private static double GetSeasonalFactor(int month)
        {
            // Пик весной (апрель-май), минимум зимой (январь-февраль)
            switch (month)
            {
                case 12: case 1: case 2: return 0.2; // Зима
                case 3: case 4: case 5: return 1.0;   // Весна (паводок)
                case 6: case 7: case 8: return 0.8;   // Лето
                case 9: case 10: case 11: return 0.5; // Осень
                default: return 0.5;
            }
        }
    }
}