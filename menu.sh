#!/bin/bash
LOG="logs/sistema.log"
mkdir -p logs
touch $LOG
registrar() {
    echo "[$(date '+%d/%m/%Y %H:%M:%S')] $1" >> $LOG
}
while true
do
clear
echo " Administración de Recursos Linux"
echo "1. Ver procesos activos"
echo "2. Buscar proceso"
echo "3. Finalizar proceso"
echo "4. Ver memoria RAM"
echo "5. Monitorear CPU"
echo "6. Espacio en disco"
echo "7. Ver permisos de un archivo"
echo "8. Enviar mensaje IPC"
echo "9. Recibir mensaje IPC"
echo "10. Ver historial (LOG)"
echo "11. Salir"
echo
read -p "Seleccione una opción: " op
case $op in
1)
clear
echo "PROCESOS ACTIVOS"
ps -ef
registrar "Consultó procesos activos"
read -p "Presione ENTER..."
;;
2)
clear
read -p "Nombre del proceso: " nombre
ps -ef | grep "$nombre"
registrar "Buscó proceso $nombre"
read -p "ENTER..."
;;
3)
clear
read -p "Ingrese PID: " pid
kill $pid
echo "Proceso eliminado."
registrar "Finalizó proceso PID $pid"
read -p "ENTER..."
;;
4)
clear
free -h
registrar "Consultó memoria RAM"
read -p "ENTER..."
;;
5)
clear
top
registrar "Monitoreó CPU"
;;
6)
clear
df -h
registrar "Consultó espacio en disco"
read -p "ENTER..."
;;
7)
clear
read -p "Ingrese archivo: " archivo
if [ -e "$archivo" ]
then
    ls -l "$archivo"
else
    echo "Archivo no existe."
fi
registrar "Consultó permisos de $archivo"
read -p "ENTER..."
;;
8)
clear
echo "Enviando mensaje..."
./ipc/enviar
registrar "Envió mensaje IPC"
read -p "ENTER..."
;;
9)
clear
echo "Recibiendo mensaje..."
./ipc/recibir
registrar "Recibió mensaje IPC"
read -p "ENTER..."
;;
10)
clear
cat logs/sistema.log
read -p "ENTER..."
;;
11)
registrar "Cerró el sistema"
echo "Hasta luego."
exit
;;
*)
echo "Opción incorrecta."
sleep 1
;;
esac
done
