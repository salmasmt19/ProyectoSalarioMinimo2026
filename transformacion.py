
import pandas as pd


def transformar_datos():
    datos = pd.read_csv("salarios_2023_2025.csv")

    datos = datos.rename(columns={"anio": "año"})

    print("Datos originales:")
    print(datos.head())

    print("\nValores nulos:")
    print(datos.isnull().sum())

    datos = datos.dropna()
    datos = datos.drop_duplicates()

    datos["salario_diario"] = pd.to_numeric(
        datos["salario_diario"], errors="coerce"
    )

    datos = datos.dropna(subset=["salario_diario"])

    datos["salario_mensual"] = datos["salario_diario"] * 30

    datos["salario_anual"] = datos["salario_diario"] * 365

    datos = datos.sort_values(
        by=["año", "numero_profesion", "zona"]
    )

    print("\nDatos transformados:")
    print(datos.head())

    print("\nTotal de registros:", len(datos))
    print("Valores nulos:", datos.isnull().sum().sum())
    print("Duplicados:", datos.duplicated().sum())

    datos.to_csv(
        "salarios_limpios.csv",
        index=False,
        encoding="utf-8-sig"
    )

    print("\nArchivo salarios_limpios.csv creado correctamente.")


transformar_datos()
