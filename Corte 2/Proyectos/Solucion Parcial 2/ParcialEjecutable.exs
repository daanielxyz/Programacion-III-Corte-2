defmodule Pieza do
  @moduledoc """
  Estructura que representa una pieza del inventario
  """
  defstruct [:codigo, :nombre, :valor, :unidad, :stock]
end

defmodule Movimiento do
  @moduledoc """
  Estructura que representa un movimiento de inventario
  """
  defstruct [:codigo, :tipo, :cantidad, :fecha]
end

defmodule Inventario do
  @moduledoc """
  Sistema de gestión de inventario - Parcial 2 Programación III
  Estudiante: Jose Daniel Valencia - Santiago Arias
  """

  # ============================================
  # PUNTO 1A: Leer archivo de piezas
  # ============================================
  def leer_piezas(archivo) do
    case File.read(archivo) do
      {:ok, contenido} ->
        lineas = String.split(contenido, "\n", trim: true)

        piezas = Enum.map(lineas, &parsear_pieza/1)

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
      [codigo, nombre, valor_str, unidad, stock_str] ->
        with {valor, _} <- Integer.parse(valor_str),
            {stock, _} <- Integer.parse(stock_str) do
          pieza = %Pieza{
            codigo: String.trim(codigo),
            nombre: String.trim(nombre),
            valor: valor,
            unidad: String.trim(unidad),
            stock: stock
          }
          {:ok, pieza}
        else
          _ -> {:error, "Valor o stock inválido"}
        end
      _ -> {:error, "Formato incorrecto"}
    end
  end

  # ============================================
  # PUNTO 1B: Contar piezas con stock bajo (recursivo)
  # ============================================
  def contar_stock_bajo(piezas, t) do
    contar_stock_bajo_rec(piezas, t)
  end

  defp contar_stock_bajo_rec([], _t), do: 0

  defp contar_stock_bajo_rec([pieza | resto], t) do
    if pieza.stock < t do
      1 + contar_stock_bajo_rec(resto, t)
    else
      contar_stock_bajo_rec(resto, t)
    end
  end

  # ============================================
  # PUNTO 2A: Aplicar movimientos al stock
  # ============================================
  def aplicar_movimientos(piezas, movimientos) do
    Enum.map(piezas, fn pieza ->
      movs_pieza = Enum.filter(movimientos, fn mov ->
        mov.codigo == pieza.codigo
      end)

      nuevo_stock = Enum.reduce(movs_pieza, pieza.stock, fn mov, stock_actual ->
        case mov.tipo do
          :ENTRADA -> stock_actual + mov.cantidad
          :SALIDA -> stock_actual - mov.cantidad
        end
      end)

      %{pieza | stock: nuevo_stock}
    end)
  end

  # ============================================
  # PUNTO 2B: Leer movimientos y persistir resultado
  # ============================================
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

        movimientos = Enum.map(lineas, &parsear_movimiento/1)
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
      codigo: String.trim(codigo),
      tipo: tipo,
      cantidad: cantidad,
      fecha: String.trim(fecha)
    }
  end

  defp guardar_inventario(piezas, archivo) do
    contenido = Enum.map_join(piezas, "\n", fn pieza ->
      "#{pieza.codigo},#{pieza.nombre},#{pieza.valor},#{pieza.unidad},#{pieza.stock}"
    end)

    File.write(archivo, contenido)
  end

  # ============================================
  # PUNTO 3: Suma de movimientos en rango de fechas (recursivo)
  # ============================================
  def suma_movimientos_rango(movimientos, fecha_ini, fecha_fin) do
    suma_movimientos_rec(movimientos, fecha_ini, fecha_fin, 0)
  end

  defp suma_movimientos_rec([], _ini, _fin, acumulador), do: acumulador

  defp suma_movimientos_rec([mov | resto], ini, fin, acumulador) do
    if mov.fecha >= ini and mov.fecha <= fin do
      suma_movimientos_rec(resto, ini, fin, acumulador + mov.cantidad)
    else
      suma_movimientos_rec(resto, ini, fin, acumulador)
    end
  end

  # ============================================
  # PUNTO 4: Eliminar duplicados por código (recursivo)
  # ============================================
  def eliminar_duplicados([]), do: []

  def eliminar_duplicados([cabeza | cola]) do
    codigo = cabeza.codigo
    cola = eliminar_duplicados(cola)

    if codigo in cola do
      cola
    else
      [codigo|cola]
    end
  end
end

# ============================================
# MÓDULO DE DEMOSTRACIÓN
# ============================================
defmodule Demo do
  @moduledoc """
  Módulo para demostrar el funcionamiento de todas las funciones
  """

  def crear_archivos_ejemplo do
    piezas_csv = """
    COD123,Resistor 47 ohm,120,unidad,50
    COD124,Capacitor 100 uF,35,unidad,8
    COD125,LED Rojo,15,unidad,100
    COD126,Transistor NPN,80,unidad,3
    """
    File.write("piezas.csv", piezas_csv)


    movimientos_csv = """
    COD123,ENTRADA,50,2025-09-10
    COD124,SALIDA,10,2025-09-12
    COD125,ENTRADA,20,2025-09-15
    COD123,SALIDA,30,2025-09-20
    COD126,ENTRADA,15,2025-10-01
    """
    File.write("movimientos.csv", movimientos_csv)

    IO.puts("✓ Archivos de ejemplo creados: piezas.csv y movimientos.csv")
  end

  def ejecutar_demostracion do
    IO.puts("\n" <> String.duplicate("=", 70))
    IO.puts("DEMOSTRACIÓN - SISTEMA DE INVENTARIO")
    IO.puts("Parcial 2 - Programación III")
    IO.puts(String.duplicate("=", 70) <> "\n")


    crear_archivos_ejemplo()

    # PUNTO 1A: Leer piezas
    IO.puts("\n--- PUNTO 1A: Leer archivo de piezas ---")
    case Inventario.leer_piezas("piezas.csv") do
      {:ok, piezas} ->
        IO.puts("Archivo leído correctamente. Total piezas: #{length(piezas)}")
        Enum.each(piezas, fn p ->
          IO.puts("  • #{p.codigo} - #{p.nombre}: #{p.stock} #{p.unidad} ($#{p.valor})")
        end)

        # PUNTO 1B: Contar stock bajo
        IO.puts("\n--- PUNTO 1B: Contar piezas con stock bajo (umbral: 10) ---")
        cantidad = Inventario.contar_stock_bajo(piezas, 10)
        IO.puts("✓ Piezas con stock < 10: #{cantidad}")

        # PUNTO 2: Aplicar movimientos
        IO.puts("\n--- PUNTO 2A: Aplicar movimientos al inventario ---")
        case Inventario.leer_movimientos("movimientos.csv") do
          {:ok, movimientos} ->
            IO.puts("✓ Movimientos cargados: #{length(movimientos)}")
            Enum.each(movimientos, fn m ->
              IO.puts("  • #{m.codigo} - #{m.tipo}: #{m.cantidad} (#{m.fecha})")
            end)

            piezas_actualizadas = Inventario.aplicar_movimientos(piezas, movimientos)
            IO.puts("\n✓ Stock actualizado:")
            Enum.each(piezas_actualizadas, fn p ->
              pieza_original = Enum.find(piezas, fn po -> po.codigo == p.codigo end)
              cambio = p.stock - pieza_original.stock
              simbolo = if cambio >= 0, do: "+", else: ""
              IO.puts("  • #{p.codigo}: #{pieza_original.stock} → #{p.stock} (#{simbolo}#{cambio})")
            end)

            # PUNTO 2B: Guardar inventario
            IO.puts("\n--- PUNTO 2B: Persistir inventario actualizado ---")
            case Inventario.procesar_movimientos("piezas.csv", "movimientos.csv", "inventario_actual.csv") do
              :ok ->
                IO.puts("✓ Inventario guardado en: inventario_actual.csv")
              {:error, razon} ->
                IO.puts("✗ Error al guardar: #{razon}")
            end

            # PUNTO 3: Suma de movimientos en rango
            IO.puts("\n--- PUNTO 3: Suma de movimientos en rango de fechas ---")
            total = Inventario.suma_movimientos_rango(movimientos, "2025-09-10", "2025-09-20")
            IO.puts("✓ Total unidades movidas entre 2025-09-10 y 2025-09-20: #{total}")

            # PUNTO 4: Eliminar duplicados
            IO.puts("\n--- PUNTO 4: Eliminar duplicados ---")
            piezas_con_duplicados = piezas ++ [hd(piezas), Enum.at(piezas, 1)]
            IO.puts("Lista con duplicados: #{length(piezas_con_duplicados)} piezas")
            piezas_sin_duplicados = Inventario.eliminar_duplicados(piezas_con_duplicados)
            IO.puts("✓ Lista sin duplicados: #{length(piezas_sin_duplicados)} piezas")

          {:error, razon} ->
            IO.puts("✗ Error al leer movimientos: #{razon}")
        end

      {:error, razon} ->
        IO.puts("✗ Error al leer piezas: #{razon}")
    end

    IO.puts("\n" <> String.duplicate("=", 70))
    IO.puts("FIN DE LA DEMOSTRACIÓN")
    IO.puts(String.duplicate("=", 70) <> "\n")
  end
end

Demo.ejecutar_demostracion()
