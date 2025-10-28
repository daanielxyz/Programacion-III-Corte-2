"""
STRUCT + RECURSIVIDAD + CSV
"""

"RSC1. Reporte de ventas por cliente con clasificación.
  -Definir %Venta{ id, cliente, valor }.
  -Leer ventas.csv con id,cliente,valor.
  -Calcular por recursividad el total vendido por cliente (sin Enum.group_by/2 ni Enum.sum/1).
  -Clasificar a cada cliente en ALTO (≥ 300000), MEDIO (≥ 150000 y < 300000) o BAJO (< 150000).
  -Escribir reporte_clientes.csv con cliente,total,clasificacion.
"
defmodule Venta do
  defstruct id: "", cliente: "", valor: 0

  def crear(id, cliente, valor) do
    %Venta{id: id, cliente: cliente, valor: valor}
  end
end

defmodule ReporteVentas do
  def generar_reporte do
    case File.read("ventas.csv") do
      {:ok, contenido} ->
        [_header | filas] = String.split(contenido, "\n")

        ventas = parsear_ventas(filas)
        totales_por_cliente = calcular_totales_recursivo(ventas, %{})

        escribir_reporte(totales_por_cliente)

      {:error, reason} ->
        IO.puts("Error: #{reason}")
    end
  end

  defp parsear_ventas([]), do: []
  defp parsear_ventas([linea | resto]) do
    case String.split(linea, ",") do
      [id, cliente, valor] ->
        venta = Venta.crear(
          String.trim(id),
          String.trim(cliente),
          String.trim(valor) |> String.to_float()
        )
        [venta | parsear_ventas(resto)]

      _ ->
        parsear_ventas(resto)
    end
  end

  defp calcular_totales_recursivo([%Venta{cliente: cliente, valor: valor} | resto], acumulador) do
    total_actual = Map.get(acumulador, cliente, 0)
    nuevo_total = total_actual + valor
    nuevo_acumulador = Map.put(acumulador, cliente, nuevo_total)

    calcular_totales_recursivo(resto, nuevo_acumulador)
  end

  defp clasificar(total) when total >= 300_000, do: "ALTO"
  defp clasificar(total) when total >= 150_000, do: "MEDIO"
  defp clasificar(_), do: "BAJO"

  defp escribir_reporte(totales) do
    lineas = Enum.map(totales, fn {cliente, total} ->
      clasificacion = clasificar(total)
      "#{cliente},#{total},#{clasificacion}"
    end)

    contenido = "cliente,total,clasificacion\n" <> Enum.join(lineas, "\n")
    File.write("reporte_clientes.csv", contenido)
  end
end

ReporteVentas.generar_reporte()
