defmodule Movimiento do
    defstruct [:codigo, :tipo, :cantidad, :fecha]
  end

  "A. Aplicar movimientos al stock de cada pieza"
    def aplicar_movimientos(piezas, movimientos) do
      Enum.map(piezas, fn pieza ->
        movs_pieza = Enum.filter(movimientos, fn mov -> mov.codigo == pieza.codigo end)

        nuevo_stock = Enum.reduce(movs_pieza, pieza.stock, fn mov, stock_actual ->
          case mov.tipo do
            :ENTRADA -> stock_actual + mov.cantidad
            :SALIDA -> stock_actual - mov.cantidad
          end
        end)

        %{pieza | stock: nuevo_stock}
      end)
    end

  "B. Leer movimientos y persistir inventario actualizado"
    def procesar_movimientos(archivo_piezas, archivo_movimientos, archivo_salida) do
      with {:ok, piezas} <- leer_piezas(archivo_piezas),
          {:ok, movimientos} <- leer_movimientos(archivo_movimientos) do

        piezas_actualizadas = aplicar_movimientos(piezas, movimientos)
        guardar_inventario(piezas_actualizadas, archivo_salida)
      end
    end

    def leer_movimientos(archivo) do
      case File.read(archivo) do
        {:ok, contenido} ->
          lineas = String.split(contenido, "\n", trim: true)

          movimientos = Enum.map(lineas, fn linea ->
            parsear_movimiento(linea)
          end)

          {:ok, movimientos}

        {:error, razon} ->
          {:error, razon}
      end
    end

    defp parsear_movimiento(linea) do
      [codigo, tipo_str, cantidad_str, fecha] = String.split(linea, ",")

      tipo = String.to_atom(tipo_str)
      {cantidad, _} = Integer.parse(cantidad_str)

      %Movimiento{
        codigo: codigo,
        tipo: tipo,
        cantidad: cantidad,
        fecha: fecha
      }
    end

    defp guardar_inventario(piezas, archivo) do
      contenido = Enum.map_join(piezas, "\n", fn pieza ->
        "#{pieza.codigo},#{pieza.nombre},#{pieza.valor},#{pieza.unidad},#{pieza.stock}"
      end)

      File.write(archivo, contenido)
    end
