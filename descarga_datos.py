import requests
from pathlib import Path


CARPETA = Path(__file__).parent / "datasets"

# Tablas oficiales de salarios minimos (CONASAMI)
URLS_SALARIOS = {
    2021: "https://www.gob.mx/cms/uploads/attachment/file/602096/Tabla_de_salarios_m_nimos_vigente_a_partir_de_2021.pdf",
    2022: "https://www.gob.mx/cms/uploads/attachment/file/686336/Tabla_de_Salarios_M_nimos_vigentes_a_partir_del_1_de_enero_de_2022.pdf",
    2023: "https://www.gob.mx/cms/uploads/attachment/file/781941/Tabla_de_Salarios_M_nimos_2023.pdf",
    2024: "https://www.gob.mx/cms/uploads/attachment/file/873886/Tabla_de_Salarios_M_nimos_2024.pdf",
    2025: "https://www.gob.mx/cms/uploads/attachment/file/960832/Tabla_de_Salarios_M_nimos_2025.pdf"
}

# Lineas de pobreza (INEGI)
URL_CANASTA = "https://www.inegi.org.mx/contenidos/desarrollosocial/lp/tabulados/lp_2026.xlsx"


def descargar_archivo(url, nombre):
    respuesta = requests.get(
        url,
        headers={"User-Agent": "Mozilla/5.0"},
        timeout=60
    )

    if respuesta.status_code != 200:
        print("No se pudo descargar:", nombre, "- codigo", respuesta.status_code)
        return False

    ruta = CARPETA / nombre

    with open(ruta, "wb") as archivo:
        archivo.write(respuesta.content)

    print("Descargado:", nombre)
    return True


def descargar_datos():
    CARPETA.mkdir(exist_ok=True)

    for año, url in URLS_SALARIOS.items():
        descargar_archivo(url, f"tabla_salarios_{año}.pdf")

    descargar_archivo(URL_CANASTA, "lp_2026.xlsx")


if __name__ == "__main__":
    descargar_datos()
