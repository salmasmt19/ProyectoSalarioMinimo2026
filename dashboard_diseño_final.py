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
st.sidebar.caption("Paulina Athenea Arévalos Bueno")
st.sidebar.caption("Kenya Avalos Sánchez")
st.sidebar.caption("Elisa Paulina Holguín Valverde")
st.sidebar.caption("Salma Shandel Martínez Tlaxcuapan")
st.sidebar.caption("Grupo 951")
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

# Personas que alcanza a alimentar el salario
comparacion["canastas"] = (
    comparacion["salario_mensual"] / comparacion["costo_canasta"]
).round(2)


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

# Primer y ultimo año que hay en los datos
año_inicial = salarios["año"].min()
año_final = salarios_vista["año"].max()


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


def kpi_color(valor, nivel_bajo, nivel_alto):
    if valor < nivel_bajo:
        return "🔴"
    elif valor < nivel_alto:
        return "🟡"
    else:
        return "🟢"


# ENCABEZADO

st.markdown("""
<div class="encabezado">
    <div class="etiqueta">UABC · PROYECTO DE PROGRAMACIÓN PARA LA EXTRACCIÓN DE DATOS</div>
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

    with st.expander("❓ Preguntas que responde este proyecto"):
        st.markdown("""
        1. ¿Cuánto ha crecido el salario mínimo de 2020 a 2025? (Evolución salarial)
        2. ¿Cuánto ha subido el costo de la canasta alimentaria? (Canasta alimentaria)
        3. ¿Qué parte del salario se va en comida y cuántas personas alcanza a alimentar? (Salario vs. Canasta)
        4. ¿Hay diferencia entre Frontera Norte y el resto del país?
        """)

    st.subheader(f"Panorama económico | {titulo_periodo}")

    # KPIs
    fn_final = salarios[
        (salarios["año"] == año_final) &
        (salarios["zona"] == "Frontera Norte")
    ]["salario_mensual"].iloc[0]
    fn_inicial = salarios[
        (salarios["año"] == año_inicial) &
        (salarios["zona"] == "Frontera Norte")
    ]["salario_mensual"].iloc[0]

    resto_final = salarios[
        (salarios["año"] == año_final) &
        (salarios["zona"] == "Resto del pais")
    ]["salario_mensual"].iloc[0]
    resto_inicial = salarios[
        (salarios["año"] == año_inicial) &
        (salarios["zona"] == "Resto del pais")
    ]["salario_mensual"].iloc[0]

    urbana_final = canastas[
        (canastas["año"] == año_final) &
        (canastas["ambito"] == "urbana")
    ]["costo_canasta"].iloc[0]
    urbana_inicial = canastas[
        (canastas["año"] == año_inicial) &
        (canastas["ambito"] == "urbana")
    ]["costo_canasta"].iloc[0]

    porcentaje_prom = comparacion_vista["porcentaje_canasta"].mean()

    c1, c2, c3, c4 = st.columns(4)

    with c1:
        st.metric(
            f"Salario Frontera Norte {año_final}",
            f"${fn_final:,.2f}",
            f"{(fn_final / fn_inicial - 1) * 100:.1f}% vs {año_inicial}"
        )

    with c2:
        st.metric(
            f"Salario resto del país {año_final}",
            f"${resto_final:,.2f}",
            f"{(resto_final / resto_inicial - 1) * 100:.1f}% vs {año_inicial}"
        )

    with c3:
        st.metric(
            f"Canasta urbana {año_final}",
            f"${urbana_final:,.2f}",
            f"{(urbana_final / urbana_inicial - 1) * 100:.1f}% vs {año_inicial}"
        )

    with c4:
        st.metric(
            "% del salario en comida (prom.)",
            f"{porcentaje_prom:.2f}%"
        )

    st.divider()

    col1, col2 = st.columns(2)

    with col1:
        st.subheader("Salario mínimo")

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

        fig = estilo_grafica(fig, "Salario mínimo mensual por zona")
        fig.update_yaxes(title="Pesos mensuales")
        st.plotly_chart(fig, width="stretch")

    with col2:
        st.subheader("Canasta alimentaria")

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

        fig = estilo_grafica(fig, "Costo de la canasta por persona")
        fig.update_yaxes(title="Pesos mensuales por persona")
        st.plotly_chart(fig, width="stretch")

    # Crecimiento del primer al ultimo año
    st.subheader("¿Qué creció más de 2020 a 2025?")

    conceptos = []
    tipos = []
    valores = []

    for nombre in ["Frontera Norte", "Resto del pais"]:
        zona_datos = salarios[
            salarios["zona"] == nombre
        ].sort_values("año")
        inicial = zona_datos.iloc[0]["salario_mensual"]
        final = zona_datos.iloc[-1]["salario_mensual"]
        conceptos.append(f"Salario {nombre}")
        tipos.append("Salario")
        valores.append(round((final / inicial - 1) * 100, 2))

    for nombre in ["rural", "urbana"]:
        ambito_datos = canastas[
            canastas["ambito"] == nombre
        ].sort_values("año")
        inicial = ambito_datos.iloc[0]["costo_canasta"]
        final = ambito_datos.iloc[-1]["costo_canasta"]
        conceptos.append(f"Canasta {nombre}")
        tipos.append("Canasta")
        valores.append(round((final / inicial - 1) * 100, 2))

    df_crecimiento = pd.DataFrame({
        "concepto": conceptos,
        "tipo": tipos,
        "crecimiento": valores
    }).sort_values(
        "crecimiento", ascending=False
    )

    fig = px.bar(
        df_crecimiento,
        x="concepto",
        y="crecimiento",
        color="tipo",
        text_auto=".1f",
        color_discrete_map={
            "Salario": ROSA,
            "Canasta": MORADO
        }
    )

    fig = estilo_grafica(fig, "Crecimiento nominal 2020-2025 (%)")
    fig.update_xaxes(title="")
    fig.update_yaxes(title="Crecimiento (%)")
    st.plotly_chart(fig, width="stretch")

    mostrar_nota(
        "Aquí se comparan los cuatro conceptos con la misma "
        "medida: cuánto subieron en porcentaje desde 2020. "
        "Las barras rosas son salarios y las moradas son la "
        "canasta. Si la barra del salario es más alta, el "
        "salario creció más rápido que el costo de la comida."
    )


# PÁGINA 2: EVOLUCIÓN SALARIAL

elif pagina == "📈 Evolución salarial":

    st.title("Dashboard 1. Evolución del salario mínimo")
    st.write(
        "**Pregunta:** ¿Cuánto ha crecido el salario mínimo "
        "y qué tan grande es la diferencia entre Frontera "
        "Norte y el resto del país?"
    )

    with st.container(border=True):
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
        fig = px.area(
            salarios_filtrados,
            x="año",
            y="salario_mensual",
            color="zona",
            color_discrete_map={
                "Frontera Norte": ROSA,
                "Resto del pais": MORADO
            }
        )
        # Cada zona desde cero, sin sumar una sobre otra
        fig.update_traces(stackgroup=None, fill="tozeroy")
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

    fig = estilo_grafica(fig, "Evolución del salario mínimo general")
    fig.update_yaxes(title="Pesos mensuales")
    st.plotly_chart(fig, width="stretch")

    if periodo == "Todos los años (2020-2025)":

        st.subheader("Crecimiento de 2020 a 2025")

        columnas = st.columns(2)

        for i, nombre in enumerate(["Frontera Norte", "Resto del pais"]):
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

        col1, col2 = st.columns(2)

        # Aumento por año
        with col1:
            años = []
            zonas = []
            aumentos = []

            for nombre in ["Frontera Norte", "Resto del pais"]:
                zona_datos = salarios[
                    salarios["zona"] == nombre
                ].sort_values("año")

                for j in range(1, len(zona_datos)):
                    anterior = zona_datos.iloc[j - 1]["salario_mensual"]
                    actual = zona_datos.iloc[j]["salario_mensual"]
                    años.append(zona_datos.iloc[j]["año"])
                    zonas.append(nombre)
                    aumentos.append(round(actual - anterior, 2))

            df_aumentos = pd.DataFrame({
                "año": años,
                "zona": zonas,
                "aumento": aumentos
            })

            if zona != "Todas las zonas":
                df_aumentos = df_aumentos[df_aumentos["zona"] == zona]

            fig = px.bar(
                df_aumentos,
                x="año",
                y="aumento",
                color="zona",
                barmode="group",
                text_auto=",.0f",
                color_discrete_map={
                    "Frontera Norte": ROSA,
                    "Resto del pais": MORADO
                }
            )
            fig = estilo_grafica(fig, "Aumento mensual respecto al año anterior")
            fig.update_xaxes(dtick=1)
            fig.update_yaxes(title="Pesos")
            st.plotly_chart(fig, width="stretch")

        # Brecha entre zonas
        with col2:
            tabla_zonas = salarios.pivot(
                index="año",
                columns="zona",
                values="salario_mensual"
            ).reset_index()

            tabla_zonas["brecha"] = (
                tabla_zonas["Frontera Norte"] -
                tabla_zonas["Resto del pais"]
            ).round(2)

            fig = px.bar(
                tabla_zonas,
                x="año",
                y="brecha",
                text_auto=",.0f",
                color_discrete_sequence=[LILA]
            )
            fig = estilo_grafica(fig, "Brecha: Frontera Norte menos resto del país")
            fig.update_xaxes(dtick=1)
            fig.update_yaxes(title="Pesos")
            st.plotly_chart(fig, width="stretch")

    mostrar_nota(
        "La primera gráfica muestra la tendencia. La de la "
        "izquierda dice cuántos pesos subió el salario cada "
        "año, y la de la derecha cuánto más gana al mes una "
        "persona en Frontera Norte que en el resto del país. "
        "El crecimiento es nominal, es decir, sin descontar "
        "la inflación."
    )


# PÁGINA 3: CANASTA ALIMENTARIA

elif pagina == "🛒 Canasta alimentaria":

    st.title("Dashboard 2. Análisis de la canasta alimentaria")

    st.write(
        "**Pregunta:** ¿Cuánto ha subido el costo de la "
        "alimentación básica por persona y qué tan distinto "
        "es en el campo y en la ciudad?"
    )

    with st.container(border=True):
        ambito = st.selectbox(
            "Selecciona un ámbito",
            ["Todos los ámbitos", "rural", "urbana"]
        )

    canastas_filtradas = canastas_vista.copy()

    if ambito != "Todos los ámbitos":
        canastas_filtradas = canastas_filtradas[
            canastas_filtradas["ambito"] == ambito
        ]

    # KPIs
    columnas = st.columns(2)

    for i, nombre in enumerate(["rural", "urbana"]):
        ambito_datos = canastas[
            canastas["ambito"] == nombre
        ].sort_values("año")

        inicial = ambito_datos.iloc[0]["costo_canasta"]
        final = ambito_datos.iloc[-1]["costo_canasta"]
        crecimiento = (final / inicial - 1) * 100

        with columnas[i]:
            st.metric(
                f"Canasta {nombre} {año_final}",
                f"${final:,.2f}",
                f"{crecimiento:.2f}% desde 2020"
            )

    col1, col2 = st.columns(2)

    with col1:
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

        fig = estilo_grafica(fig, "Costo promedio mensual de la canasta")
        fig.update_yaxes(title="Pesos por persona")
        st.plotly_chart(fig, width="stretch")

    # Grafica de cajas
    with col2:
        datos_canasta = datos[datos["zona"] == "Frontera Norte"]

        if periodo != "Todos los años (2020-2025)":
            datos_canasta = datos_canasta[datos_canasta["año"] == periodo]

        if ambito != "Todos los ámbitos":
            datos_canasta = datos_canasta[datos_canasta["ambito"] == ambito]

        fig = px.box(
            datos_canasta,
            x="año",
            y="costo_canasta",
            color="ambito",
            color_discrete_map={
                "rural": ROSA,
                "urbana": MORADO
            }
        )
        fig = estilo_grafica(fig, "Variación mensual del costo en cada año")
        fig.update_xaxes(dtick=1)
        fig.update_yaxes(title="Pesos por persona")
        st.plotly_chart(fig, width="stretch")

    with st.expander("¿Cómo leer la gráfica de cajas?"):
        st.write(
            "Cada caja junta los costos de los meses de un año. "
            "La línea de en medio es el valor típico, y entre "
            "más alta es la caja, más cambió el precio durante "
            "ese año."
        )

    st.subheader("Resumen de costos")

    tabla_canasta = canastas_vista.pivot(
        index="año",
        columns="ambito",
        values="costo_canasta"
    ).reset_index()

    tabla_canasta["diferencia_urbana_rural"] = (
        tabla_canasta["urbana"] - tabla_canasta["rural"]
    ).round(2)

    st.dataframe(
        tabla_canasta,
        width="stretch",
        hide_index=True
    )

    mostrar_nota(
        "Los costos representan promedios anuales del "
        "valor mensual de la canasta alimentaria por "
        "persona, según las Líneas de Pobreza Extrema "
        "por Ingresos publicadas por INEGI. La última "
        "columna muestra cuánto más cuesta comer en la "
        "ciudad que en el campo."
    )


# PÁGINA 4: SALARIO VS CANASTA

elif pagina == "⚖️ Salario vs. Canasta":

    st.title("Dashboard 3. Comparación del salario y la canasta")

    st.write(
        "**Pregunta:** ¿Qué parte del salario mínimo se va "
        "en comida y a cuántas personas alcanza a alimentar?"
    )

    with st.container(border=True):
        col1, col2, col3 = st.columns(3)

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

        with col3:
            personas = st.slider(
                "Personas que comen de este salario",
                1, 6, 1
            )

    seleccion = comparacion_vista[
        (comparacion_vista["zona"] == zona) &
        (comparacion_vista["ambito"] == ambito)
    ].copy()

    # Canasta por numero de personas
    seleccion["canasta_hogar"] = (
        seleccion["costo_canasta"] * personas
    ).round(2)

    seleccion["porcentaje_hogar"] = (
        seleccion["canasta_hogar"] /
        seleccion["salario_mensual"] * 100
    ).round(2)

    seleccion["diferencia"] = (
        seleccion["salario_mensual"] -
        seleccion["canasta_hogar"]
    ).round(2)

    # KPIs
    fila_final = seleccion[seleccion["año"] == año_final].iloc[0]
    canastas_alcanza = fila_final["canastas"]

    columnas = st.columns(3)

    with columnas[0]:
        st.metric(
            f"% del salario en comida ({año_final})",
            f"{fila_final['porcentaje_hogar']:.2f}%"
        )

    with columnas[1]:
        st.metric(
            f"Lo que queda al mes ({año_final})",
            f"${fila_final['diferencia']:,.2f}"
        )

    with columnas[2]:
        color = kpi_color(canastas_alcanza, 2, 4)
        st.metric(
            "Personas que alcanza a alimentar",
            f"{canastas_alcanza:.2f}",
            color
        )

    col1, col2 = st.columns([2, 1])

    with col1:
        if periodo == "Todos los años (2020-2025)":
            grafica_datos = seleccion.melt(
                id_vars="año",
                value_vars=["salario_mensual", "canasta_hogar"],
                var_name="concepto",
                value_name="pesos"
            )
            grafica_datos["concepto"] = grafica_datos["concepto"].replace({
                "salario_mensual": "Salario mensual",
                "canasta_hogar": "Canasta del hogar"
            })

            fig = px.bar(
                grafica_datos,
                x="año",
                y="pesos",
                color="concepto",
                barmode="group",
                text_auto=",.0f",
                color_discrete_map={
                    "Salario mensual": ROSA,
                    "Canasta del hogar": MORADO
                }
            )
            fig.update_xaxes(dtick=1)
        else:
            grafica_datos = pd.DataFrame({
                "concepto": ["Salario mensual", "Canasta del hogar"],
                "pesos": [
                    fila_final["salario_mensual"],
                    fila_final["canasta_hogar"]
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
                    "Canasta del hogar": MORADO
                }
            )

        fig = estilo_grafica(fig, f"Salario vs. comida de {personas} persona(s)")
        fig.update_yaxes(title="Pesos mensuales")
        st.plotly_chart(fig, width="stretch")

    # Grafica de dona
    with col2:
        restante = fila_final["diferencia"]

        if restante > 0:
            dona = pd.DataFrame({
                "concepto": ["Comida", "Lo que queda"],
                "pesos": [fila_final["canasta_hogar"], restante]
            })

            fig = px.pie(
                dona,
                names="concepto",
                values="pesos",
                hole=0.5,
                color_discrete_sequence=[MORADO, LILA]
            )
            fig = estilo_grafica(fig, f"¿A dónde se va el salario? ({año_final})")
            st.plotly_chart(fig, width="stretch")
        else:
            st.warning(
                f"Con {personas} personas, la canasta cuesta más "
                "que el salario completo."
            )

    st.subheader("Porcentaje del salario por zona y ámbito")

    porcentajes = comparacion_vista.copy()
    porcentajes["porcentaje_hogar"] = (
        porcentajes["costo_canasta"] * personas /
        porcentajes["salario_mensual"] * 100
    ).round(2)

    if periodo == "Todos los años (2020-2025)":
        fig2 = px.line(
            porcentajes,
            x="año",
            y="porcentaje_hogar",
            color="zona",
            facet_col="ambito",
            markers=True,
            color_discrete_map={
                "Frontera Norte": ROSA,
                "Resto del pais": MORADO
            }
        )
        fig2.update_traces(line_width=4, marker_size=9)
        fig2.update_xaxes(dtick=1)
    else:
        fig2 = px.bar(
            porcentajes,
            x="zona",
            y="porcentaje_hogar",
            color="zona",
            facet_col="ambito",
            text_auto=".2f",
            color_discrete_map={
                "Frontera Norte": ROSA,
                "Resto del pais": MORADO
            }
        )

    fig2 = estilo_grafica(fig2, "Porcentaje del salario que se va en la canasta")
    fig2.update_yaxes(title="Porcentaje (%)")
    st.plotly_chart(fig2, width="stretch")

    # Animacion
    if periodo == "Todos los años (2020-2025)":

        st.subheader("Animación: salario contra canasta, año por año")

        fig3 = px.scatter(
            comparacion,
            x="costo_canasta",
            y="salario_mensual",
            color="zona",
            size="canastas",
            facet_col="ambito",
            hover_name="zona",
            animation_frame="año",
            range_x=[0, comparacion["costo_canasta"].max() * 1.2],
            range_y=[0, comparacion["salario_mensual"].max() * 1.2],
            size_max=40,
            color_discrete_map={
                "Frontera Norte": ROSA,
                "Resto del pais": MORADO
            }
        )
        fig3 = estilo_grafica(fig3, "Salario mensual vs. costo de la canasta")
        fig3.update_layout(height=480)
        fig3.update_xaxes(title="Canasta por persona")
        fig3.update_yaxes(title="Salario mensual")
        st.plotly_chart(fig3, width="stretch")

        with st.expander("¿Cómo leer la animación?"):
            st.write(
                "Presiona ▶ para ver los años. Cada círculo es "
                "una zona. Si el círculo sube más de lo que se "
                "mueve a la derecha, el salario está creciendo "
                "más rápido que la comida. El tamaño del círculo "
                "es el número de personas que alcanza a alimentar."
            )

    mostrar_nota(
        "La canasta es por persona, por eso el control de "
        "personas la multiplica. La diferencia es el salario "
        "menos la comida de esas personas; no representa "
        "dinero libre, porque faltan renta, transporte y "
        "otros gastos del hogar."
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

    st.latex(
        r"Personas\ que\ alcanza = \frac{Salario\ mensual}"
        r"{Costo\ de\ canasta}"
    )

    st.subheader("Base de datos integrada")

    if periodo == "Todos los años (2020-2025)":
        tabla = datos.copy()
    else:
        tabla = datos[datos["año"] == periodo].copy()

    st.dataframe(
        tabla,
        width="stretch",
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
    Fuentes: CONASAMI e INEGI
</div>
""", unsafe_allow_html=True)