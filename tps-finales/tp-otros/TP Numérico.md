<!-- Source: TP Numérico.pdf -->

<!-- Page 1 -->

Análisis Numérico
       para Ingeniería
                            Trabajo Final
                                    2019




   Integrantes
● Belcic, Martin (Ingeniería en Informática)

● Mateos, Wenceslao (Ingeniería en Informática)

● Vilchez, Sol (Ingeniería en Informática)

---

<!-- Page 2 -->

Análisis Numérico 2019 - 1° Cuatrimestre




       Propuesta
       Agregar robustez al script de instalación de Porteus para la materia de
Análisis Numérico


       Descripción
       Para la realización del trabajo, fuimos informados y detectamos los siguientes
errores y mejoras:

   1. Si al momento de su ejecución, el usuario no está en /home/user, elimina el
      sistema de booteo actual.

   2. Si al momento de su ejecución, el usuario no está en /home/user, el script
      termina sin fallar, pero sin cumplir su cometido.

   3. Al utilizarlo en una PC con una configuración de más de un HDD, el mismo
      tiende a fallar.

   4. Si el usuario al ejecutar el instalador por algún motivo interrumpe el
      programa, el mismo al volver a ser ejecutado no funciona.

   5. Eliminación de la herramienta dialog.

   6. Demás errores que comenten en el campus virtual.


       Introducción
       Inicialmente, con el objetivo de identificar errores realizamos distintas
consultas a la cátedra. En primer lugar, hablamos con Francisco Lizarralde el cual
nos comunicó de la necesidad de robustez del programa y del error 3 y la mejora 5.
Después de una consulta con el JTP, se descubrió el error 1. Finalmente, nosotros
realizando pruebas encontramos los errores 2 y 4.




       1/12

---

<!-- Page 3 -->

Análisis Numérico 2019 - 1° Cuatrimestre


       La resolución del mismo se encuentra en:

       https://github.com/WenceslaoMateos/BashPorteus/

       Bajo licencia GPL V2.0 que permite:

           ●   Uso Comercial
           ●   Modificación
           ●   Distribución
           ●   Uso privado

       Pero no garantiza:

           ● Responsabilidad
           ● Garantía.


       Desarrollo
       En este apartado, expondremos en detalle cómo se llegó a resolver los
errores y mejoras planteadas anteriormente.

      Para el caso del error 1: ​Si al momento de su ejecución, el usuario no está en
/home/user, elimina el sistema de booteo actual.

      Intentamos reproducir el error reiteradas veces y en distintos equipos sin
obtener éxito. Realizando un análisis del código tampoco se logró identificar
sentencias que pudiesen llevar a eso. De todos modos, haber realizado estas
pruebas nos permitió identificar el error que analizaremos a continuación.



      Para el caso del error 2: ​Si al momento de su ejecución, el usuario no está en
/home/user, el script termina sin fallar, pero sin cumplir su cometido.

        Realizamos la ejecución del script desde un directorio distinto a /home/user
(ej: .\Facultad\Analisis Numerico) y encontramos que si bien la instalación del
Porteus en el dispositivo USB “finalizaba con éxito” no se realizaba realmente la
instalación y al momento de bootear el pendrive se mostraba un mensaje de que no
se encontraba el SO.




       2/12

---

<!-- Page 4 -->

Análisis Numérico 2019 - 1° Cuatrimestre


                      Imagen resultado de la consola al ejecutar el script:




                     Imagen del USB luego de correr el script. Partición 2




       3/12

---

<!-- Page 5 -->

Análisis Numérico 2019 - 1° Cuatrimestre


                     Imagen del USB luego de correr el script. Partición 1




        Analizando el código se identificó que el problema se daba en la línea 170 del
script original ya que en primera instancia copiaba las carpetas en las particiones del
USB y ejecutaba el instalador, mas luego cuando debía ubicarse en el directorio
anterior para realizar el desmonte y borrado de las particiones no estaba haciéndolo
correctamente. Por lo que el desmonte no se realizaba y el borrado de las carpetas
que debían estar vacías, eliminaban el contenido de todo lo que estuviese dentro del
USB.

      Por esta razón, en el código se realizó el siguiente cambio, forzando la
reubicación al home:

                                            Antes:
                                       169 cd​ ​$OLDPWD

                                              Después
                                           169 cd​ ​$HOME




       4/12

---

<!-- Page 6 -->

Análisis Numérico 2019 - 1° Cuatrimestre


                 Los resultados de correr el script con la corrección anterior:




                                           Partición 2




       5/12

---

<!-- Page 7 -->

Análisis Numérico 2019 - 1° Cuatrimestre


                                           Partición 1




       Continuemos con el siguiente error.

      Para el caso del error 3: ​Al utilizarlo en una PC con una configuración de más
de un HDD, el mismo tiende a fallar.

       De igual manera que como fue expresado para el error 1, se realizaron
reiteradas pruebas en dos equipos que contienen dos discos rígidos distintos y no
se encontró ninguna anomalía al ejecutar el script. Al no poder reproducirlo no
pudimos avanzar con este error.



      Para el caso del error 4: ​Si el usuario al ejecutar el instalador por algún
motivo interrumpe el programa, el mismo al volver a ser ejecutado no funciona.

       Este error pudo ser identificado por nosotros mientras realizabamos distintas
pruebas corriendo el script. Lo que sucedía era que si en el medio del proceso se
abortaba la instalación, sea adrede o no, no se hacía un rollback de los cambios
realizados sobre el dispositivo USB dejándolo en un estado inconsistente. Por lo
cual una nueva ejecución del programa traía aparejado una serie de errores
“incorregibles” para el usuario normal.

      Para solucionar esto se agregó el desmontado y borrado de las particiones
residuo que habían quedado de la ejecución fallida anterior, luego de formatear el
USB y antes de crear los nuevos directorios.




       6/12

---

<!-- Page 8 -->

Análisis Numérico 2019 - 1° Cuatrimestre


echo​ -e ​"​\\​033[1;33mDesmontando particiones...​\\​033[0m"
umount /mnt/usbExt
umount /mnt/iso
umount /mnt/usbFat
echo​ -e ​"​\\​033[1;33mBorrando carpetas viejas...​\\​033[0m"
rm -rf /mnt/usbExt
rm -rf /mnt/iso
rm -rf /mnt/usbFat

        Como parte de las acciones de mejora realizadas se encuentra lo expuesto
en el ítem 5: ​Eliminación de la herramienta dialog.​

       Para poder correr el script de instalación de Porteus, inicialmente, se
realizaba la descarga e instalación de Dialog con el objetivo de luego exponer
mediante un diálogo modal los dispositivos conectados a través de USB y poder
seleccionar aquel sobre el cual quiere realizarse la instalación de Porteus.

       Ahora, se suprimió el uso de esta herramienta y pasó a realizarse la
interacción con el usuario directamente a través de la terminal. Una vez que los
dispositivos USB conectados son identificados, se listan en orden numérico en la
terminal y se espera que el usuario realice alguna acción de selección.

       Código anterior con Dialog
apt-get install dialog -y
if​ [ ​"$(id -u)"​ -ne 0 ]; ​then
      ​echo​ -e ​"​\\​033[0;31mERROR: Se debe ejecutar como ROOT​\\​033[0m"
       ​exit​ 1
fi
echo​ ​"Adquiriendo dispositivos..."
devs=​"$(find /dev/disk/by-path ​| grep -- '-usb-' ​| grep -v --
'-part[0-9]*$' ​||​ true)"
if​ [ -z ​"​$devs​"​ ]; ​then
        ​echo​ -e ​"​\\​033[0;31mERROR: no se encontro ningun USB​\\​033[0m"
         ​exit​ 2
fi
devs=​"$(readlink -f ​$devs​)"
dialogdevs=​""
dialogmodel=​""
for​ ​dialogdev​ ​in​ ​$devs​; ​do
     dialogmodel=​"$(lsblk -ndo model "​$dialogdev​")"
     dialogdevs=​"​$dialogdevs​ ​$dialogdev​ '​$dialogmodel​' off"
done
unset​ dialogdev
unset​ dialogmodel
while​ [ -z ​"​$device​"​ ]; ​do
            device=​"$(eval "dialog --stdout --radiolist 'Seleccionar usb' 12 40
5 ​$dialogdevs​")"
          ​if​ [ ​"​$?​"​ -ne ​"0"​ ]; ​then
                ​exit
           ​fi
done

       7/12

---

<!-- Page 9 -->

Análisis Numérico 2019 - 1° Cuatrimestre


unset​ dialogdevs
unset​ devs

       Código nuevo sin Dialog
if​ [ ​"$(id -u)"​ -ne 0 ]; ​then
      ​echo​ -e ​"​\\​033[0;31mERROR: Se debe ejecutar como ROOT​\\​033[0m"
       ​exit​ 1
fi
echo​ ​"Adquiriendo dispositivos..."
devs=​$(find /dev/disk/by-path ​| grep -- '-usb-' ​| grep -v --
'-part[0-9]*$' ​||​ true)
opcion=​"1"
while​ [ -z ​"​$devs​"​ ] && [ ​$opcion​ -ne ​"0"​ ]; ​do
        ​echo​ -e ​"​\\​033[0;31mERROR: no se encontro ningun USB​\\​033[0m"
         ​echo​ -e ​"Inserte dispositivo USB."
          ​echo​ -e ​"0 - Cancelar"
           ​echo​ -e ​"Cualquier tecla para volver a comprobar"
            ​read​ opcion
                       devs=​$(find /dev/disk/by-path ​| grep -- '-usb-' ​| grep -v --
'-part[0-9]*$' ​||​ true)
done
if​ [ ​$opcion​ -eq ​"0"​ ]; ​then
             ​exit​ 2
fi
devs=​"$(readlink -f ​$devs​)"
echo​ ​"Seleccione un dispositivo."
count=-1
for​ ​x​ ​in​ ​$devs​; ​do
     count=​$((​$count​+​1​))
     model=​"$(lsblk -ndo model "​$x​")"
              ​echo​ ​"​$count​ - ​$x​ ​$model​"
     vec[​$count​]=​"​$x​"
done
read​ opcion2
band=​"1"
if​ ! [[ ​$opcion2​ =~ ​'[^0-9]+'​ ]]; ​then
     band=​"0"
fi
while [ ​$band -ne ​"1" ] || [ ​$opcion2 -gt ​$count ] || [ ​$opcion2 -lt
"0"​ ]; ​do
               ​echo​ ​"Seleccione un numero de dispositivo valido"
                ​read​ opcion2
                 ​if​ ! [[ ​$opcion2​ =~ ​'[^0-9]+'​ ]]; ​then
                         band=​"0"
                  ​else
                         band=​"1"
                   ​fi
done
device=​${vec["$(($opcion2))"]}
unset​ devs




       8/12

---

<!-- Page 10 -->

Análisis Numérico 2019 - 1° Cuatrimestre


Otro de las mejoras realizadas es que anteriormente si no se encontraba ningún
dispositivo USB cargado el script se cerraba. Ahora, en caso de no encontrar algún
dispositivo USB espera a que el usuario ingrese alguno o explícitamente seleccione
la opción de Cancelar (ejecucion) .



     Por último, respecto a lo planteado como punto 6: ​Demás errores que
comenten en el campus virtual.

      Solo podemos decir que a través del campus no hemos podido recabar
información acerca de errores que se hayan presentado debido a la ausencia de
comentarios o feedback de los alumnos.


Conclusión
       Como conclusión o cierre de trabajo podemos decir que aún queda
funcionalidad para mejorar. Como por ejemplo, mejorar la interfaz, depurar las
salidas por consola, crear una contraparte en PowerShell para la ejecución del script
de instalación sobre un entorno de Windows y correcciones de futuros errores
reportados por alumnos


Código
#!/bin/bash
if​ ​[​ ​"$(​id -u​)"​ ​-ne​ 0 ​];​ ​then
       ​echo​ -e ​"\\​033[0;31mERROR: Se debe ejecutar como ROOT​\\​033[0m​"
        ​exit​ 1
fi
echo​ ​"​Adquiriendo dispositivos...​"
devs=​$(​find /dev/disk/by-path ​| grep -- ​'​-usb-​' ​| grep -v --
'​-part[0-9]*$​'​ ​||​ true​)
opcion=​"​1​"
while​ ​[​ ​-z​ ​"$​devs​"​ ​]​ ​&&​ ​[​ ​$​opcion​ ​-ne​ ​"​0​"​ ​];​ ​do
         ​echo​ -e ​"\\​033[0;31mERROR: no se encontro ningun USB​\\​033[0m​"
          ​echo​ -e ​"​Inserte dispositivo USB.​"
           ​echo​ -e ​"​0 - Cancelar​"
            ​echo​ -e ​"​Cualquier tecla para volver a comprobar​"
             ​read​ opcion
                 devs=​$(​find /dev/disk/by-path ​| grep -- ​'​-usb-​' ​| grep -v --
'​-part[0-9]*$​'​ ​||​ true​)
done
if​ ​[​ ​$​opcion​ ​-eq​ ​"​0​"​ ​];​ ​then
              ​exit​ 2
fi
devs=​"$(​readlink -f ​$​devs​)"
echo​ ​"​Seleccione un dispositivo.​"
count=-1


       9/12

---

<!-- Page 11 -->

Análisis Numérico 2019 - 1° Cuatrimestre


for​ ​x​ ​in​ ​$​devs​;​ ​do
       count=​$(($​count​+​1​))
       model=​"$(​lsblk -ndo model ​"$​x​")"
        ​echo​ ​"$​count​ - ​$​x​ ​$​model​"
       vec​[$​count​]​=​"$​x​"
done
read​ opcion2
band=​"​1​"
if​ ​!​ ​[[​ ​$​opcion2​ ​=~​ ​'​[^0-9]+​'​ ​]];​ ​then
       band=​"​0​"
fi
while ​[ ​$​band ​-ne ​"​1​" ​] ​|| ​[ ​$​opcion2 ​-gt ​$​count ​] ​|| ​[ ​$​opcion2 ​-lt
"​0​"​ ​];​ ​do
         ​echo​ ​"​Seleccione un numero de dispositivo valido​"
          ​read​ opcion2
           ​if​ ​!​ ​[[​ ​$​opcion2​ ​=~​ ​'​[^0-9]+​'​ ​]];​ ​then
                      band=​"​0​"
            ​else
                      band=​"​1​"
             ​fi
done
device=​${​vec​[​"$(($opcion2))"​]}
unset​ devs
mapfile                     -t     devicePartitions       ​<    ​<(​grep -oP     ​"​^​\\​K​$​device​\\​S*​"
/proc/mounts​)
echo​ -e ​"\\​033[1;33mParticiones a desmontar:​\\​033[0m​"
for​ ​partition​ ​in​ ​"${​devicePartitions​[​@​]}";​ ​do
              ​echo​ ​$​partition
               ​if​ ​!​ umount ​"$​partition​"​ ​>​/dev/null​;​ ​then
                         ​echo -e ​"\\​033[0;31mError al desmontar ​$​partition​. La particion
esta en uso.​\\​033[0m​"
                       ​exit
                ​fi
                               ​echo   -e   ​"\\​033[0;32mParticion      ​$​partition         desmontada
correctamente​\\​033[0m​"
done
echo​ -e ​"\\​033[1;33mCreando Particiones...​\\​033[0m​"
cat ​<<​ ​EOF2​ | fdisk $device
o
n
p
1

+120M
n
p
2


w
EOF2
partprobe
par1=​"$​device​"​1
par2=​"$​device​"​2


        10/12

---

<!-- Page 12 -->

Análisis Numérico 2019 - 1° Cuatrimestre


echo​ -e ​"\\​033[1;33mFormateando particiones...​\\​033[0m​"
cat ​<<​ ​EOF​ | mkfs.ext4 $par2
s
EOF
mkfs.vfat -F 32 ​$​par1
echo​ -e ​"\\​033[1;33mDesmontando particiones...​\\​033[0m​"
umount /mnt/usbExt
umount /mnt/iso
umount /mnt/usbFat
echo​ -e ​"\\​033[1;33mBorrando carpetas viejas...​\\​033[0m​"
rm -rf /mnt/usbExt
rm -rf /mnt/iso
rm -rf /mnt/usbFat
echo​ -e ​"\\​033[1;33mCreando directorios...​\\​033[0m​"
mkdir /mnt/usbFat
mkdir /mnt/usbExt
mkdir /mnt/iso
echo​ -e ​"\\​033[1;33mMontando archivos y particiones...​\\​033[0m​"
mount -o loop ./AN_PORTEUS2.1_x86_64.iso /mnt/iso
mount ​$​par1​ /mnt/usbFat
mount ​$​par2​ /mnt/usbExt
echo​ -e ​"\\​033[1;33mCopiando carpetas a particiones...​\\​033[0m​"
cp -a /mnt/iso/boot /mnt/usbFat
cp -a /mnt/iso/EFI /mnt/usbFat
cp -a /mnt/iso/porteus /mnt/usbExt
echo​ -e ​"\\​033[1;33mEjecutando script Porteus-Installer...​\\​033[0m​"
cd​ /mnt/usbFat/boot
cat ​<<​ ​EOF2​ | bash Porteus-installer-for-Linux.com
ok
EOF2
echo​ -e ​"\\​033[1;33mDesmontando particiones...​\\​033[0m​"
cd​ ​$​HOME
umount /mnt/usbExt
umount /mnt/iso
umount /mnt/usbFat
echo​ -e ​"\\​033[1;33mBorrando carpetas viejas...​\\​033[0m​"
rm -rf /mnt/usbFat
rm -rf /mnt/usbExt
rm -rf /mnt/iso
echo​ -e ​"\\​033[0;32mInstalacion finalizada.​\\​033[0m​"




       11/12
