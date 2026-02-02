[![Review Assignment Due Date](https://classroom.github.com/assets/deadline-readme-button-22041afd0340ce965d47ae6ef1cefeee28c7c493a6346c4f15d667ab976d596c.svg)](https://classroom.github.com/a/loWnXF16)
# Web de imágenes

## Miembros del grupo L2-DFC-7

1. Mata García, Pedro
2. Molina Sanglade, Daniel Enrique
3. Rivas Muñoz, Javier
4. Alcantara Perez, Amanda Liu

## 1. Introducción al problema

A día de hoy existe un nicho de artistas y creadores de contenido que buscan labrarse una carrera en Internet, y ante la dificultad de prosperar en entornos como Twitter o Instagram, queremos crear una web dirigida a ese público, para ayudarlos con su promoción online, y que puedan conocer a más creadores similares.

Por otro lado, también busca resultar atractiva para los espectadores, que solamente buscan encontrar arte o imágenes acordes a sus gustos, con mayor facilidad que en otras redes sociales.

![image](https://github.com/user-attachments/assets/5c9ec811-1d07-49bf-87c8-75bfe39505ef)

Como es comprobable, no hay redes sociales que exploten este entorno con la misma fuerza con la que se explotan otros como la creación de video (Youtube) o la mensajería instantánea (whatsapp); por ende, puede resultar sumamente rentable el desarrollo y explotación de este mercado a través de una nueva web.

Vamos a realizar un proyecto informático, basado en una galería de imágenes, dicha galería contendrá usuarios que podrán subir, comentar, valorar, guardar, descargar o compartir las distintas imágenes, además de subir las suyas propias. Dichas imágenes serán etiquetadas por distintos géneros, y la base de datos recomendarán imágenes al usuario basadas en los géneros que más ha consumido. Para que el producto resulte rentable hemos implementado un sistema de suscripción de pago, el cual cuenta con diferentes mejoras de calidad de vida para los usuarios que lo adquieran.

## 2. Glosario de términos

-  Administrador de la web: Usuario con capacidad de alterar, eliminar y visualizar información más específica.
- Alcance: Capacidad de una cuenta de presentar sus publicaciones a más cuentas
- Cajon: Coleccion de fotos perteneciente a una cuenta
- Creador: Cualquier cuenta que publique en la plataforma
- Cuenta: Cliente que puede interactuar con las publicaciones de la plataforma.
- Espectador: Cualquier cuenta que vea publicaciones en la plataforma
- Feed: Fotos recomendadas a una cuenta en una sesión
- Free: Cuenta que no paga la suscripción premium
- Género: Clasificación dada a las imágenes por los creadores, sacadas de una lista predeterminada que puede cambiar a lo largo de la vida del software
- Impresión: Aparición de una publicación en una feed de una cuenta
- Premium: Cuenta que paga la suscripción premium
- Responsive Web Design: Diseño de la web o aplicación que se adapta al tamaño de la pantalla o ventana
- Seguidor: Cuenta que te sigue, por ende, tu contenido aparecerá en su feed
- Sesión: Intervalo de tiempo en el que una cuenta inicia sesión en la aplicación o la página web hasta que la cierra
- Usuario: Persona que utiliza la plataforma.
- Valoración: Acción que puede realizar una cuenta con una publicación o comentario, se puede valorar positiva o negativamente
- Visualizaciones: Cantidad perteneciente a una publicación que aumenta cada vez que una cuenta entra en una publicación por primera vez
- Visualizaciones repetidas: Cantidad de veces que una cuenta ha entrado a una única publicación. 


## 3. Visión general del sistema

### 3.1. Requisitos generales

#### R.G. 01. Gestión de publicaciones
- Como cliente
- quiero que las cuentas puedan gestionar la información de sus propias publicaciones y que los administradores puedan moderar el contenido de las mismas
- para que la aplicación resulte atractiva.

#### R.G. 02. Gestión de cuentas
- Como cliente
- quiero poder ver y gestionar la información de las distintas cuentas de la aplicación
- para tener control sobre ellos.

#### R.G. 03. Gestión de suscripción
- Como cliente
- quiero poder vender y administrar las suscripciones y conocer el estado de las mismas
- para rentabilizar mi inversión. 


### 3.2. Usuarios del sistema
- Espectador free (Cuenta que solo se dedica a ver y guardar imágenes. No se ha suscrito)
- Creador free (Cuenta que va a publicar contenido en la plataforma. No se ha suscrito)
- Espectador premium (Cuenta que solo se dedica a ver y guardar imágenes. Se ha suscrito)
- Creador premium (Cuenta que solo se dedica a ver y guardar imágenes. Se ha suscrito)
- Cuenta (Usuario que utilice el sistema, ya sea espectador o creador, premium o free)
- Administrador (Usuario con privilegios por encima del resto con capacidad de moderar las publicaciones y cuentas)

## 4. Catálogo de requisitos

### 4.1. Requisitos funcionales

#### R.F.1.1. Inserción de publicaciones
- Como cliente
- quiero que sea posible agregar nuevas publicaciones en la aplicación y se guarde su información
- para realizar el principal propósito de la web.

  **Prueba de aceptación**
  - No puedo crear una publicación sin al menos una imagen.
  - Si la publicación apunta a uno o más enlace(s) no válido(s), no se guarda.
  - Si la publicación no tiene imagen, no se guarda.
  - Si la publicación no tiene título, no se guarda.
  - La publicación siempre guarda la fecha y hora en la que se sube.
  - La descripción es opcional.
  - Una publicación puede estar asociada a uno, varios o ningún género.
  - Si la publicación está completa o solo le falta la descripción, se guarda.

#### R.F.1.2 Modificación de publicaciones
- Como cliente
- quiero que sea posible modificar la información de las publicaciones ya subidas
- para que sea posible para las cuentas actualizar sus publicaciones.

  **Prueba de aceptación**
  - No puedo modificar una publicación de forma que contradiga alguna de las pruebas de aceptación de inserción, en este caso los cambios no se guardan.
  - Si a la publicación se le añade un enlace inválido, no se modifica
  - Si la publicación está completa y no contradice ninguna prueba de aceptación de inserción, se modifica.

#### R.F.1.3 Eliminación de publicaciones
- Como cliente
- quiero que sea posible para las cuentas eliminar sus publicaciones
- para que les sea posible llevar un control del contenido que suben.

  **Prueba de aceptación**
  - Una cuenta puede eliminar sus propias publicaciones
  - Si se intenta eliminar una publicación se pide una confirmación
  - Si se rechaza la confirmación, la publicación no se elimina
  - Si se acepta la confirmación, la publicación se elimina

#### R.F.1.4 Listado de publicaciones
- Como administrador de la web
- quiero que sea posible poder listar todas las publicaciones y los datos relacionados a las mismas
- para facilitar la administración y gestión de las susodichas.

  **Prueba de aceptación**
  - El listado de publicaciones para el administrador debe contener las publicaciones de la página con los atributos de número de visualizaciones, número de valoraciones, género(s), creador, fecha de publicación, imagen(es), n veces compartido, n veces guardado, n comentarios, valoración media y título.
  - Si no existen publicaciones, no se muestra nada

#### R.F.1.5 Listado de publicaciones feed
- Como espectador
- quiero que sea posible listar las publicaciones de mi feed y ver algunos datos relacionados a las publicaciones (imagen, géneros, valoración…)
- para poder navegar la página y encontrar publicaciones que sean de mi interés.

  **Prueba de aceptación**
  - El listado de publicaciones para el espectador debe contener las publicaciones de la página con los atributos de creador, género(s), fecha de publicación, imagen(es), valoración media, n veces compartido, nº comentarios y título.
  - Si no existen publicaciones, no se muestra nada


#### R.F.1.6 Listado de publicaciones creador
- Como creador
- quiero que sea posible listar todas las publicaciones que tengo y todos sus datos relacionados
- para controlar el alcance y el aspecto de mis publicaciones.

  **Prueba de aceptación**
  - El listado de publicaciones para el creador debe contener las publicaciones de la página con los atributos de número de visualizaciones, número de valoraciones, género(s), creador, fecha de publicación, imagen(es), n veces compartido, n veces guardado, n comentarios, valoración media y título.(Mismos que administrador)
  - Si no existen publicaciones, no se muestra nada


#### R.F.1.7 Vista de publicacion como espectador
- Como cuenta
- quiero que sea posible ver las publicaciones de manera individual con sus datos relacionados
- para poder ver las publicaciones de la plataforma con detalle y poder interactuar con ellas.

  **Prueba de aceptación**
  - La vista de la publicación como espectador deberá mostrar la imagen en la parte de arriba de la pantalla en grande, que tendrá a la vista las valoraciones con la cantidad de las mismas, el título y la descripción, los género(s), el creador y los comentarios.


#### R.F.1.8 Vista de publicación como creador
- Como creador
- quiero que sea posible ver mis publicaciones con información específica
- para controlar el alcance y el aspecto de mis publicaciones

  **Prueba de aceptación**
  - La vista de la publicación como creador deberá mostrar la imagen en la parte de arriba de la pantalla en grande, se verán las valoraciones con la cantidad de las mismas, el título y la descripción, los género(s) y el perfil de la cuenta, el número de visualizaciones y los comentarios.

#### R.F.1.9 Moderación de publicaciones
- Como Administrador de la web
- quiero poder eliminar publicaciones que no sean adecuadas
- para mantener un ambiente cómodo en la página.

**Prueba de aceptación**
  - Un administrador puede eliminar las publicaciones de las cuentas de la página
  - Si se intenta eliminar una publicación se pide una confirmación
  - Si se rechaza la confirmación, la publicación no se elimina
  - Si se acepta la confirmación, la publicación se elimina

#### R.F.1.10 Búsqueda de publicaciones
- Como cuenta
- quiero poder buscar las publicaciones que me sean de interés
- para mejorar mi experiencia de uso en la página

**Prueba de aceptación**
  - Un usuario debe disponer de una función de búsqueda de publicaciones
  - Un usuario verá un listado de las publicaciones que contengan la o las palabras que especifique el usuario además de las etiquetas especificadas. 
  - Las publicaciones se listarán con las mismas características que la feed, los atributos de creador, género(s), fecha de publicación, imagen(es), valoración media, n veces compartido, nº comentarios y título.
  - Si no existen publicaciones con las palabras y las etiquetas provistas, no se enseña nada


#### R.F.2.1. Inserción de usuarios
- Como cliente
- quiero que sea posible registrar nuevos usuarios en la aplicación y se guarde su información
- para realizar el principal propósito de la web.

  **Prueba de aceptación**
  - Un usuario debe tener nombre, correo electrónico, contraseña, foto de perfil y fecha de nacimiento en el momento de registrarse.
  - Si un usuario no se registra y su información está completa y correcta, el usuario no se crea.
  - Si un usuario se registra y no tiene nombre, el usuario no se crea.
  - Si un usuario se registra y su correo no es único, el usuario no se crea.
  - Si un usuario se registra y su fecha de nacimiento implica que tiene menos de 13 años, no se crea.
  - Si un usuario se registra y su contraseña no es tiene 8 o más carácteres, el usuario no se crea.
  - Si un usuario se registra y su información está completa y correcta, el usuario se crea.

#### R.F.2.2 Modificación de usuarios
- Como cliente
- quiero que sea posible modificar la información de los usuarios ya creados
- para que sea posible para los usuarios actualizar sus perfiles.

  **Prueba de aceptación**
  - Un usuario debe poder modificar y actualizar su nombre, contraseña, foto de perfil.
  - Si un usuario no modifica su información, la información no se actualiza.
  - Un usuario no podrá modificar su correo electrónico.
  - Si un usuario modifica su contraseña e introduce una nueva contraseña con menos de 8 caracteres, la información no se actualiza.
  - Un usuario no podrá modificar la fecha de nacimiento.
  - Si un usuario modifica su foto de perfil e introduce una URL inválida, la información no se actualiza.
  - Si un usuario modifica su nombre o contraseña o foto de perfil correctamente, la información se actualiza.

#### R.F.2.3 Eliminación de usuarios
- Como cliente
- quiero que sea posible para los usuarios eliminar sus perfiles
- para que les sea posible eliminar su información de la página

  **Prueba de aceptación**
  - Un usuario debe poder eliminar su perfil.
  - Si un usuario no elimina su perfil, el perfil no se borra.
  - Si un usuario elimina su perfil, debe salir un mensaje de confirmación.
  - Si un usuario elimina su perfil y no acepta el mensaje de confirmación, el perfil no se borra.
  - Si un usuario elimina su perfil y acepta la confirmación, el perfil se borra.

#### R.F.2.4 Listado de cuentas
- Como administrador de la web
- quiero que sea posible poder listar todas las cuentas y sus atributos
- para facilitar la administración y gestión de los susodichas.

  **Prueba de aceptación**
  - Debe ser posible listar las cuentas y sus atributos.
  - En las columnas aparecen los distintos datos relacionados de cada cuenta (Seguidores, publicaciones, publicaciones guardadas en el cajón, nombre, correo electrónico, contraseña, si es premium, foto de perfil y fecha de nacimiento).
  - En las filas aparecen las distintas cuentas registradas.
  - Si no se pide la lista de usuarios, no se mostrará ninguna lista.
  - Si se pide el listado a la web, la misma devolverá un listado de todas las cuentas que cumplan una condición impuesta relacionada con alguno de sus datos relacionados (seguidores, número de publicaciones, etc…). 
  - Si no posee ninguna condición, se mostrarán todos en un orden por defecto. 
  - Si no existen cuentas, no se muestra ninguno

#### R.F.2.5 Moderación de usuarios
- Como Administrador de la web
- quiero poder eliminar usuarios que no se comporten de manera adecuada
- para mantener un ambiente cómodo en la página

  **Prueba de aceptación**
  - El administrador debe poder eliminar usuarios.
  - Si el administrador no elimina un usuario, ningún usuario es borrado.
  - Si un administrador elimina un perfil, debe salir un mensaje de confirmación.
  - Si un administrador elimina un perfil y no acepta el mensaje de confirmación, el perfil no se borra.
  - Si un administrador elimina un perfil y acepta la confirmación, el perfil se borra.


#### R.F.2.6 Seguimiento
- Como cuenta
- quiero poder seguir a una cuenta
- para que sus publicaciones aparezcan en mi feed.

**Prueba de aceptación**
  - Una cuenta debe poder seguir a otra cuenta.
  - Si una cuenta no sigue a otra, la cuenta no es seguida por nadie nuevo.
  - Si una cuenta sigue a una cuenta eliminada, la cuenta no sigue a nadie nuevo.
  - Si una cuenta sigue a otra, y esta otra es eliminada, la cuenta ya no lo sigue.
  - Si una cuenta sigue a otra, y esta otra es eliminada, las publicaciones de la otra ya no aparecen en el feed de la cuenta.
  - Si una cuenta intenta seguir a otra que ya sigue, la cuenta no es seguida por nadie nuevo.
  - No se puede seguir a un administrador ni un administrador podrá seguir a nadie
  - Si una cuenta sigue a otra existente y que no sigue de antes, se acepta el seguimiento y las publicaciones de la otra aparecen en el feed de la cuenta.


#### R.F.2.7 Buscador de usuarios
- Como usuario
- quiero disponer de un buscador de usuarios
- para poder encontrar a un usuario en concreto.

**Prueba de aceptación**
  - Un usuario debe disponer de un buscador de usuarios.
  - Si el usuario no busca a otro usuario, no se mostrará ningún usuario.
  - Si el usuario busca a otro usuario y escribe mal el nombre, no se mostrará ningún usuario.
  - Si el usuario busca a otro usuario escribiendo fuera del buscador, no se mostrará ningún usuario.
  - A una cuenta no le puede salir ningún administrador en los resultados
  - Si el usuario busca a otro usuario escribiendo en el buscador, se mostrará dicho usuario.


#### R.F.3.1 Inserción de cuentas suscritas
- Como administrador
- quiero que se guarde la información de las cuentas que se suscriban al servicio premium
- para tener un control de las cuentas Premium.

  **Prueba de aceptación**
  - Si una cuenta se suscribe, se guarda la fecha de inicio y la de fin de suscripción además de la cantidad pagada por la misma


#### R.F.3.2 Eliminación de cuentas suscritas
- Como administrador
- quiero que se elimine la información de las cuentas
- para tener un control de las cuentas Premium

  **Prueba de aceptación**
Si a una cuenta se le acaba el plazo de suscripción y no renueva, no se crea una nueva asociacion cuenta suscripción


#### 4.1.1. Requisitos de información
##### R.I.01. Información Publicaciones

Como administrador de la web
quiero disponer de la siguiente información de las publicaciones:
  - Título
  - Descripción, opcional
  - Fecha y hora de la publicación
para controlar la información de la página web.

Las publicaciones se relacionan con los espectadores mediante comentarios, los cuales deben tener contenido y una fecha y hora de publicación.

Las publicaciones se relacionan con los espectadores mediante valoraciones, siendo estas o bien upvote o downvote, diferenciándose entre dar upvote, dar downvote, o no dar ninguno de los dos.

Las publicaciones se relacionan con los espectadores mediante visualizaciones, las cuales registran su fecha y hora de visualización.

Las publicaciones se relacionan con los espectadores mediante publicaciones guardadas, las cuales registran la fecha y hora a la que se guardaron.

Las publicaciones se relacionan con los espectadores mediante publicaciones compartidas, las cuales registran la fecha y hora en la que se compartieron.

Las publicaciones se relacionan con los creadores mediante la creación de publicaciones.

Las publicaciones se relacionan con otras publicaciones mediante su género, diferenciando por nombre cada género.

**Prueba de aceptación**
- Toda la información requerida por el administrador debe ser visible solo para él.
- Toda la información requerida por el espectador puede ser vista nada más entrar en la publicación.
- Toda la información requerida por el creador puede ser vista por el creador desde un listado propio solo sobre sus propias publicaciones.
  
##### R.I.02. Información Usuarios

Como administrador de la web
quiero disponer de la siguiente información de los usuarios:
  - Nombre
  - Correo
  - Contraseña
  - Fecha de nacimiento
  - Foto de perfil, url de foto por defecto
para mantener un registro de los usuarios.

Un usuario no administrador se relaciona con otras cuentas mediante el seguimiento, ya que una cuenta puede seguir a otra de forma unilateral o mutua.

Una cuenta se relaciona con las suscripciones mediante la compra de la suscripción, con un precio de 3.99 por defecto y una duración determinada.

**Prueba de aceptación**
- Toda la información requerida por el administrador debe ser visible solo para él.
- Si el usuario no es administrador no podrá ver toda la información de otros usuarios.
- Toda la información requerida por el usuario puede ser vista sólo sobre sí mismo y en un listado al margen.


#### 4.1.2. Reglas de negocio

##### R.N.01. Suscripción premium

Depende del tipo de suscripción los siguientes factores pueden variar:
  - 1. Cajon: pasa de un límite de 100 publicaciones a no tener límite.
  - 2. Publicaciones diarias: pasa de tener un límite de 2 publicaciones diarias a no tener límite.

##### R.N.02. Contraseña

La contraseña de la cuenta del usuario deberá tener mínimo 8 caracteres.

##### R.N.03. Edad mínima

La edad mínima de registro para los usuarios es de 13 años.

##### R.N.04. Precio suscripción

El precio de la suscripción es de 3.99 euros mensuales.


### 4.2. Mapa de historias de usuario (opcional)

### 4.3. Requisitos no funcionales (opcional)

**R.N.F. 01. Escalabilidad**
- Como cliente
- quiero que la aplicación sea escalable
- para que no presente problemas.

**Prueba de aceptación**
  El sistema debe asegurarse de que la aplicación pueda manejar un aumento en el número de usuarios y transacciones sin degradar su rendimiento. La aplicación debe poder soportar hasta 10 veces el tráfico esperado sin fallos. 

**R.N.F. 02. Rendimiento**
- Como cliente
- quiero que la aplicación sea rápida a la hora de cargar
- para que la app esté mejor posicionada en las tiendas de aplicaciones.

**Prueba de aceptación**
El sistema debe asegurar que la aplicación cargue en menos de 2 segundos en el 95% de las pruebas en diversos dispositivos y conexiones. Las interacciones posteriores deben ser menores a 1 segundo.

**R.N.F. 03. Seguridad**
- Como cliente
- quiero que la página sea segura
- para evitar futuros problemas legales.

  **Prueba de aceptación**
  Bajo un ataque cibernético, la aplicación protege los datos de los usuarios y sus publicaciones.
  Ningún usuario tiene acceso a los datos privados de otros usuarios. El sistema debe implementar medidas de seguridad siguiendo la norma ISO/IEC 27001.

**R.N.F. 04. Disponibilidad**
- Como cliente
- quiero minimizar los errores del servidor y el tiempo de inactividad
- para mantener la página funcional y disponible para los usuarios el mayor tiempo posible. 

  **Prueba de aceptación**
  La página debe estar disponible en todos los accesos de un usuario, respondiendo con éxito en menos de 500ms. Debe manejar 1000 solicitudes automáticas por hora, manteniendo el tiempo de respuesta por debajo de 500 ms en al menos el 95% de las solicitudes, y sin generar errores del servidor.

-- fin entregable 1 --

## 5. Modelo conceptual

### 5.1. Diagramas de clases UML

- con restricciones.

 ![Diagrama clases](https://github.com/user-attachments/assets/51fe141c-dd41-4271-8468-b8fbe33d1814)



### 5.2. Escenarios de prueba

- con descripción textual y diagrama de objetos UML.


-Escenario 1:

En este escenario, existen 3 usuarios de los cuales el primero [U1] no solo esta suscrito si no que hay subido tres publicaciones [P1,P2,P3] con sus respectivos atributos y fotografías asociadas (solo una por publicación).

El segundo usuario [U2] visualiza una de las publicaciones (respetando que sea después de la publicación) y comenta en la misma, para proseguir a seguir al U1.

Por último, el tercer usuario [U3] visualiza una publicación distinta de [U1] y le da un upvote.

![Diagrama objetos 1](https://github.com/user-attachments/assets/9d64b6f5-22e9-4597-bb59-4c6f55399dfd)



-Escenario 2:

En el diagrama de objetos tenemos tres usuarios (U1, U2, U3), cada uno con sus atributos y asociado a una Imagen (I1, I2, I5); dos publicaciones (P1, P2), cada una con sus atributos y asociada a una Imagen (I3, I4) y a un Género (G1, G2).

El primer usuario (U1) es un espectador (e1) que visualiza una publicación (P1) a una fecha y hora (A5) y la valora (A6); comenta otra publicación (P2) con un contenido a otra fecha y hora (A1); y sigue a otro usuario (U2).

El segundo usuario (U2) es un creador (c1) que crea una publicación (P1) con sus atributos y asociada a una Imagen (I3) y un género (G1).

El tercer usuario (U3) es un espectador (e2) y un creador (c2). Crea una publicación (P2) con sus atributos y asociada a una Imagen (I4) y un género (G2); y comparte y guarda otra publicación (P1) a una fecha y hora (A2, A3). Este usuario compra la suscripción Premium (S1), que tiene un precio y una duración que empieza desde una fecha y acaba en otra (A4).

![Diagrama objetos 2](https://github.com/user-attachments/assets/f1c72345-d422-4176-ac9d-95718be51945)




## 6. Matrices de trazabilidad

- Matriz de trazabilidad entre los elementos del modelo conceptual y los requisitos.

|         | Cuenta | Suscripción | As. Cue/Susc | Usuario | Administrador | Valoración | Comentario | Publicación | Imagen | Guardado | Compartido | Visualización | Genero  | As. Generopubli | Seguimiento |
| ------- | ------ | ----------- | ------------ | ------- | ------------- | ---------- | ---------- | ----------- | ------ | -------- | ---------- | ------------- | ------- | --------------- | ----------- |
| RI-1    | x      |             |              |         | x             | x          | x          | x           | x      | x        | x          | x             | x       | x               |             |
| RI-2    | x      | x           | x            | x       | x             |            |            |             |        |          |            |               |         |                 | x           |
| RF-1.1  | x      |             | x            |         |               |            |            | x           | x      |          |            |               | x       | x               |             |
| RF-1.2  | x      |             | x            |         |               |            |            | x           | x      |          |            |               | x       | x               |             |
| RF-1.3  | x      |             |              |         |               | x          | x          | x           | x      | x        | x          | x             | x       | x               |             |
| RF-1.4  | x      |             |              |         | x             | x          | x          | x           | x      | x        | x          | x             | x       | x               |             |
| RF-1.5  | x      |             |              |         |               | x          | x          | x           | x      | x        | x          | x             | x       | x               |             |
| RF-1.6  | x      |             |              |         |               | x          | x          | x           | x      | x        | x          | x             | x       | x               |             |
| RF-1.7  | x      |             |              |         |               | x          | x          | x           | x      | x        | x          | x             | x       | x               |             |
| RF-1.8  | x      |             |              |         |               | x          | x          | x           | x      | x        | x          | x             | x       | x               |             |
| RF-1.9  | x      |             |              |         | x             | x          | x          | x           | x      | x        | x          | x             | x       | x               |             |
| RF-1.10 | x      |             |              |         | x             | x          | x          | x           | x      | x        | x          | x             | x       | x               |             |
| RF-2.1  | x      |             |              | x       | x             |            |            |             |        |          |            |               |         |                 |             |
| RF-2.2  | x      |             |              | x       | x             |            |            |             |        |          |            |               |         |                 |             |
| RF-2.3  | x      |             | x            | x       | x             | x          | x          | x           | x      | x        | x          | x             |         |                 | x           |
| RF-2.4  | x      |             |              |         | x             |            |            |             |        |          |            |               |         |                 |             |
| RF-2.5  | x      |             | x            | x       | x             | x          | x          | x           | x      | x        | x          | x             |         |                 | x           |
| RF-2.6  | x      |             |              |         |               |            |            | x           |        |          |            |               |         |                 | x           |
| RF-2.7  | x      |             |              | x       | x             |            |            |             |        |          |            |               |         |                 |             |
| RF-3.1  | x      | x           | x            |         |               |            |            |             |        |          |            |               |         |                 |             |
| RF-3.2  | x      |             |              | x       | x             | x          | x          | x           | x      | x        | x          | x             |         |                 | x           |
| RN-1.1  | x      | x           | x            |         |               |            |            | x           |        | x        |            |               |         |                 |             |
| RN-1.2  | x      | x           | x            |         |               |            |            | x           |        |          |            |               |         |                 |             |
| RN-2    | x      |             |              | x       | x             |            |            |             |        |          |            |               |         |                 |             |
| RN-3    | x      |             |              | x       | x             |            |            |             |        |          |            |               |         |                 |             |
| RN-4    |        | x           | x            |         |               |            |            |             |        |          |            |               |         |                 |             |
|         | Cuenta | Suscripción | As. Cue/Susc | Usuario | Administrador | Valoración | Comentario | Publicación | Imagen | Guardado | Compartido | Visualización | Generos | As. Generopubli | Seguimiento |

- Incluir Reglas de negocio — Constraints/Triggers en las matrices de trazabilidad para el entregable 3

|        | RN-1   | RN-2   | RN-3   | RN-4   |
|:-------|:-------|:-------|:-------|:-------|
| TRIG-1 | X      |        |        |        |
| TRIG-2 | X      |        |        |        |
| TRIG-3 |        |        | X      |        |

|        | RN-1   | RN-2   | RN-3   | RN-4   |
|:-------|:-------|:-------|:-------|:-------|
| CONST-1 |        | X      |        |        |
| CONST-2 |        |        |        | X      |


-- fin entregable 2 --


## 7. Modelo relacional en 3FN

- Relaciones obtenidas al aplicar la transformación del modelo conceptual.


Publicación(!id, @UsuarioId, titulo, descripcion, fechaHora)

publicacion-genero(!id, @publicacionId, @generoId)

Género(!id, #nombre)

Imagen(!id,@PublicacionId, direccion)

usuario(!id, nombre, #mail, contraseña, fechaNac, fotoPerfil)

Suscripción(!id, precio, duracion)

cuenta-suscripcion(!id, fechaInicio, fechaFin, precio, @cuentaId, @suscripcionId)

Cuenta(!id, @usuarioId)

Administrador(!id, @usuarioId)

Comentario(!id, @cuentaId, @PublicacionId, FechaHora, contenido)

Guardado(!id, #(@cuentaId, @PublicacionId), FechaHora)

Visualización(!id, @cuentaId, @PublicacionId, FechaHora)

Valoración(!id, #(@cuentaId, @PublicacionId), Upvote, Downvote)

Compartido(!id, @cuentaId, @PublicacionId, FechaHora)

Seguimiento(!id, #(@cuentaId, @cuentaId))


### 7.1.  Justificación de la estrategia de transformación de jerarquías

En nuestro modelado relacional hemos decidido representar la jerarquía de forma que las superclase (usuario) y las subclases (cuenta y administrador) sean relaciones distintas dentro del modelo. Hemos decidido llevarlo a cabo de esta forma para separar de forma coherente y visible las relaciones entre ambos tipos de usuario y distintas relaciones como Publicación o Suscripción, de forma que resulte evidente.

-- fin entregable 3 --

## Referencias
