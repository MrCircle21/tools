# Tiene que hacer reconocimiento de host, sistema operativo, puertos y pagina web.  Tiene que ser un script que facilite la obtencion de informacion
# Use nmap y whatweb para hacer el script.

#Para eliminar el archivo.
rm -f resul.txt
rm -f resulUDP.txt
rm -f resulOS.txt
rm -f resulweb.txt



#por si tiene la ip incompleta, ejem: 8.8.8.0/24
if [ "$1" = "1" ]; then

	#Por si da el 2do parametro
	if [ -n "$2" ]; then

		nmap -n -sn -PS "$2" > resul.txt
		cat resul.txt
		echo " "
		echo "---------// Aca tiene algunos nodos levantados //--------"

	else
		echo "En el segundo parametro coloque una ip"
		echo "si esta incompleta coloque 0/24 en alguno de los 4 parametros"
		echo "de la ip ejem: 8.8.8.0/24"
	fi




#Ip incompleta, pero usando la opcion UDP ping de nmap 
# Es por si no encon tramos nodos con la primera, con esta es mas probable
elif [ "$1" = "2" ]; then

	if  [ -n "$2" ]; then
		sudo nmap -n -PU "$2" > resulUDP.txt
 		echo "---------/ Vamos a ver que encontramos de nuevo /--------"
		echo " "
		cat resul.txt
		echo " "
		echo "-----// Esto fue lo que encontre, suerte bro ;D //------"

	else
		echo "En el segundo parametro coloque la ip ejemplo 8.8.8.0/24"
	fi




#Si tiene la ip objetivo
elif [ "$1" = "3" ]; then


	if [ -n "$2" ]; then
		sudo nmap -n -PS -O "$2" > resul.txt
		cat resul.txt
		echo " "
		echo "-----// Esto fue lo que encontre, suerte B) //--------"

	else
		echo "En el segundo parametro coloque la ip objetivo"
	fi


#Si quere obtener info de una pagina web
# use whatweb para hacer esto.
elif [ "$1" = "4" ]; then


	if [ -n "$2" ]; then
		whatweb -v "$2" > resulweb.txt
		echo " "
		cat resulweb.txt
		echo " "
		echo "-------// Esto es lo que encontre //------"

	else
		echo "Coloque en el 2do parametro la url, ejem: ./facilito.sh 4 http://ejemplo.com"

	fi


#Si no coloca un parametro, se imprime esto
else
	echo "Coloque un argumento valido"
	echo " 1 = si tiene la ip incompleta"
	echo " 2 = si quieres el descubrimiento con ping UDP, se pueden descubrir mas nodos con este metodo"
	echo " 3 = si tienes la ip completa, con este se descubre que sistema operativo es y sus puertos abiertos"
	echo " 4 = si se quiere recolectar info de una pagina web, en el 2do parametro coloque la url objetivo"
fi
