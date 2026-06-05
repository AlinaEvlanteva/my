import pymysql

DB_CONFIG = {
    'host': 'localhost',
    'user': 'root',
    'password': 'root',
    'database': 'demo2026',
    'charset': 'utf8mb4',
    'autocommit': True
}

try:
    db = pymysql.connect(**DB_CONFIG)
    print("✅ Подключение к БД успешно!")
    db.close()
except Exception as e:
    print(f"❌ Ошибка: {e}")