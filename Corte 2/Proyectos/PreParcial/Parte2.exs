"""
SOLO STRUCT
"""

"S1. Catálogo de cursos.
    Se requiere un struct para representar un curso con campos: codigo, nombre, creditos, docente. Adicionalmente,
    se solicita una función que valide si un curso es de alta carga (≥ 4 créditos) y otra que cambie el docente asignado retornando una nueva instancia.
"

    defmodule Curso do
        defstruct codigo: "", nombre: "", creditos: 0, docente: ""

        def crear(codigo, nombre, creditos, docente) do
            %Curso{codigo: codigo, nombre: nombre, creditos: creditos, docente: docente}
        end

        def altacarga?(%Curso{creditos: creditos}) do
            creditos >= 4
        end

        def cambiardocente(%Curso{} = curso, nuevodocente) do
            %Curso{curso | docente: nuevodocente}
        end
    end

"S2. Biblioteca universitaria.
    Se pide un struct Libro con isbn, titulo, autor, anio, prestado (booleano).
    Debe existir una función que retorne un nuevo Libro marcado como prestado y otra que lo marque como devuelto
    (sin mutación in-place)."

defmodule Biblioteca do
    defstruct isbn: "", titulo: "", autor: "", año: "", prestado: false

    def crear(isbn, titulo, autor, año, prestado) do
            %Libro{isbn: isbn, titulo: titulo, autor: autor, año: año, prestado: prestado}
    end

    def prestar(%Libro {} = libro) do
            %Libro{libro | prestado: true}
    end

    def devolver(%Libro{} = libro) do
            %Libro{libro | prestado: false}
    end
end

"S3. Inventario de dispositivos.
    Se define un struct Dispositivo con id, tipo (ej. laptop, tablet), marca,
    estado (ej. NUEVO, USADO, DAÑADO). Se requiere una función que indique si es apto para
    préstamo (estado ∈ {NUEVO, USADO}) y otra que actualice el estado.
"
defmodule Dispositivo do
    defstruct id: "", tipo: "", marca: "", estado: ""
end
