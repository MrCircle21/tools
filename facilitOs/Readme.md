# FacilitOs
Herramienta creada con la intención de automatizar los escaneos de red, decubrimientos de host, puertos, serviciós, versiones y sistemas operativos, agilizando un poco las auditorias de paginas y nodos.

### Instalacion📎

Esta es una herramienta consistente y de fácil utilización que está preparada para obtener información valiosa sobre hosts, sistemas operativos, puertos y páginas web. facilitO está preparada para ejecutar un óptimo análisis.



Para empezar hay que descomprimirlo, pude ser en descargas o el escritorio, lo siguiente es abrir la línea de comandos (CMD)  y ubicarse donde se descargó, (si fue en descargas usar el comando cd para acceder)
`cd Downloads`

Una vez ubicado, se tiene que usar el comando `sh facilitO.sh -h` para que la ayuda de la herramienta aparezca y resuelva todas tus dudas.


### Uso🕵️

La herramienta cuenta con una estructura de 2 parametros para rellenar despues de `facilito.sh`, el primera es la opcion de busqueda, la 2da es la dirreccion o ip. 

`facilito.sh 1 <ip> `

Existen 4 opciones de busqueda, aparecen al llamado del comando `facilito.sh -h` :

**1️⃣= Busqueda de ip´s** = Opción para casos de ip´s objetivo incompletas, hara un escaneo de un rango de ip´s en una red.

**2️⃣ Escaneo con ping UDP** = Metodo para busqueda de mas nodos.

**3️⃣ Descubrimiento del sistema operativo y puertos abiertos** = En caso de tener la ip completa.

**4️⃣ Recoleccion de informacion de aplicaciones web** = se cambia la ip por la Url en el 2do parametro

###Requisitos ⚠️
Requiere que las herramientas **Whatweb** y **Nmap** esten instaladas previamente, en total cuenta con requisitos minimos, ya que solo automatiza el uso basico de estas OSINT.

