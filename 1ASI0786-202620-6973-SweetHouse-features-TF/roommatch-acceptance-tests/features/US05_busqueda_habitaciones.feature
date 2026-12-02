# language: es
# Proyecto: Roommatch - Startup Sweet House
# Curso: 1ASI0786 Ingeniería de Requisitos - NRC 6973
# Epic: EP03 - Búsqueda de las habitaciones
# User Story: US05 - Búsqueda de habitaciones con filtros avanzados

Característica: US05 - Búsqueda de habitaciones con filtros avanzados
  Como estudiante universitario,
  quiero filtrar las habitaciones disponibles por cercanía a mi universidad, rango de precio, servicios incluidos y reglas,
  para encontrar rápidamente opciones compatibles con mi presupuesto y estilo de vida.

  Esquema del escenario: Escenario 1 - Filtrado exitoso por precio y servicios
    Dado que el estudiante "<usuario>" inició sesión en Roommatch
    Y el estudiante se encuentra en la pantalla de búsqueda de habitaciones
    Cuando el estudiante ingresa el precio mínimo <precio_minimo>
    Y el estudiante ingresa el precio máximo <precio_maximo>
    Y el estudiante marca el servicio "<servicio>"
    Y el estudiante presiona el botón "Aplicar filtros"
    Entonces la aplicación muestra <cantidad_resultados> habitaciones
    Y la aplicación muestra la habitación "<titulo_habitacion>" con la foto principal "<foto_principal>"
    Y la aplicación muestra el precio mensual <precio_mensual> y el distrito "<distrito>"
    Y la aplicación muestra los servicios incluidos "<servicios_incluidos>"

    Ejemplos:
      | usuario                | precio_minimo | precio_maximo | servicio | cantidad_resultados | titulo_habitacion             | foto_principal | precio_mensual | distrito          | servicios_incluidos |
      | ana.quispe@upc.edu.pe  | 400           | 800           | Internet | 3                   | Habitación amoblada cerca UPC | hab_101_01.jpg | 650            | Santiago de Surco | Internet, agua, luz |
      | luis.ramos@pucp.edu.pe | 500           | 900           | Agua     | 2                   | Cuarto con baño propio        | hab_205_01.jpg | 780            | San Miguel        | Agua, luz           |
      | rosa.cano@unmsm.edu.pe | 300           | 600           | Luz      | 4                   | Habitación compartida         | hab_310_01.jpg | 450            | Cercado de Lima   | Luz, agua, internet |

  Esquema del escenario: Escenario 2 - Filtrado sin resultados
    Dado que el estudiante "<usuario>" inició sesión en Roommatch
    Y el estudiante se encuentra en la pantalla de búsqueda de habitaciones
    Cuando el estudiante ingresa el precio mínimo <precio_minimo>
    Y el estudiante ingresa el precio máximo <precio_maximo>
    Y el estudiante marca el servicio "<servicio>"
    Y el estudiante presiona el botón "Aplicar filtros"
    Entonces la aplicación muestra el mensaje "<mensaje>"
    Y la aplicación sugiere ampliar el rango de precio hasta <precio_sugerido>

    Ejemplos:
      | usuario                | precio_minimo | precio_maximo | servicio | mensaje                                                   | precio_sugerido |
      | ana.quispe@upc.edu.pe  | 100           | 150           | Internet | No encontramos habitaciones con los filtros seleccionados | 400             |
      | luis.ramos@pucp.edu.pe | 150           | 200           | Cochera  | No encontramos habitaciones con los filtros seleccionados | 450             |

  Esquema del escenario: Escenario 3 - Filtrado con rango de precio inválido
    Dado que el estudiante "<usuario>" inició sesión en Roommatch
    Y el estudiante se encuentra en la pantalla de búsqueda de habitaciones
    Cuando el estudiante ingresa el precio mínimo <precio_minimo>
    Y el estudiante ingresa el precio máximo <precio_maximo>
    Y el estudiante presiona el botón "Aplicar filtros"
    Entonces la aplicación muestra el mensaje "<mensaje>"
    Y la aplicación mantiene la lista de <cantidad_anterior> habitaciones sin cambios

    Ejemplos:
      | usuario                | precio_minimo | precio_maximo | mensaje                                              | cantidad_anterior |
      | ana.quispe@upc.edu.pe  | 900           | 500           | El precio mínimo no puede ser mayor al precio máximo | 12                |
      | rosa.cano@unmsm.edu.pe | 700           | 300           | El precio mínimo no puede ser mayor al precio máximo | 12                |
      | luis.ramos@pucp.edu.pe | -50           | 600           | Ingresa un precio válido mayor a 0                   | 12                |
