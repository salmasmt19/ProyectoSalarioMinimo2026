
import streamlit as st
import pandas as pd
import plotly.express as px
from base_datos import conectar


def consultar_datos():
    conexion = conectar()
    consulta = """
    SELECT s.año, p.nombre_profesion AS profesion,
           z.nombre_zona AS zona,
           s.salario_diario, s.salario_mensual,
           s.salario_anual
    FROM Salario s
    INNER JOIN Profesion p
    ON s.id_profesion = p.id_profesion
    INNER JOIN Zona z
    ON s.id_zona = z.id_zona
    """
    cursor = conexion.cursor()
    cursor.execute(consulta)
    columnas = [columna[0] for columna in cursor.description]
    datos = pd.DataFrame.from_records(
        cursor.fetchall(), columns=columnas
    )
    cursor.close()
    conexion.close()
    datos["salario_diario"] = datos["salario_diario"].astype(float)
    datos["salario_mensual"] = datos["salario_mensual"].astype(float)
    datos["salario_anual"] = datos["salario_anual"].astype(float)
    return datos


st.title("Análisis del Salario Mínimo en México")
st.write("Datos oficiales de CONASAMI de 2023 a 2025")

datos = consultar_datos()

st.sidebar.header("Filtros")
año = st.sidebar.selectbox(
    "Selecciona un año",
    sorted(datos["año"].unique())
)

zona = st.sidebar.selectbox(
    "Selecciona una zona",
    sorted(datos["zona"].unique())
)

st.header("Dashboard 1. Comparación por zona")

promedios = datos.groupby(
    ["año", "zona"], as_index=False
)["salario_diario"].mean()

grafica1 = px.bar(
    promedios,
    x="año",
    y="salario_diario",
    color="zona",
    barmode="group",
    title="Salario diario promedio por zona"
)

st.plotly_chart(grafica1, use_container_width=True)

st.header("Dashboard 2. Evolución por profesión")

profesion = st.selectbox(
    "Selecciona una profesión",
    sorted(datos["profesion"].unique())
)

filtrados = datos[
    (datos["profesion"] == profesion) &
    (datos["zona"] == zona)
]

grafica2 = px.line(
    filtrados,
    x="año",
    y="salario_diario",
    markers=True,
    title="Evolución del salario diario"
)

st.plotly_chart(grafica2, use_container_width=True)

st.header("Dashboard 3. Comparación de profesiones")

datos_año = datos[
    (datos["año"] == año) &
    (datos["zona"] == zona)
]

grafica3 = px.bar(
    datos_año.sort_values(
        "salario_diario", ascending=False
    ).head(10),
    x="profesion",
    y="salario_diario",
    title="10 profesiones con mayor salario diario"
)

st.plotly_chart(grafica3, use_container_width=True)

st.subheader("Datos utilizados")
st.dataframe(datos_año)
