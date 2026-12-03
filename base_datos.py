
import pyodbc
import pandas as pd
from pathlib import Path


CONFIG_DB = {
    "server": "LAPTOP-SALMA\\SQLEXPRESS02",
    "db": "ProyectoSalarioMinimo"
}


class BaseDatos:

    def __init__(self, config):
        self.server = config["server"]
        self.db = config["db"]
        self.conexion = None
        self.cursor = None

    def conectar(self):
        self.conexion = pyodbc.connect(
            "DRIVER={ODBC Driver 17 for SQL Server};"
            "SERVER=" + self.server + ";"
            "DATABASE=" + self.db + ";"
            "Trusted_Connection=yes;"
            "TrustServerCertificate=yes;"
        )
        self.cursor = self.conexion.cursor()
        return self.conexion

    def cerrar(self):
        self.conexion.commit()
        self.cursor.close()
        self.conexion.close()

    def contar(self, tabla):
        self.cursor.execute(f"SELECT COUNT(*) FROM {tabla}")
        total = self.cursor.fetchone()[0]
        print("Registros en", tabla, ":", total)

    def insertar_zonas(self):
        zonas = [
            (1, "Frontera Norte"),
            (2, "Resto del pais")
        ]

        for id_zona, nombre_zona in zonas:
            self.cursor.execute(
                """
                IF NOT EXISTS (
                    SELECT 1 FROM Zona WHERE id_zona = ?
                )
                INSERT INTO Zona (id_zona, nombre_zona)
                VALUES (?, ?)
                """,
                id_zona, id_zona, nombre_zona
            )

        self.contar("Zona")

    def insertar_profesiones(self, datos):
        profesiones = datos[["numero_profesion", "profesion"]].drop_duplicates(
            subset=["numero_profesion"]
        )

        for i, fila in profesiones.iterrows():
            self.cursor.execute(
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

        self.contar("Profesion")

    def insertar_salarios(self, datos):
        for i, fila in datos.iterrows():
            if fila["zona"] == "Frontera Norte":
                id_zona = 1
            else:
                id_zona = 2

            self.cursor.execute(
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

        self.contar("Salario")

    def insertar_salario_general(self, datos):
        for i, fila in datos.iterrows():
            if fila["zona"] == "Frontera Norte":
                id_zona = 1
            else:
                id_zona = 2

            self.cursor.execute(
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
                id_zona,
                int(fila["año"]),
                id_zona,
                float(fila["salario_diario"])
            )

        self.contar("SalarioGeneral")

    def insertar_canasta(self, datos):
        for i, fila in datos.iterrows():
            self.cursor.execute(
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

        self.contar("CanastaAlimentaria")


# Para los archivos que ya usan conectar()
def conectar():
    base = BaseDatos(CONFIG_DB)
    return base.conectar()


def cargar_base_datos():
    carpeta = Path(__file__).parent

    salarios = pd.read_csv(carpeta / "salarios_limpios.csv")
    salario_general = pd.read_csv(carpeta / "salario_general_2020_2025.csv")
    canasta = pd.read_csv(carpeta / "canasta_2020_2025.csv")

    base = BaseDatos(CONFIG_DB)
    base.conectar()

    base.insertar_zonas()
    base.insertar_profesiones(salarios)
    base.insertar_salarios(salarios)
    base.insertar_salario_general(salario_general)
    base.insertar_canasta(canasta)

    base.cerrar()

    print("\nDatos guardados correctamente en SQL Server.")


if __name__ == "__main__":
    cargar_base_datos()
