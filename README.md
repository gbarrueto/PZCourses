# 2024-2-grupo-71
# Enlace aplicación web
https://pzcourses.onrender.com/  
## Credenciales de admin
Para acceder a las funciones de administrador ir a:
https://pzcourses.onrender.com/administrators/sign_in

Correo: bestAdmin@pzcourses71.com
Contraseña: nomegustanloszombies

Se redirigirá a:

https://pzcourses.onrender.com/administrators/panel

# Documentación
El proyecto consta de una página web educativa diseñada en ruby, diseñada para proporcionar contenido especializado sobre el juego **Proyect Zomboid**. Su funcionamiendo general consta de la siguiente estructura:
  1. **Explorar cursos educativos**: Los cursos están diseñados para enseñar a los jugadores estrategias, mecánicas del juego y consejos prácticos para sobrevivir en el mundo de Project Zomboid.
  2. **Interactuar en tiempo real**: Con un sistema de chat integrado, los usuarios pueden comunicarse entre sí, plantear preguntas y compartir sus experiencias, fomentando el aprendizaje colaborativo.
  3. **Aprender de forma organizada**: La plataforma incluye funcionalidades para seguir el progreso en los cursos, asegurándose de que los estudiantes puedan medir su aprendizaje.
  4. **Otros elementos interactivos**: Además de los cursos y el chat, el proyecto es formado por otros elementos de la página web muy intuitivos, como un sistema de filtros al estar visualizando los cursos, botones interactivos, y demás.

## Diagrama E-R.
![Diagrama E-R](app/assets/images/Diagrama_E-R.jpg)

## Features específicas.
- **Administrator**:  
  - **Features**:
    1. Puede acceder a un panel de gestión elevado, para supervisar y administrar todos los aspectos de la plataforma, como por ejemplo, eliminar la cuenta de un usuario entre otras funcionalidades.
- **Professor**:
  - **Features**:
    1. Puede registrarse e iniciar sesión en la plataforma.
    2. Puede modificar sus datos personales una vez iniciada sesión.
    3. Puede crear y editar cursos, junto con evaluaciones, preguntas y alternativas.
    4. Puede revisar las solicitudes de estudiantes a su curso, en donde tiene la opción de rechazarlas y aceptarlas.
    5. Puede enviar anuncios a su curso para informar a todos los alumnos presentes, gatillando el envio de un correo a todos estos alumnos.
    6. Puede comunicarse con sus alumnos en un sistema de chat en tiempo real en su curso.
    7. Puede revisar la información de los cursos y los detalles de evaluaciones en su curso de forma diferente a un alumno, es decir, puede ver las alternativas correctas de las preguntas de una evaluación cuelquiera.
    8. Puede ver a todos los alumnos de su curso.
    9. Puede eliminar a alumnos de su curso.
    10. Puede subir contenido educativo a su curso.
- **Student**:
  - **Features**:
    1. Puede registrarse e iniciar sesión en la plataforma.
    2. Puede modificar sus datos personales una vez iniciada sesión.
    3. Puede solicitar la unión a cualquier curso.
    4. Puede revisar las solicitudes de unión a cursos que ha realizado y puede cancelarlas.
    5. Puede revisar el estado de sus solicitudes a cursos por correo, dependiendo de si un profesor de un curso se la rechaza o acepta.
    6. Puede comunicarse con el profesor y alumnos de un curso inscrito en un sistema de chat en tiempo real.
    7. Puede revisar la información de los cursos y los detalles de evaluaciones en los cursos que ha inscrito.
    8. Puede realizar las evaluaciones de un curso inscrito y visualizar la retroalimentación luego de terminarlo.
    9. Puede revisar el historial de evaluaciones realizadas de un curso inscrito.
    10. Puede ver el contenido educativo subido por un profesor en los cursos que está inscrito.
    11. Puede subir reseñas a un curso inscrito, es decir, puede escribir un comentario y calificarlo.
    12. Puede abandonar un curso.
    13. Puede ver todos los alumnos y profesor un curso inscrito.
- **Review**:
  - **Features**:
    1. Puede ser creada por un alumno en un curso inscrito.
    2. Puede ser vista por cualquier persona, ya sea alguien registrado o visitante.
- **Course**:
  - **Features**:
    1. Puede ser creado por un profesor.
    2. Puede ser visto por cualquier persona, ya sea alguien registrado o visitante, pero solo un profesor o alumno tiene acceso a otros datos como las evaluaciones, chat y personas del curso.
    3. Contiene evaluaciones que pueden ser realizadas por un alumno inscrito.
- **CourseStudent**:
  - **Features**: *(No contiene una funcionalidad como tal)*
- **Test**:
  - **Features**:
    1. Puede ser creado por un profesor.
    2. Puede ser visto en diferente formato por profesor y alumno, y solo un alumno inscrito al curso puede realizarlo.
- **Question**:
  - **Features**:
    1. Puede ser creada por un profesor.
    2. Puede contener un feedback dependiendo de si el profesor agrega o no, para luego ser mostrado en la retroalimentación.
- **Alternative**:
  - **Features**:
    1. Puede ser creada por un profesor.
    2. Solo una puede ser marcada como correcta en una misma pregunta.
- **TestHitorial**:
  - **Features**:
    1. Almacena la información de una evaluación realizada por un alumno, que puede ser revisada cuando un alumno finaliza una evaluación o quiere revisar su historial general.
- **Mailbox**:
  - **Features**:
    1. Almacena la información de correos enviados y recibidos, además de que es el modelo principal para que funcione este mecanismo de envio de corros.
- **Chat**:
  - **Features**:
    1. Puede ser utilizado por un profesor y alumnos de un curso para comunicarse en un curso en tiempo real.
- **Message**:
  - **Features**:
    1. Representa un mensaje que puede ser enviado por un profesor o alumno en el sistema de chat de un curso.
- **Request**:
  - **Features**:
    1. Puede ser creada por un alumno para unirse a un curso, en donde después puede ser cancelada por el mismo, rechazada o aceptada por el profesor para ingresarlo al curso.
- **Answer**:
  - **Features**:
   1. Permite a un alumno almacenar sus respuestas en una evaluación, para luego ser almacenadas.
- **Section**:
  - **Features**: *(No contiene una funcionalidad como tal, más que mostrar la sección de un curso)*

## Historias de usuario **completadas**.
1. *Yo como **alumno**, quiero comunicarme con otras personas del curso para compartir información.*
2. *Yo como **profesor**, quiero enviar anuncios al curso para informar a todos mis alumnos sobre algo.*
3. *Yo como **usuario**, quiero modificar mis datos personales para personalizar mi información y que otras personas me conozcan.*
4. *Yo como **alumno** con un curso completado, quiero escribir y subir una reseña sobre el curso para que otras personas tengan una idea de cómo es el curso.*
5. *Yo como **alumno**, quiero poder revisar una retroalimentación recibida en mis tests realizados, para saber en qué me equivoque y en que no.*
6. *Yo como **alumno**, quiero realizar una evaluación para probar mis conocimientos..*
7. *Yo como **administrador**, quiero acceder a un panel de gestión elevado, para supervisar y administrar todos los aspectos de la plataforma.*
8. *Yo como **alumno**, quiero revisar su material de estudio para obtener conocimientos en la materia.*
9. *Yo como **alumno**, quiero poder visualizar el progreso de mi curso, como los tests realizados, tests pendientes, contenidos aprendidos, y demás, para saber que tanto he avanzado en mi estudio.*
10. *Yo como **alumno**, quiero poder visualizar mis respuestas de tests anteriores realizados, para estudiar usando mis respuestas anteriores.*
11. *Yo como **profesor**, quiero crear evaluaciones para los cursos que dicto, para que los alumnos que participan de ellos puedan rendir esas evaluaciones.*
12. *Yo como **profesor**, quiero crear cursos para que estén disponibles hacia toda persona.*
13. *Yo como **visitante** o **alumno**, quiero ver un curso para saber la información de este.*
14. *Yo como **alumno**, quiero enviar una solicitud de integración a un curso para realizarlo.*
15. *Yo como **profesor** a cargo de un curso, quiero aceptar o rechazar solicitudes para permitir o negar alumnos en un curso.*
16. *Yo como **alumno** quiero poder abandonar un curso anteriormente inscrito, para no participar más en el.*
17. *Yo como **visitante**, quiero poder registrarme en el sitio para tener acceso a los cursos que se imparten.*
18. *Yo como **usuario** que no ha iniciado sesión, quiero un método para recuperar mi contraseña en caso se me haya olvidado, para volver a acceder a mi cuenta.*
19. *Yo como **usuario** sin mi sesión iniciada, quiero iniciar mi sesión para tener acceso a mis cursos.*

## "Nice to have" implementados.
### Sistema de Mailer.
Los usuarios registrados en la página web, al interactuar con las distintas vistas de la página y sus elementos, pueden notificar y ser notificados por su correo colocado en el registro, principalmente cuando se quiere ingresar a un curso como alumno y se quiere estar al tanto del estado de la solicitud enviada al profesor, así como también, ser notificados cuando el profesor envia un anuncio general al sistema de chat del curso. Cabe recalcar que este sistema Mailer es consiste tanto como para profesores y alumnos, teniendo un formato y funcionalidades totalmente diferentes.
### Sistema de filtros.
El sistema de filtros permite a los usuarios filtrar los cursos por categorías, por ejemplo, nombre del profesor, fecha del curso, y calificación promedio del curso. Esto permite una mayor comodidad para el alumno y posiblemente también para profesor a la hora de querer buscar un curso en específico o hacerse una idea de lo que se puede encontrar.