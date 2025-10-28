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
