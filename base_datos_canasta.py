
import pandas as pd
from pathlib import Path
from base_datos import conectar


def insertar_canasta():
    carpeta = Path(__file__).parent
    datos = pd.read_csv(carpeta / "canasta_2020_2025.csv")

    datos = datos.rename(columns={"anio": "año"})

    conexion = conectar()
    cursor = conexion.cursor()

    for i, fila in datos.iterrows():
        cursor.execute(
            """
            IF NOT EXISTS (
                SELECT 1 FROM CanastaAlimentaria
                WHERE [año] = ? AND mes = ? AND ambito = ?
            )
            INSERT INTO CanastaAlimentaria (
                [año], mes, ambito, costo_canasta
            )
            VALUES (?, ?, ?, ?)
            """,
            int(fila["año"]),
            int(fila["mes"]),
            fila["ambito"],
            int(fila["año"]),
            int(fila["mes"]),
            fila["ambito"],
            float(fila["costo_canasta"])
        )

    conexion.commit()

    cursor.execute("SELECT COUNT(*) FROM CanastaAlimentaria")
    total = cursor.fetchone()[0]

    print("Datos de canasta insertados correctamente.")
    print("Total de registros en SQL Server:", total)

    cursor.close()
    conexion.close()


insertar_canasta()
