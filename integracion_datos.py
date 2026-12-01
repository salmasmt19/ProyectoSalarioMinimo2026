
import pandas as pd
from base_datos import conectar


def integrar_datos():
    conexion = conectar()
    cursor = conexion.cursor()

    cursor.execute("""
        SELECT s.anio, z.nombre_zona AS zona,
               s.salario_diario
        FROM SalarioGeneral s
        INNER JOIN Zona z
        ON s.id_zona = z.id_zona
    """)

    salarios = pd.DataFrame.from_records(
        cursor.fetchall(),
        columns=["anio", "zona", "salario_diario"]
    )

    cursor.execute("""
        SELECT anio, mes, ambito, costo_canasta
        FROM CanastaAlimentaria
    """)

    canasta = pd.DataFrame.from_records(
        cursor.fetchall(),
        columns=["anio", "mes", "ambito", "costo_canasta"]
    )

    cursor.close()
    conexion.close()

    salarios["salario_diario"] = salarios["salario_diario"].astype(float)
    canasta["costo_canasta"] = canasta["costo_canasta"].astype(float)

    salarios["salario_mensual"] = salarios["salario_diario"] * 30

    datos = pd.merge(
        salarios,
        canasta,
        on="anio",
        how="inner"
    )

    datos["porcentaje_canasta"] = (
        datos["costo_canasta"] / datos["salario_mensual"]
    ) * 100

    datos["dinero_restante"] = (
        datos["salario_mensual"] - datos["costo_canasta"]
    )

    datos = datos.round(2)

    datos = datos.sort_values(
        by=["anio", "mes", "zona", "ambito"]
    )

    print("Datos integrados:")
    print(datos.head())

    print("\nTotal de registros:", len(datos))
    print("Valores nulos:", datos.isnull().sum().sum())
    print("Duplicados:", datos.duplicated().sum())

    datos.to_csv(
        "datos_integrados.csv",
        index=False,
        encoding="utf-8-sig"
    )

    print("\nArchivo datos_integrados.csv creado correctamente.")


integrar_datos()
