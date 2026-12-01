import streamlit as st
import pandas as pd
import plotly.express as px
from pathlib import Path


st.set_page_config(
    page_title="Salario Mínimo vs. Canasta Básica",
    page_icon="📊",
    layout="wide",
    initial_sidebar_state="expanded"
)


ROSA = "#CB87AC"
MORADO = "#8663A4"
LILA = "#B7A1D2"
OSCURO = "#503B60"
FONDO = "#FCF8FD"


st.markdown("""
<style>
    .stApp {
        background-color: #FCF8FD;
    }

    [data-testid="stSidebar"] {
        background-color: #F2EAF6;
        border-right: 1px solid #E4D6EB;
    }

    .block-container {
        max-width: 1350px;
        padding-top: 2rem;
        padding-bottom: 3rem;
    }

    h1, h2, h3 {
        color: #503B60;
    }

    .encabezado {
        background: linear-gradient(110deg, #F3D9E9, #DDD0F1);
        border: 1px solid #E8D5EB;
        padding: 30px;
        border-radius: 20px;
        margin-bottom: 22px;
    }

    .encabezado h1 {
        color: #503B60;
        font-size: 34px;
        margin: 0;
    }

    .encabezado p {
        color: #735C81;
        font-size: 15px;
        margin-top: 10px;
        margin-bottom: 0;
    }

    .etiqueta {
        color: #8663A4;
        font-weight: 600;
        font-size: 12px;
        letter-spacing: 1px;
        margin-bottom: 8px;
    }

    [data-testid="stMetric"] {
        background-color: white;
        border: 1px solid #EADDEB;
        border-radius: 16px;
        padding: 18px;
        box-shadow: 0 3px 12px rgba(80, 59, 96, 0.05);
    }

    [data-testid="stMetricLabel"] {
        color: #786681;
    }

    [data-testid="stMetricValue"] {
        color: #503B60;
        font-size: 25px;
    }

    .explicacion {
        background-color: #F3EDF8;
        border-left: 4px solid #B7A1D2;
        border-radius: 10px;
        padding: 17px;
        color: #503B60;
        margin: 12px 0 22px 0;
        line-height: 1.7;
    }

    .pie {
        text-align: center;
        color: #85718C;
        padding-top: 24px;
        font-size: 13px;
    }

    div.stButton > button {
        border-radius: 12px;
        border: 1px solid #B7A1D2;
        color: #503B60;
    }

    div.stButton > button:hover {
        border-color: #8663A4;
        color: #8663A4;
    }
</style>
""", unsafe_allow_html=True)


def cargar_datos():
    carpeta = Path(__file__).parent
    datos = pd.read_csv(carpeta / "datos_integrados.csv")

    datos["salario_mensual"] = datos["salario_mensual"].astype(float)
    datos["costo_canasta"] = datos["costo_canasta"].astype(float)
    datos["porcentaje_canasta"] = datos["porcentaje_canasta"].astype(float)

    return datos


datos = cargar_datos()


def reiniciar():
    st.session_state["pagina"] = "📊 Inicio general"
    st.session_state["periodo"] = "Todos los años (2020-2025)"


if "pagina" not in st.session_state:
    st.session_state["pagina"] = "📊 Inicio general"

if "periodo" not in st.session_state:
    st.session_state["periodo"] = "Todos los años (2020-2025)"


# MENÚ LATERAL

st.sidebar.markdown("## 📊 Panel de análisis")
st.sidebar.caption("Salario Mínimo vs. Canasta Básica")

st.sidebar.divider()

pagina = st.sidebar.radio(
    "Navegación",
    [
        "📊 Inicio general",
        "📈 Evolución salarial",
        "🛒 Canasta alimentaria",
        "⚖️ Salario vs. Canasta",
        "📚 Datos y metodología"
    ],
    key="pagina"
)

st.sidebar.divider()

periodo = st.sidebar.selectbox(
    "Periodo de análisis",
    [
        "Todos los años (2020-2025)",
        2020, 2021, 2022, 2023, 2024, 2025
    ],
    key="periodo"
)

st.sidebar.button(
    "⌂ Volver al inicio general",
    on_click=reiniciar,
    use_container_width=True
)

st.sidebar.divider()

st.sidebar.markdown("**Información del proyecto**")
st.sidebar.caption("Universidad Autónoma de Baja California")
st.sidebar.caption("Inteligencia de Negocios")
st.sidebar.caption("Fuentes: CONASAMI e INEGI")


# PREPARACIÓN DE DATOS

salarios = datos.groupby(
    ["año", "zona"], as_index=False
)["salario_mensual"].first()

canastas = datos.groupby(
    ["año", "ambito"], as_index=False
)["costo_canasta"].mean().round(2)

comparacion = datos.groupby(
    ["año", "zona", "ambito"], as_index=False
).agg({
    "salario_mensual": "first",
    "costo_canasta": "mean",
    "porcentaje_canasta": "mean"
}).round(2)


if periodo == "Todos los años (2020-2025)":
    salarios_vista = salarios.copy()
    canastas_vista = canastas.copy()
    comparacion_vista = comparacion.copy()
    titulo_periodo = "2020 - 2025"
else:
    salarios_vista = salarios[salarios["año"] == periodo]
    canastas_vista = canastas[canastas["año"] == periodo]
    comparacion_vista = comparacion[
        comparacion["año"] == periodo
    ]
    titulo_periodo = str(periodo)


def estilo_grafica(figura, titulo):
    figura.update_layout(
        title=titulo,
        template="plotly_white",
        paper_bgcolor="white",
        plot_bgcolor="white",
        font=dict(color=OSCURO, size=13),
        height=420,
        margin=dict(l=30, r=30, t=65, b=35),
        legend_title_text=""
    )
    return figura


def mostrar_nota(texto):
    st.markdown(
        f'<div class="explicacion">{texto}</div>',
        unsafe_allow_html=True
    )


# ENCABEZADO

st.markdown("""
<div class="encabezado">
    <div class="etiqueta">UABC · PROYECTO DE ANÁLISIS DE DATOS</div>
    <h1>Salario Mínimo vs. Canasta Básica</h1>
    <p>Análisis económico en México | 2020 - 2025</p>
</div>
""", unsafe_allow_html=True)


# PÁGINA 1: INICIO GENERAL

if pagina == "📊 Inicio general":

    st.title("Resumen general")
    st.write(
        "Este proyecto analiza cómo ha cambiado el salario "
        "mínimo general y el costo de la canasta alimentaria "
        "en México, utilizando información oficial."
    )

    st.subheader(f"Panorama económico | {titulo_periodo}")

    c1, c2, c3, c4 = st.columns(4)

    with c1:
        st.metric("Años del estudio", 6)

    with c2:
        st.metric("Zonas salariales", 2)

    with c3:
        st.metric("Ámbitos alimentarios", 2)

    with c4:
        st.metric("Registros integrados", len(datos))

    st.divider()

    st.subheader("Comparación del salario mínimo")

    if periodo == "Todos los años (2020-2025)":

        fig = px.line(
            salarios_vista,
            x="año",
            y="salario_mensual",
            color="zona",
            markers=True,
            color_discrete_map={
                "Frontera Norte": ROSA,
                "Resto del pais": MORADO
            }
        )

        fig.update_traces(line_width=4, marker_size=9)
        fig.update_xaxes(dtick=1)

    else:

        fig = px.bar(
            salarios_vista,
            x="zona",
            y="salario_mensual",
            color="zona",
            color_discrete_map={
                "Frontera Norte": ROSA,
                "Resto del pais": MORADO
            },
            text_auto=",.2f"
        )

    fig = estilo_grafica(
        fig,
        "Salario mínimo mensual estimado por zona"
    )

    fig.update_yaxes(title="Pesos mensuales")
    st.plotly_chart(fig, use_container_width=True)

    mostrar_nota(
        "Esta gráfica permite comparar los salarios mínimos "
        "generales de Frontera Norte y del resto del país. "
        "Los valores mensuales se estiman multiplicando "
        "el salario diario por 30."
    )

    st.subheader("Comparación de la canasta alimentaria")

    if periodo == "Todos los años (2020-2025)":

        fig = px.line(
            canastas_vista,
            x="año",
            y="costo_canasta",
            color="ambito",
            markers=True,
            color_discrete_map={
                "rural": ROSA,
                "urbana": MORADO
            }
        )

        fig.update_traces(line_width=4, marker_size=9)
        fig.update_xaxes(dtick=1)

    else:

        fig = px.bar(
            canastas_vista,
            x="ambito",
            y="costo_canasta",
            color="ambito",
            color_discrete_map={
                "rural": ROSA,
                "urbana": MORADO
            },
            text_auto=",.2f"
        )

    fig = estilo_grafica(
        fig,
        "Costo promedio de la canasta alimentaria"
    )

    fig.update_yaxes(title="Pesos mensuales por persona")
    st.plotly_chart(fig, use_container_width=True)

    mostrar_nota(
        "La canasta alimentaria se analiza en los ámbitos "
        "rural y urbano. Estos ámbitos son diferentes de "
        "las zonas salariales, por lo que no deben "
        "interpretarse como equivalentes."
    )


# PÁGINA 2: EVOLUCIÓN SALARIAL

elif pagina == "📈 Evolución salarial":

    st.title("Evolución del salario mínimo")
    st.write(
        "Analizamos los cambios del salario mínimo general "
        "en Frontera Norte y resto del país."
    )

    zona = st.selectbox(
        "Selecciona una zona",
        ["Todas las zonas"] + sorted(datos["zona"].unique())
    )

    salarios_filtrados = salarios_vista.copy()

    if zona != "Todas las zonas":
        salarios_filtrados = salarios_filtrados[
            salarios_filtrados["zona"] == zona
        ]

    if periodo == "Todos los años (2020-2025)":

        fig = px.line(
            salarios_filtrados,
            x="año",
            y="salario_mensual",
            color="zona",
            markers=True,
            color_discrete_map={
                "Frontera Norte": ROSA,
                "Resto del pais": MORADO
            }
        )

        fig.update_traces(line_width=4, marker_size=10)
        fig.update_xaxes(dtick=1)

    else:

        fig = px.bar(
            salarios_filtrados,
            x="zona",
            y="salario_mensual",
            color="zona",
            text_auto=",.2f",
            color_discrete_map={
                "Frontera Norte": ROSA,
                "Resto del pais": MORADO
            }
        )

    fig = estilo_grafica(
        fig,
        "Evolución del salario mínimo general"
    )

    fig.update_yaxes(title="Pesos mensuales")
    st.plotly_chart(fig, use_container_width=True)

    if periodo == "Todos los años (2020-2025)":
        st.subheader("Crecimiento de 2020 a 2025")

        columnas = st.columns(2)

        for i, nombre in enumerate(
            ["Frontera Norte", "Resto del pais"]
        ):
            zona_datos = salarios[
                salarios["zona"] == nombre
            ].sort_values("año")

            inicial = zona_datos.iloc[0]["salario_mensual"]
            final = zona_datos.iloc[-1]["salario_mensual"]
            crecimiento = (final / inicial - 1) * 100

            with columnas[i]:
                st.metric(
                    nombre,
                    f"${final:,.2f}",
                    f"{crecimiento:.2f}% desde 2020"
                )

    mostrar_nota(
        "El crecimiento presentado es nominal, es decir, "
        "muestra el cambio del salario en pesos sin "
        "descontar la inflación."
    )


# PÁGINA 3: CANASTA ALIMENTARIA

elif pagina == "🛒 Canasta alimentaria":

    st.title("Análisis de la canasta alimentaria")

    st.write(
        "Esta sección muestra cómo ha cambiado el costo "
        "mensual de la alimentación básica por persona "
        "en los ámbitos rural y urbano."
    )

    ambito = st.selectbox(
        "Selecciona un ámbito",
        ["Todos los ámbitos", "rural", "urbana"]
    )

    canastas_filtradas = canastas_vista.copy()

    if ambito != "Todos los ámbitos":
        canastas_filtradas = canastas_filtradas[
            canastas_filtradas["ambito"] == ambito
        ]

    if periodo == "Todos los años (2020-2025)":

        fig = px.line(
            canastas_filtradas,
            x="año",
            y="costo_canasta",
            color="ambito",
            markers=True,
            color_discrete_map={
                "rural": ROSA,
                "urbana": MORADO
            }
        )

        fig.update_traces(line_width=4, marker_size=10)
        fig.update_xaxes(dtick=1)

    else:

        fig = px.bar(
            canastas_filtradas,
            x="ambito",
            y="costo_canasta",
            color="ambito",
            text_auto=",.2f",
            color_discrete_map={
                "rural": ROSA,
                "urbana": MORADO
            }
        )

    fig = estilo_grafica(
        fig,
        "Costo promedio mensual de la canasta"
    )

    fig.update_yaxes(title="Pesos por persona")
    st.plotly_chart(fig, use_container_width=True)

    st.subheader("Resumen de costos")

    tabla_canasta = canastas_vista.pivot(
        index="año",
        columns="ambito",
        values="costo_canasta"
    ).reset_index()

    st.dataframe(
        tabla_canasta,
        use_container_width=True,
        hide_index=True
    )

    mostrar_nota(
        "Los costos representan promedios anuales del "
        "valor mensual de la canasta alimentaria por "
        "persona, según las Líneas de Pobreza Extrema "
        "por Ingresos publicadas por INEGI."
    )


# PÁGINA 4: SALARIO VS CANASTA

elif pagina == "⚖️ Salario vs. Canasta":

    st.title("Comparación del salario y la canasta")

    st.write(
        "En esta sección analizamos qué porcentaje del "
        "salario mínimo general mensual representa el costo "
        "alimentario de una persona."
    )

    col1, col2 = st.columns(2)

    with col1:
        zona = st.selectbox(
            "Zona salarial",
            sorted(datos["zona"].unique())
        )

    with col2:
        ambito = st.selectbox(
            "Ámbito de la canasta",
            ["rural", "urbana"]
        )

    seleccion = comparacion_vista[
        (comparacion_vista["zona"] == zona) &
        (comparacion_vista["ambito"] == ambito)
    ].copy()

    seleccion["diferencia"] = (
        seleccion["salario_mensual"] -
        seleccion["costo_canasta"]
    ).round(2)

    if periodo == "Todos los años (2020-2025)":

        grafica_datos = seleccion.melt(
            id_vars="año",
            value_vars=[
                "salario_mensual",
                "costo_canasta"
            ],
            var_name="concepto",
            value_name="pesos"
        )

        grafica_datos["concepto"] = grafica_datos[
            "concepto"
        ].replace({
            "salario_mensual": "Salario mensual",
            "costo_canasta": "Canasta alimentaria"
        })

        fig = px.bar(
            grafica_datos,
            x="año",
            y="pesos",
            color="concepto",
            barmode="group",
            color_discrete_map={
                "Salario mensual": ROSA,
                "Canasta alimentaria": MORADO
            }
        )

        fig.update_xaxes(dtick=1)

    else:

        fila = seleccion.iloc[0]

        grafica_datos = pd.DataFrame({
            "concepto": [
                "Salario mensual",
                "Canasta alimentaria"
            ],
            "pesos": [
                fila["salario_mensual"],
                fila["costo_canasta"]
            ]
        })

        fig = px.bar(
            grafica_datos,
            x="concepto",
            y="pesos",
            color="concepto",
            text_auto=",.2f",
            color_discrete_map={
                "Salario mensual": ROSA,
                "Canasta alimentaria": MORADO
            }
        )

    fig = estilo_grafica(
        fig,
        "Comparación del salario y costo alimentario"
    )

    fig.update_yaxes(title="Pesos mensuales")
    st.plotly_chart(fig, use_container_width=True)

    st.subheader("Porcentaje del salario")

    if periodo == "Todos los años (2020-2025)":

        fig2 = px.line(
            seleccion,
            x="año",
            y="porcentaje_canasta",
            markers=True,
            color_discrete_sequence=[MORADO]
        )

        fig2.update_traces(line_width=4, marker_size=10)
        fig2.update_xaxes(dtick=1)

    else:

        fig2 = px.bar(
            seleccion,
            x="año",
            y="porcentaje_canasta",
            text_auto=".2f",
            color_discrete_sequence=[MORADO]
        )

        fig2.update_xaxes(dtick=1)

    fig2 = estilo_grafica(
        fig2,
        "Porcentaje del salario representado por la canasta"
    )

    fig2.update_yaxes(title="Porcentaje (%)")
    st.plotly_chart(fig2, use_container_width=True)

    st.subheader("Resultados de la comparación")

    columnas = st.columns(3)

    with columnas[0]:
        st.metric(
            "Porcentaje promedio",
            f"{seleccion['porcentaje_canasta'].mean():.2f}%"
        )

    with columnas[1]:
        st.metric(
            "Salario mensual promedio",
            f"${seleccion['salario_mensual'].mean():,.2f}"
        )

    with columnas[2]:
        st.metric(
            "Diferencia mensual promedio",
            f"${seleccion['diferencia'].mean():,.2f}"
        )

    mostrar_nota(
        "La diferencia mensual es únicamente el salario "
        "estimado menos el costo alimentario de una persona. "
        "No representa dinero disponible después de cubrir "
        "todos los gastos de un hogar."
    )


# PÁGINA 5: DATOS Y METODOLOGÍA

elif pagina == "📚 Datos y metodología":

    st.title("Datos y metodología")

    st.write(
        "En esta sección puedes revisar la información "
        "utilizada para elaborar las gráficas."
    )

    st.subheader("Origen de los datos")

    st.markdown("""
    **CONASAMI:** salarios mínimos generales de México,
    diferenciando Frontera Norte y resto del país.

    **INEGI:** Líneas de Pobreza Extrema por Ingresos,
    correspondientes al costo de la canasta alimentaria
    rural y urbana.
    """)

    st.subheader("Proceso del proyecto")

    st.markdown("""
    1. Extracción de datos oficiales.
    2. Limpieza y transformación con Pandas.
    3. Almacenamiento en SQL Server.
    4. Integración de salarios y canasta alimentaria.
    5. Análisis estadístico.
    6. Visualización mediante Streamlit y Plotly.
    """)

    st.subheader("Fórmulas utilizadas")

    st.latex(
        r"Salario\ mensual = Salario\ diario \times 30"
    )

    st.latex(
        r"Porcentaje = \frac{Costo\ de\ canasta}"
        r"{Salario\ mensual} \times 100"
    )

    st.latex(
        r"Diferencia = Salario\ mensual - Costo\ de\ canasta"
    )

    st.subheader("Base de datos integrada")

    if periodo == "Todos los años (2020-2025)":
        tabla = datos.copy()
    else:
        tabla = datos[datos["año"] == periodo].copy()

    st.dataframe(
        tabla,
        use_container_width=True,
        hide_index=True
    )

    st.download_button(
        "📥 Descargar CSV",
        data=tabla.to_csv(
            index=False
        ).encode("utf-8-sig"),
        file_name="datos_salario_canasta.csv",
        mime="text/csv"
    )

    mostrar_nota(
        "La canasta es un costo mensual por persona. "
        "Las zonas salariales y los ámbitos rural/urbano "
        "son clasificaciones independientes. Los resultados "
        "no consideran otros gastos familiares ni representan "
        "una medición completa del poder adquisitivo."
    )


# PIE DE PÁGINA

st.divider()

st.markdown("""
<div class="pie">
    Universidad Autónoma de Baja California<br>
    Licenciatura en Inteligencia de Negocios<br>
    Proyecto Final | México, 2020 - 2025<br>
    Fuentes: CONASAMI e INEGI
</div>
""", unsafe_allow_html=True)
