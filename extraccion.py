
import pymupdf as fitz
import pandas as pd
import re
from pathlib import Path


def extraer_datos():
    carpeta = Path(__file__).parent / "datasets"
    registros = []

    patron = r"^\s*(\d{1,2})\s+(.+?)\s+\$([\d,]+\.\d{2})\s+\$([\d,]+\.\d{2})\s*$"

    for año in range(2023, 2026):
        archivos = list(carpeta.glob(f"*{año}*.pdf"))

        if len(archivos) != 1:
            print("No se encontró un único PDF para:", año)
            continue

        documento = fitz.open(archivos[0])
        texto = documento[-1].get_text(sort=True)
        documento.close()

        contador = 0

        for linea in texto.splitlines():
            resultado = re.match(patron, linea)

            if resultado:
                numero = int(resultado.group(1))
                profesion = resultado.group(2).strip()
                frontera = float(resultado.group(3).replace(",", ""))
                resto = float(resultado.group(4).replace(",", ""))

                for zona, salario in [
                    ("Frontera Norte", frontera),
                    ("Resto del pais", resto)
                ]:
                    registros.append({
                        "año": año,
                        "numero_profesion": numero,
                        "profesion": profesion,
                        "zona": zona,
                        "salario_diario": salario
                    })

                contador += 1

        print("Año:", año, "- Profesiones:", contador)

    datos = pd.DataFrame(registros)

    if datos.empty:
        print("No se encontraron registros.")
        return

    datos = datos.drop_duplicates(
        subset=["año", "numero_profesion", "zona"]
    )

    datos = datos.sort_values(
        by=["año", "numero_profesion", "zona"]
    )

    print("\nPrimeros registros:")
    print(datos.head())

    print("\nTotal de registros:", len(datos))
    print("Valores nulos:", datos.isnull().sum().sum())
    print("Duplicados:", datos.duplicated(
        subset=["año", "numero_profesion", "zona"]
    ).sum())

    if len(datos) < 300:
        print("Faltan registros para cumplir el requisito.")
        return

    salida = Path(__file__).parent / "salarios_2023_2025.csv"
    datos.to_csv(salida, index=False, encoding="utf-8-sig")

    print("\nArchivo CSV creado correctamente.")
    print("Ubicación:", salida)


extraer_datos()
