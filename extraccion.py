
import pymupdf as fitz
import pandas as pd
import re
from pathlib import Path


def extraer_datos():
    carpeta = Path(__file__).parent / "datasets"
    registros = []

    patron = r"^\s*(\d{1,2})\s+(.+?)\s+\$([\d,]+\.\d{2})\s+\$([\d,]+\.\d{2})\s*$"

    for año in range(2023, 2026):
        archivo = carpeta / f"tabla_salarios_{año}.pdf"

        if not archivo.exists():
            print("No se encontró el PDF de:", año)
            continue

        documento = fitz.open(archivo)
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


def extraer_salario_general():
    carpeta = Path(__file__).parent / "datasets"

    años = []
    zonas = []
    salarios = []

    # Cada tabla trae el salario general del año anterior y del actual
    for año in range(2022, 2026):
        archivo = carpeta / f"tabla_salarios_{año}.pdf"

        if not archivo.exists():
            print("No se encontró el PDF de:", año)
            continue

        documento = fitz.open(archivo)
        texto = ""
        for pagina in documento:
            texto += pagina.get_text(sort=True)
        documento.close()

        for linea in texto.splitlines():
            montos = re.findall(r"\$([\d,]+\.\d{2})", linea)

            if len(montos) == 0:
                continue

            if "Frontera Norte" in linea:
                zona = "Frontera Norte"
            elif "Resto del pa" in linea or "Salario Mínimo General" in linea:
                zona = "Resto del pais"
            else:
                continue

            # El ultimo monto es el salario vigente de ese año
            años.append(año)
            zonas.append(zona)
            salarios.append(float(montos[-1].replace(",", "")))

            # Si trae dos o mas montos, el primero es el del año anterior
            if len(montos) >= 2:
                años.append(año - 1)
                zonas.append(zona)
                salarios.append(float(montos[0].replace(",", "")))

    # El PDF de 2021 es una imagen escaneada y el de 2022 trae el texto
    # revuelto, por eso 2020 y 2021 se completan con las resoluciones
    # de CONASAMI publicadas en el DOF (23/12/2019 y 23/12/2020)
    complemento = [
        (2020, "Frontera Norte", 185.56),
        (2020, "Resto del pais", 123.22),
        (2021, "Frontera Norte", 213.39),
        (2021, "Resto del pais", 141.70)
    ]

    for año, zona, salario in complemento:
        años.append(año)
        zonas.append(zona)
        salarios.append(salario)

    datos = pd.DataFrame({
        "año": años,
        "zona": zonas,
        "salario_diario": salarios
    })

    datos = datos.drop_duplicates(subset=["año", "zona"])
    datos = datos.sort_values(by=["año", "zona"])

    print("\nSalario mínimo general:")
    print(datos)

    print("\nTotal de registros:", len(datos))

    if len(datos) != 12:
        print("Revisa los PDF: se esperaban 12 registros (2020 a 2025).")

    salida = Path(__file__).parent / "salario_general_2020_2025.csv"
    datos.to_csv(salida, index=False, encoding="utf-8-sig")

    print("Archivo salario_general_2020_2025.csv creado.")


if __name__ == "__main__":
    extraer_datos()
    print("\n=============================")
    extraer_salario_general()
