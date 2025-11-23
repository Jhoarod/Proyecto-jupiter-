import mysql.connector
import time

config = {
    "host": "mariadb",
    "user": "root",
    "password": "admin",
    "database": "bdrh",
    "port": 3306
}

for i in range(10):  
    try:
        conn = mysql.connector.connect(**config)
        print("Conexión establecida a MariaDB")
        break
    except mysql.connector.Error as err:
        print(f"Intento {i+1}: MariaDB no está listo todavía ({err})")
        time.sleep(5)  # esperar 5 segundos
else:
    raise Exception("No se pudo conectar a MariaDB")

cursor = conn.cursor()
cursor.execute("SHOW TABLES;")
for x in cursor:
    print(x)

cursor.close()
conn.close()
