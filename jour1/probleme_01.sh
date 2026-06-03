#!/bin/bash

#PartieA: Navigation et création
#1.Affichage du chemin absolu du dossier dans lequel nous nous trouvons
echo "Affichage du chemin absolu du dossier dans lequele nous nous trouvons"
echo " " 
pwd
#2.Affichage du contenu de ces dossier avec les détails complets 
echo " "
echo " Affichage du contenu de ces dossiers avec les détails complets  "
ls -la 
#3.Création d'un dossier ama-piscine dans mon dossier courant 
echo " "
echo "Création d'un dossier ama-piscine dans mon dossier courant" 
if [ -d "ama-piscine" ]; then
    echo "Le fichier est bel et bien présent"
else
    mkdir ama-piscine
fi
#4. Entrée dans ama-piscine et confirmation de ma position
echo " "
echo "Entrée dans ama-piscine et confirmation de ma position"
cd ama-piscine 
pwd
#5.Création de trois sous dossiers
echo " " 
echo "Création de trois sous dossiers"
mkdir jour1 jour2 jour3
#6.Entrée dans jour 1 et création des fichiers ""
echo " "
echo " Entrée dans jour1 et création de fichiers"
cd jour1
touch script.sh notes.txt donnees.csv rapport.md
#7.Affichage du contenu du jour1 avec ces détails et vérificattion de la présence des 4 fichiers 
echo " "
echo "Affichage du contenu du jour1 avec ces détails et vérificattion de la présence des 4 fichiers"
ls -la
echo " "
# Partie B: Manipulation de contenu 
echo "Partie B: Manipulation de contenu"
echo " "
#8.Ecriture de la ligne suivante sans ouverture d'éditeur AMA- Piscine Cohorte 2- Jour 1 dans notes.txt
echo "Ecriture de la ligne suivante sans ouverture d'éditeur AMA- Piscine Cohorte 2- Jour 1 dans notes.txt"
echo "AMA- Piscine Cohorte 2- Jour 1" >> notes.txt

#9.Ajout de trois lignes sans écraser ce qui existait déja 
echo " "
echo "Ajout de trois lignes sans écraser ce qui existait"
echo "Etudiant: Laurinda" >> notes.txt
echo "Date: 01 juin 2026" >> notes.txt
echo "Statut: En cours" >> notes.txt
echo " "
#10.Affichage du contenu complet de notes.txt dans le terminal 
echo "Affichage du contenu complet de notes.txt dans le terminal "
cat notes.txt
echo " "
#11.Affichage uniquement de la première ligne de notes.txt
echo "Affichage uniquement de la première ligne de notes.txt"
head -n 1 notes.txt
echo " "
#12.Affichage uniquement de la dernière ligne de notes.txt
echo "Affichage uniquement de la dernière ligne de notes.txt"
tail -n 1 notes.txt
echo " "
#13.Nombre de lignes dans notes.txt 
echo "Nombre de lignes dans notes.txt"
echo " "
wc -l notes.txt
echo " "
#14.Recherche du  mot Statut dans notes.txt et affichage de  la ligne correspondante.
echo " Recherche du  mot Statut dans notes.txt et affichage de  la ligne correspondante"
echo " "
grep "Statut" -i notes.txt

#Partie C :Copie, deplacement, suppression
#15. Copie notes.txt dans jour2 et dans jour3 en deux commandes separees.
echo "Copie notes.txt dans jour2 et dans jour3 en deux commandes separees."
cp notes.txt ../jour2/notes.txt
cp notes.txt ../jour3/notes.txt
#16.Remontée dans ama-piscine et affichage de  l’arborescence complete de tous les dossiers et fichiers.

echo " "
echo " Remontée dans ama-piscine et  l’arborescence complete de tous les dossiers et fichiers."
cd ..
ls -R
#17.Renommer donnees.csv en resultats_jour1.csv
echo " "
echo "Renommons donnees.csv en resultats_jour1.csv"
mv jour1/donnees.csv jour1/resultats_jour1.csv.
echo " "
#18.Déplacement de rapport.md depuis jour 1 vers jour 2 
echo "  Deplacement de  rapport.md depuis jour1 vers jour2"
echo " "
mv jour1/rapport.md jour2/rapport.md
#19.Suppression du fichier script.sh de jour1
echo "Suppression du fichier script.sh de jour1"
rm jour1/script.sh
#20.Vérification du dossier final de chaque dossier :jour1 , jour2, jour3
echo "Vérification du dossier final de chaque dossier :jour1 , jour2, jour3"
echo " "
ls -la jour1 jour2 jour3

#PartieD: Recherche et informations système 
#21.Depuis ama_piscine, trouvons tous les fichiers .txt presents dans l’arborescence
echo "Depuis ama_piscine, trouvons tous les fichiers .txt presents dans l’arborescence."
find . -name "*.txt"
echo " "
#22.Trouvons tous les fichiers dont le nom contient notes
echo " "
echo "Trouvons tous les fichiers dont le nom contient no"
find . -name "notes"
#23.Affichage de la version de Python installée sur ma machine avec vérification au préalable
echo " Affichage de la version de Python installée sur ma machine avec vérification au préalable "
if command -v python &>/dev/null; then
    python --version
else
    echo "ERREUR"
    exit 1
fi
echo " "
#23.Affichage du chemin complet de l'exécutable Python
echo "Affichage du chemin complet de l'exécutable Python"
which python
#24.Affiche la liste de toutes les librairies Python installees et redirige cette liste dans un fichier librairies.txt dans jour1.
echo " "
echo "Affichage de la liste de toutes les librairies Python installees et redirection de cette liste dans un fichier librairies.txt dans jour1. "
pip list 
pip list > jour1/librairies.txt
#Vérification de l'installation de quelques librairiesnumpy sciupy et sympy
 echo "Vérification de l'installation de quelques librairies"
echo " "
ma_liste=""
for lib in numpy scipy sympy; do
    if python -c "import $lib" 2>/dev/null; then
        echo "[OK] $lib"
        ma_liste="$lib"
    else
        echo "[MANQUANTE] $lib"
    fi
done
    

#Récapitulatif complet
echo "RECAPITULATIF COMPLET"
echo " "
echo "Arborescence créee"
find .
echo "Affichage du contenu de notes.txt"
cat jour1/notes.txt
echo "Liste des librairies vérifiées"
echo "$ma_liste" 


Revise le jour1
