#!/bin/bash

echo "Creando directorios..."

mkdir /public
mkdir /adm
mkdir /ven
mkdir /sec

echo "Creando grupos de usuarios..."

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "Creando usuarios..."

useradd lucas -m -c "Lucas Palú" -s /bin/bash -p $(openssl passwd -1 123123) -G GRP_ADM
useradd juan -m -c "Juan P" -s /bin/bash -p $(openssl passwd -1 123123) -G GRP_VEN
useradd pablo -m -c "Pablo C" -s /bin/bash -p $(openssl passwd -1 123123) -G GRP_VEN
useradd camila -m -c "Camila T" -s /bin/bash -p $(openssl passwd -1 123123) -G GRP_SEC
useradd nathalia -m -c "Nathalia G" -s /bin/bash -p $(openssl passwd -1 123123) -G GRP_SEC
useradd alex -m -c "Alex J" -s /bin/bash -p $(openssl passwd -1 123123) -G GRP_SEC


echo "Especificando permisiones de los directorios..."
chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 770 /adm
chmod 770 /ven
chmod 770 /sec

echo "Fim..."

