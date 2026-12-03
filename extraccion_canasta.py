
import pandas as pd
from pathlib import Path


def extraer_canasta():
    carpeta = Path(__file__).parent

    datos = pd.read_excel(
        carpeta / "datasets" / "lp_2026.xlsx",
        sheet_name="Cuadro 1",
        usecols="A:D",
        skiprows=7,
        header=None
    )

    datos.columns = ["año", "mes", "rural", "urbana"]

    datos["año"] = pd.to_numeric(datos["año"], errors="coerce")
    datos["año"] = datos["año"].ffill()

    datos = datos[
        (datos["año"] >= 2020) &
        (datos["año"] <= 2025)
    ].copy()

    meses = {
        "Enero": 1, "Febrero": 2, "Marzo": 3,
        "Abril": 4, "Mayo": 5, "Junio": 6,
        "Julio": 7, "Agosto": 8, "Septiembre": 9,
        "Octubre": 10, "Noviembre": 11, "Diciembre": 12
    }

    datos["mes"] = datos["mes"].astype(str).str.strip()
    datos["mes"] = datos["mes"].map(meses)
    datos["año"] = datos["año"].astype(int)

    datos = datos.melt(
        id_vars=["año", "mes"],
        value_vars=["rural", "urbana"],
        var_name="ambito",
        value_name="costo_canasta"
    )

    datos = datos.dropna()
    datos = datos.drop_duplicates(
        subset=["año", "mes", "ambito"]
    )

    datos = datos.sort_values(
        by=["año", "mes", "ambito"]
    )

    print("Primeros registros:")
    print(datos.head())

    print("\nTotal de registros:", len(datos))
    print("Valores nulos:", datos.isnull().sum().sum())
    print("Duplicados:", datos.duplicated().sum())

    datos.to_csv(
        carpeta / "canasta_2020_2025.csv",
        index=False,
        encoding="utf-8-sig"
    )

    print("\nArchivo canasta_2020_2025.csv creado.")


extraer_canasta()
