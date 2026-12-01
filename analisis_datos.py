
import pandas as pd


def analizar_datos():
    datos = pd.read_csv("datos_integrados.csv")

    print("Primeros registros:")
    print(datos.head())

    print("\nPromedio de canasta por año y ámbito:")
    promedio_canasta = datos.groupby(
        ["anio", "ambito"]
    )["costo_canasta"].mean().round(2)

    print(promedio_canasta)

    print("\nPromedio de porcentaje por año y zona:")
    promedio_porcentaje = datos.groupby(
        ["anio", "zona", "ambito"]
    )["porcentaje_canasta"].mean().round(2)

    print(promedio_porcentaje)

    print("\nSalario mensual por año y zona:")
    salarios = datos.groupby(
        ["año", "zona"]
    )["salario_mensual"].first()

    print(salarios)

    print("\nResumen general:")
    print(datos.describe())


analizar_datos()
