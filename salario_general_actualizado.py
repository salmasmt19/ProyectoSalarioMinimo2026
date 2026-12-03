import pandas as pd
from base_datos import conectar


def insertar_salario_general():
    # Salario minimo general diario (CONASAMI)
    datos = pd.DataFrame({
        "año": [2020, 2020, 2021, 2021, 2022, 2022,
                2023, 2023, 2024, 2024, 2025, 2025],
        "id_zona": [1, 2, 1, 2, 1, 2,
                    1, 2, 1, 2, 1, 2],
        "salario_diario": [185.56, 123.22, 213.39, 141.70,
                           260.34, 172.87, 312.41, 207.44,
                           374.89, 248.93, 419.88, 278.80]
    })

    conexion = conectar()
    cursor = conexion.cursor()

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
        cursor.execute(
            """
            IF NOT EXISTS (
                SELECT 1 FROM SalarioGeneral
                WHERE [año] = ? AND id_zona = ?
            )
            INSERT INTO SalarioGeneral (
                [año], id_zona, salario_diario
            )
            VALUES (?, ?, ?)
            """,
            int(fila["año"]),
            int(fila["id_zona"]),
            int(fila["año"]),
            int(fila["id_zona"]),
            float(fila["salario_diario"])
        )

    conexion.commit()

    cursor.execute("SELECT COUNT(*) FROM SalarioGeneral")
    total = cursor.fetchone()[0]

    print("Salario general insertado correctamente.")
    print("Total de registros en SQL Server:", total)

    cursor.close()
    conexion.close()


insertar_salario_general()
