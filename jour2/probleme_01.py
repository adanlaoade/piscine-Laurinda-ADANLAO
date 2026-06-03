print("Problème1 \n")
print(" Section A: Résolution de l'équation \n")
from sympy import *
print("1. Vérifions avec Python que z = 2+i est solution de l’equation. Affichons True ou False. \n")
print("\n")
z= symbols("z")
E=z**3-(4-11*I)*z**2-(22+30*I)*z+68+54*I
print("\n z=2+i solution de l'équation?" ,simplify (E.subs(z,2+I)) ==0)
print(" \n2.Résolvons l’equation dans C avec SymPy. Affichons les trois solutions. \n")
Solutions= solve(E,z)
print(" \nLes solutions sont :", Solutions )
print(" \n Identifions zA, zB, zC en respectant la condition sur les parties imaginaires. Affichons les trois affixes bien ordonnées")
Solutions_triées=sorted(Solutions , key=lambda i : im(i))
zC, zB, zA = Solutions_triées
print(" \nLes solutions triées sont ", Solutions_triées)
print (" \n Section B: Géométrie dans le plan complexe ")
print(" \nCalculONS l’affixe de D sachant que D est l’image de A par la translation de vecteur BC.Affichons zD \n")
# zC-zB= zD-zA
zD= zC-zB +zA
print ("  \n4.L'affixe du point D est zD= \n",zD ) 
print(" \n5. Calculons les distances AB, BC et AC \n")
d1=abs(zB-zA)
d2=abs(zC-zB)
d3=abs(zC-zA)
print(f" \nOn a :AB={d1},BC ={d2},AC ={d3}")
print (" \nVerifions si le triangle ABC est rectangle. Affichons True ou False \n")
c1=d1**2
c2=d2**2
c3=d3**2
C= sorted ([c1,c2,c3])
print("\nLe triangle est rectangle ?", simplify(C[0]+C[1]-C[2])==0)
print("\nCalculons l’aire du quadrilatere ABCD. Affichons le resultat arrondi a 2 decimales \n")
ABx= re(zB)-re(zA)
ABy= im(zB)-im (zA)
ADx= re(zD)-re(zA)
ADy= im(zD)-im (zA)
aire = abs ( ABx*ADy- ADx*ABy)
print(f"\nL'aire est {aire:.2f} \n")

Revise le jour2
