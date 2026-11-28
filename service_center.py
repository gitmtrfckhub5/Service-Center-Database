import sqlite3

# Подключаемся к базе данных.
# Если файла еще нет, SQLite создаст его автоматически.
connection = sqlite3.connect("service_center_db.db")

# Включаем проверку внешних ключей
connection.execute("PRAGMA foreign_keys = ON")

# Создаем курсор для выполнения SQL-команд
cursor = connection.cursor()

# Читаем SQL-команды из файла
with open("service_center.sql", "r", encoding="utf-8") as file:
    sql_commands = file.read()

# Выполняем команды из SQL-файла
cursor.executescript(sql_commands)

# Сохраняем изменения
connection.commit()

print("База данных успешно создана!")
print()

# Показываем результаты нескольких SELECT-запросов
queries = [
    ("Все клиенты", "SELECT * FROM clients"),
    ("Устройства производителя Samsung",
     "SELECT * FROM devices WHERE manufacturer = 'Samsung'"),
    ("Незавершенные заказы",
     "SELECT * FROM repair_orders WHERE repair_status != 'completed'"),
    ("Ремонты стоимостью от 500 до 3000",
     "SELECT * FROM repair_orders WHERE repair_cost BETWEEN 500 AND 3000"),
    ("Заказы с выбранными статусами",
     "SELECT * FROM repair_orders WHERE repair_status IN ('in_progress', 'waiting_for_parts')"),
    ("Устройства, в названии которых есть Phone",
     "SELECT * FROM devices WHERE device_name LIKE '%Phone%'"),
]

for title, query in queries:
    print("=" * 60)
    print(title)
    print("=" * 60)

    cursor.execute(query)
    rows = cursor.fetchall()

    for row in rows:
        print(row)

    print()

# Закрываем соединение с базой данных
connection.close()

print("Работа программы завершена.")
