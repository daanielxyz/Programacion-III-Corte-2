defmodule Main do
  def main do

    c1 = %Cliente{nombre: "Juan", cedula: "123"}
    c2 = Cliente.crear("Ana", "456")
    c3 = Cliente.crear("Pedro", "789")

    list_clientes = [c1, c2, c3]
    Cliente.escribir_csv(list_clientes, "clientes.csv")

    list_clientes_leidos = Cliente.leer_csv("clientes.csv")
    IO.inspect(list_clientes_leidos)

    p1 = %Producto{nombre: "Arroz", precio: 2000}
    p2 = %Producto{nombre: "Frijol", precio: 4000}
    p3 = %Producto{nombre: "Papa", precio: 4500}
    p4 = Producto.crear("Lenteja", 3500)

    d1 = %Detalle{producto: p1, cantidad: 2}
    d2 = %Detalle{producto: p2, cantidad: 5}
    d3 = %Detalle{producto: p3, cantidad: 3}
    d4= Detalle.crear(p4, 2)

    list_detalles = [d1, d2, d3, d4]
    Detalle.escribir_csv(list_detalles, "detalles.csv")

    list_detalles_leidos = Detalle.leer_csv("detalles.csv")
    IO.inspect(list_detalles_leidos)

    #v1 = %Venta{cliente: c1, detalles: [d1, d2, d3]}
    v2 = Venta.crear(c2, [d1 ,d2 , d3, d4])

    Venta.calcular_total(v2)
    |> IO.inspect(label: "Total de la venta")

  end
end

Main.main()
