<!-- Source: Instructivo de instalación de Porteus en GNU_Linux.pdf -->

<!-- Page 1 -->

Instructivo de instalación de
       Porteus en GNU/Linux
1. El primer paso para poder instalar ​Porteus es descargar los
   archivos necesarios para la instalación, ​Distribución PORTEUS
   para Análisis Numérico para Ingeniería y Script en BASH para
   instalación automática​, desde corrspondientes los enlaces que
   figuran en el Campus.

2. Una  vez descargados,    debemos tener los archivos
   AN_PORTEUS2.1_x86_64.iso​ y ​usb-porteus2.1-installer.sh​.

  IMPORTANTE​: Tenga en cuenta que el proceso de creación del
  USB-Live eliminará toda la información del pendrive. Si el mismo
  contiene información importante, cópiela a otro dispositivo antes
  de seguir adelante.

3. Conectar el pendrive a la PC. Debe aparecer un ícono con el
   nombre Volumen de X Gb en el explorador de archivos.

4. Ahora abra una consola de trabajo (Terminal). Esta es una
   herramienta muy potente que permite escribir y ejecutar comandos
   para manejar completamente el Sistema Operativo, desde una
   ventana en modo texto.

  La terminal puede abrirse de varias formas, por ejemplo yendo a:

     a. Barra Izquierda → Terminal

     b. Mostrar Aplicaciones → Terminal

  Otra opción es presionar en simultáneo las teclas: “Ctrl + Alt + t”

5. Ahora debemos entrar en la carpeta en la que descargamos los
   archivos con el comando “cd ruta_del_archivo”. Si los mismos no
   fueron movidos de lugar, el comando es “cd Downloads” o, en
   caso de fallar “cd Descargas”.

---

<!-- Page 2 -->

6. Una vez dentro de la carpeta donde se encuentran los archivos,
     hay que ejecutar el siguiente comando:

         a. “sudo ./usb-porteus2.1-installer.sh”

    La terminal nos pedirá ingresar la contraseña de la máquina que
    estamos usando. Si no conoce la contraseña de las máquinas de
    la sala consulte con algún ayudante de la cátedra. Al ingresar la
    contraseña, ésta no aparecerá en la pantalla; este comportamiento
    es normal.

  7. Luego, el script comenzará a ejecutarse. Irán apareciendo por
     pantalla los diferentes procesos que van ocurriendo.

  8. En un momento aparecerán una serie de opciones para elegir
     nuestro pendrive, y así instalar ​Porteus​ en él.

  9. Una vez finalizado        el   proceso,   el     pendrive   puede   ser
     desconectado.

  10.    Para finalizar la sesión escribimos “exit”

  11. Nuestro pen-drive ya está listo para correr la versión de Porteus
     de Análisis Numérico para Ingeniería.

NOTAS:

  ● En caso de que el pendrive no esté conectado, el programa
    solicitará que lo conecte.
  ● Si en un momento aparece una ventana externa, se debe ingresar
    ok y esperar, al finalizar, va a solicitar que se apriete enter para
    terminar.
  ● Si la persistencia del sistema no funciona (esto es, que al crear un
    archivo en el pendrive y volver a iniciarlo, el archivo ya no está) se
    debe a que al iniciar el mismo, no se está eligiendo la opción
    correcta, deber elegirse “save changes” o similares.
