
import pyodbc
import pandas as pd


def conectar():
    conexion = pyodbc.connect(
        "DRIVER={ODBC Driver 17 for SQL Server};"
        "SERVER=LAPTOP-SALMA\\SQLEXPRESS02;"
        "DATABASE=ProyectoSalarioMinimo;"
        "Trusted_Connection=yes;"
        "TrustServerCertificate=yes;"
    )
    return conexion


def insertar_datos():
    datos = pd.read_csv("salarios_limpios.csv")

    profesiones = datos[["numero_profesion", "profesion"]].drop_duplicates(
        subset=["numero_profesion"]
    )

    conexion = conectar()
    cursor = conexion.cursor()

    for i, fila in profesiones.iterrows():
        cursor.execute(
            """
            IF NOT EXISTS (
                SELECT 1 FROM Profesion WHERE id_profesion = ?
            )
            INSERT INTO Profesion (id_profesion, nombre_profesion)
            VALUES (?, ?)
            """,
            int(fila["numero_profesion"]),
            int(fila["numero_profesion"]),
            fila["profesion"]
        )

    zonas = [
        (1, "Frontera Norte"),
        (2, "Resto del pais")
    ]

    for id_zona, nombre_zona in zonas:
        cursor.execute(
            """
            IF NOT EXISTS (
                SELECT 1 FROM Zona WHERE id_zona = ?
            )
            INSERT INTO Zona (id_zona, nombre_zona)
            VALUES (?, ?)
            """,
            id_zona, id_zona, nombre_zona
        )

    for i, fila in datos.iterrows():
        if fila["zona"] == "Frontera Norte":
            id_zona = 1
        else:
            id_zona = 2

        cursor.execute(
            """
            IF NOT EXISTS (
                SELECT 1 FROM Salario
                WHERE [año] = ?
                AND id_profesion = ?
                AND id_zona = ?
            )
            INSERT INTO Salario (
                [año], id_profesion, id_zona,
                salario_diario, salario_mensual, salario_anual
            )
            VALUES (?, ?, ?, ?, ?, ?)
            """,
            int(fila["año"]),
            int(fila["numero_profesion"]),
            id_zona,
            int(fila["año"]),
            int(fila["numero_profesion"]),
            id_zona,
            float(fila["salario_diario"]),
            float(fila["salario_mensual"]),
            float(fila["salario_anual"])
        )

    conexion.commit()

    print("Datos insertados correctamente.")

    cursor.execute("SELECT COUNT(*) FROM Salario")
    total = cursor.fetchone()[0]

    print("Total de registros en SQL Server:", total)

    cursor.close()
    conexion.close()


if __name__ == "__main__":
    insertar_datos()
