# language: es
# Proyecto: Roommatch - Startup Sweet House
# Curso: 1ASI0786 Ingeniería de Requisitos - NRC 6973
# Epic: EP05 - Compatibilidad y Match de Convivencia
# User Story: US09 - Algoritmo de coincidencia y apertura de chat
# Regla de cálculo: porcentaje de compatibilidad = (hábitos coincidentes / 6) x 100, redondeado al entero.
# Hábitos evaluados: horario, ruido, visitas, fiestas, mascotas y limpieza.

Característica: US09 - Algoritmo de coincidencia y apertura de chat
  Como usuario,
  quiero visualizar el porcentaje de compatibilidad de convivencia en cada anuncio y generar un match de interés mutuo,
  para habilitar el chat integrado seguro.

  Esquema del escenario: Escenario 1 - Visualización del porcentaje de compatibilidad
    Dado que el estudiante "<estudiante>" inició sesión en Roommatch
    Y el estudiante completó su perfil de convivencia con horario "<horario_e>", ruido "<ruido_e>", visitas "<visitas_e>", fiestas "<fiestas_e>", mascotas "<mascotas_e>" y limpieza "<limpieza_e>"
    Y el arrendador "<arrendador>" completó su perfil de convivencia con horario "<horario_a>", ruido "<ruido_a>", visitas "<visitas_a>", fiestas "<fiestas_a>", mascotas "<mascotas_a>" y limpieza "<limpieza_a>"
    Cuando el estudiante abre el detalle del anuncio "<anuncio>"
    Entonces la aplicación muestra el porcentaje de compatibilidad "<porcentaje>"
    Y la aplicación muestra los hábitos en común "<habitos_comunes>"
    Y la aplicación muestra las diferencias "<diferencias>"

    Ejemplos:
      | estudiante             | horario_e | ruido_e | visitas_e   | fiestas_e | mascotas_e | limpieza_e | arrendador            | horario_a | ruido_a | visitas_a     | fiestas_a | mascotas_a | limpieza_a | anuncio                       | porcentaje | habitos_comunes                                      | diferencias             |
      | ana.quispe@upc.edu.pe  | Diurno    | Bajo    | Ocasionales | No        | No         | Diaria     | jorge.salas@gmail.com | Diurno    | Bajo    | Ocasionales   | No        | No         | Diaria     | Habitación amoblada cerca UPC | 100%       | Horario, ruido, visitas, fiestas, mascotas, limpieza | Ninguna                 |
      | luis.ramos@pucp.edu.pe | Nocturno  | Bajo    | Ocasionales | No        | No         | Semanal    | marta.diaz@gmail.com  | Diurno    | Bajo    | Ocasionales   | No        | No         | Semanal    | Cuarto con baño propio        | 83%        | Ruido, visitas, fiestas, mascotas, limpieza          | Horario                 |
      | rosa.cano@unmsm.edu.pe | Nocturno  | Medio   | Frecuentes  | Sí        | Sí         | Semanal    | pedro.luna@gmail.com  | Nocturno  | Bajo    | No permitidas | No        | Sí         | Semanal    | Habitación compartida         | 50%        | Horario, mascotas, limpieza                          | Ruido, visitas, fiestas |

  Esquema del escenario: Escenario 2 - Perfil de convivencia sin completar
    Dado que el estudiante "<estudiante>" inició sesión en Roommatch
    Y el estudiante respondió <preguntas_respondidas> de 6 preguntas de su perfil de convivencia
    Cuando el estudiante abre el detalle del anuncio "<anuncio>"
    Entonces la aplicación muestra el mensaje "<mensaje>"
    Y la aplicación muestra el enlace "<enlace>"
    Y la aplicación no muestra el porcentaje de compatibilidad

    Ejemplos:
      | estudiante             | preguntas_respondidas | anuncio                       | mensaje                                         | enlace                        |
      | carla.vega@upc.edu.pe  | 0                     | Habitación amoblada cerca UPC | Completa tus hábitos para ver tu compatibilidad | Ir a mi perfil de convivencia |
      | diego.paz@ulima.edu.pe | 4                     | Cuarto con baño propio        | Completa tus hábitos para ver tu compatibilidad | Ir a mi perfil de convivencia |

  Esquema del escenario: Escenario 3 - Interés de una sola parte
    Dado que el estudiante "<estudiante>" inició sesión en Roommatch
    Y el estudiante presionó el botón "Me interesa" en el anuncio "<anuncio>"
    Y el arrendador "<arrendador>" tiene la respuesta "<respuesta_arrendador>"
    Cuando el estudiante revisa el estado de su solicitud
    Entonces la aplicación muestra el estado "<estado>"
    Y la aplicación mantiene el chat "<estado_chat>"

    Ejemplos:
      | estudiante             | anuncio                       | arrendador            | respuesta_arrendador | estado                             | estado_chat   |
      | ana.quispe@upc.edu.pe  | Habitación amoblada cerca UPC | jorge.salas@gmail.com | Sin respuesta        | Esperando respuesta del arrendador | Deshabilitado |
      | rosa.cano@unmsm.edu.pe | Habitación compartida         | pedro.luna@gmail.com  | No me interesa       | Solicitud no aceptada              | Deshabilitado |

  Esquema del escenario: Escenario 4 - Interés mutuo y generación del match
    Dado que el estudiante "<estudiante>" inició sesión en Roommatch
    Y el estudiante presionó el botón "Me interesa" en el anuncio "<anuncio>"
    Cuando el arrendador "<arrendador>" presiona el botón "Me interesa" en el perfil del estudiante
    Entonces la aplicación genera el match con el código "<codigo_match>"
    Y la aplicación muestra el mensaje "<mensaje>"
    Y la aplicación habilita el chat privado entre el estudiante y el arrendador

    Ejemplos:
      | estudiante             | anuncio                       | arrendador            | codigo_match | mensaje                                          |
      | ana.quispe@upc.edu.pe  | Habitación amoblada cerca UPC | jorge.salas@gmail.com | M-0001       | ¡Hicieron match! Ya pueden conversar por el chat |
      | luis.ramos@pucp.edu.pe | Cuarto con baño propio        | marta.diaz@gmail.com  | M-0002       | ¡Hicieron match! Ya pueden conversar por el chat |
