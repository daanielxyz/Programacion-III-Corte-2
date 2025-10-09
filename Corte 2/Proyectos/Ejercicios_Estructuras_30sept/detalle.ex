defmodule Detalle do
  defstruct producto: %Producto{}, cantidad: 0

  # En los argumentos vemos las dos formas de colocar los argumentos, ejemplo :producto toma el mismo nombre
  # Pero cantidad: cantidad toma un nombre diferente o el que pongamos despues de los dos puntos
  # En este caso es necesario poner el nombre de la variable despues de los dos puntos
  def calcular_subtotal(%Detalle{producto: producto, cantidad: cantidad}) do
    producto.precio * cantidad
  end

  def crear_detalle(producto, cantidad) do
    %Detalle{producto: producto, cantidad: cantidad}
  end

  def escribir_csv(list_detalle, nombre_archivo) do
    headers = "Nombre, Precio, Cantidad, Subtotal\n"

    contenido =
      Enum.map(list_detalle,
      fn %Detalle{producto: producto, cantidad: cantidad} ->
        "#{producto.nombre}, #{producto.precio}, #{cantidad}, #{calcular_subtotal(%Detalle{producto: producto, cantidad: cantidad})}\n"
      end)
      |> Enum.join()

      File.write(nombre_archivo, headers <> contenido) # Si le agregamos un append: true, no sobreescribe, así [:append]
  end

  # Funcion para leer informacion
  def leer_csv(nombre_archivo) do
    case File.read(nombre_archivo) do # Verifica si hay contenido, para manejar errores
      {:ok, contenido} -> # Correcto en caso que haya inforamción
        String.split(contenido, "\n") # Separa por saltos de línea
        |> Enum.map(fn line -> # Mandamos esa linea al map para recorrerla linea por linea
          case String.split(line, ", ") do # Separamos por comas y espacios, Ya que asi lo escribimos
            ["Nombre", "Precio", "Cantidad", "Subtotal"] -> nil # Ignoramos la primera linea
            [nombre, precio, cantidad, subtotal] -> #Verificar pattern matching
            producto = %Producto{nombre: nombre, precio: precio |> String.to_float()} #Crea el objeto
            %Detalle{producto: producto, cantidad: cantidad |> String.to_integer()} #Crea el objeto
    
              _-> nil
          end
        end)
        |> Enum.filter(& &1) # Filtra los nil

      {:error, reason} -> #Error al leer
        IO.puts("Error al leer el archivo: #{reason}")
        []
    end
  end
end
