defmodule Inventario do

  "A. Función leer_piezas/1 que lee el CSV y retorna {:ok, [Pieza]} o {:error, razon}"

    defstruct [:codigo, :nombre, :valor, :unidad, :stock]

    def leer_piezas(archivo) do
      case File.read(archivo) do
        {:ok, contenido} ->
          lineas = String.split(contenido, "\n", trim: true)

          piezas = Enum.map(lineas, fn linea ->
            parsear_pieza(linea)
          end)

          errores = Enum.filter(piezas, fn
            {:error, _} -> true
            _ -> false
          end)

          if Enum.empty?(errores) do
            piezas_validas = Enum.map(piezas, fn {:ok, pieza} -> pieza end)
            {:ok, piezas_validas}
          else
            {:error, "Datos inválidos en el archivo"}
          end

        {:error, razon} ->
          {:error, razon}
      end
    end

    defp parsear_pieza(linea) do
      partes = String.split(linea, ",")

      case partes do
        [codigo, tipo_nombre_valor, unidad_stock] ->
          [tipo | resto] = String.split(tipo_nombre_valor, ",")

          case resto do
            [nombre_str, valor_str] ->
              [unidad, stock_str] = String.split(unidad_stock, ",")

              case Integer.parse(valor_str) do
                {valor, _} ->
                  case Integer.parse(stock_str) do
                    {stock, _} ->
                      pieza = %Inventario{
                        codigo: codigo,
                        nombre: tipo <> "," <> nombre_str,
                        valor: valor,
                        unidad: unidad,
                        stock: stock
                      }
                      {:ok, pieza}
                    :error -> {:error, "Stock inválido"}
                  end
                :error -> {:error, "Valor inválido"}
              end
            _ -> {:error, "Formato incorrecto"}
          end
        _ -> {:error, "Formato incorrecto"}
      end
    end

  "B. Función recursiva contar_stock_bajo/2 que cuenta piezas con stock < umbral"
    def contar_piezas_stock([]), do: 0

    def contar_piezas_stock([%Pieza{stock: stock} = pieza | resto], t) do
      if stock < t do
        1 + contar_piezas_stock(resto)
      else
        contar_piezas_stock(resto)
      end
    end

end
