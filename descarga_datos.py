import requests
import pandas as pd
from bs4 import BeautifulSoup
from pathlib import Path


CARPETA = Path(__file__).parent / "datasets"

URL_CONASAMI = "https://www.gob.mx/conasami/documentos/tabla-de-salarios-minimos-generales-y-profesionales-por-areas-geograficas"

URL_CANASTA = "https://www.inegi.org.mx/contenidos/desarrollosocial/lp/tabulados/lp_2026.xlsx"

# Ligas directas por si algun año no aparece en la pagina
URLS_RESPALDO = {
    2021: "https://www.gob.mx/cms/uploads/attachment/file/602096/Tabla_de_salarios_m_nimos_vigente_a_partir_de_2021.pdf",
    2022: "https://www.gob.mx/cms/uploads/attachment/file/686336/Tabla_de_Salarios_M_nimos_vigentes_a_partir_del_1_de_enero_de_2022.pdf",
    2023: "https://www.gob.mx/cms/uploads/attachment/file/781941/Tabla_de_Salarios_M_nimos_2023.pdf",
    2024: "https://www.gob.mx/cms/uploads/attachment/file/873886/Tabla_de_Salarios_M_nimos_2024.pdf",
    2025: "https://www.gob.mx/cms/uploads/attachment/file/960832/Tabla_de_Salarios_M_nimos_2025.pdf"
}


def extraer_ligas():
    response = requests.get(URL_CONASAMI, headers={"User-Agent": "Mozilla/5.0"})
    data = {"año": [], "liga": []}

    codigo = response.status_code
    if codigo == 200:
        html = response.content
        soup = BeautifulSoup(html, "html.parser")
        enlaces = soup.find_all("a")
        print("Enlaces en la página:", len(enlaces))

        for enlace in enlaces:
            href = enlace.get("href", "")

            if ".pdf" in href:
                if "https" not in href:
                    href = "https://www.gob.mx" + href

                for año in range(2021, 2026):
                    if str(año) in href and año not in data["año"]:
                        data["año"].append(año)
                        data["liga"].append(href)
    else:
        print("No se ha podido conectar con el servidor")

    return data


def descargar(url, nombre):
    response = requests.get(url, headers={"User-Agent": "Mozilla/5.0"})

    codigo = response.status_code
    if codigo == 200:
        with open(CARPETA / nombre, "wb") as archivo:
            archivo.write(response.content)
        print("Descargado:", nombre)
    else:
        print("No se pudo descargar:", nombre)


def descargar_datos(data):
    for año in range(2021, 2026):
        if año in data["año"]:
            posicion = data["año"].index(año)
            url = data["liga"][posicion]
            print(año, "- liga obtenida con web scraping")
        else:
            url = URLS_RESPALDO[año]
            print(año, "- no se encontró en la página, se usa liga directa")

        descargar(url, f"tabla_salarios_{año}.pdf")

    descargar(URL_CANASTA, "lp_2026.xlsx")


if __name__ == "__main__":
    data = extraer_ligas()
    print("Ligas encontradas:", len(data["liga"]))
    print("\n=============================")
    resultados = pd.DataFrame(data)
    resultados.to_csv("datasets/ligas_conasami.csv", index=False)
    descargar_datos(data)