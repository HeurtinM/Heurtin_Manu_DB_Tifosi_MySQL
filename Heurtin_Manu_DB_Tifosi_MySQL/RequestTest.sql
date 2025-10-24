-- tout le code ne provenant pas du cours a été trouvé sur W3schools et a l'aide de forums pour son appliquation

-- requete 1 - but: afficher le nom de tout les focaccias par ordre alphabetique
-- resultat attendu: Américaine Emmentalaccia Gorgonzollaccia Hawaienne Mozzarella Paysanne Racletta Tradizione
-- resultat obtenu: idem
SELECT nom from foccacia 
ORDER BY nom;

-- requete 2 - but: afficher le nombre d'ingredients different
-- resultat attendu: equivalent a la dernière entré "id_ingredient" (25 en l'occurance)
-- resultat obtenu: idem
SELECT COUNT(*) FROM ingredient; 

-- requete 3 - but: afficher le prix moyen des focaccias
-- resultat attendu:10.375
-- resultat obtenu:10.375000
-- note sur ecart de resultats: rien de special a signaler, la calculette que j'ai utilisé n'affichais simplement pas les 0 derrière les decimales tandis que le code SQL affiche les 6 decimale qu'importe quel sont
SELECT AVG(prix) FROM foccacia;

-- requete 4 - but: afficher les boissons et leur marques, triée par ordre alphabetic du nom des boissons
-- resultat attendu: la liste des boissons et leurs id avec, pour chacune d'entre elles, la marque et son ID qui leur est lier via la table "appartient". Le tout trier par ordre alphabetique du nom des boissons
-- resultat obtenu: idem
SELECT boisson.*, marque.* FROM boisson
LEFT JOIN appartient ON boisson.id_boisson = appartient.id_boisson
LEFT JOIN marque ON appartient.id_marque = marque.id_marque
ORDER BY boisson.nom;

-- requete 5 - but: afficher la liste des ingredients d'une raclaccia
-- resultat attendu: la liste de tout les ingredients, leur quantité et leur id qui sont lier a l'id de la raclaccia dans la table "comprend"
-- resultat obtenu: idem
SELECT * FROM ingredient
JOIN comprend ON ingredient.id_ingredient = comprend.id_ingredient
WHERE comprend.id_foccacia = 3;

-- requete 6 - but: afficher le nom de chaque focaccia et le nombre d'ingrédients qu'elle contient
-- resultat attendu: le nom de toute les focaccia et sa quantité d'ingrédient
-- resultat obtenu: idem
SELECT foccacia.nom, COUNT(comprend.id_ingredient) AS `Nombre d'ingrédients` FROM foccacia
JOIN comprend ON foccacia.id_foccacia = comprend.id_foccacia
GROUP BY foccacia.id_foccacia;

-- requete 7 - but: afficher le nom de la focaccia qui a le plus d'ingredients
-- resultat attendu: paysanne
-- resultat obtenu: idem
SELECT foccacia.nom FROM foccacia
JOIN comprend ON foccacia.id_foccacia = comprend.id_foccacia
GROUP BY foccacia.id_foccacia
ORDER BY COUNT(comprend.id_ingredient) DESC
LIMIT 1;

-- requete 8 - but: afficher les foccacia qui contienne de l'ail
-- resultat attendu: le nom, id et prix de toute les foccacia qui ont de l'ail
-- resultat obtenu: idem. cependant en recherchant un peu j'ai compris que utiliser SELECT DISCTINCT aurait pus ètre une meilleur idée en fonction de la composition de la table. En l'occurance cela ne me semble pas nescessaire donc je prefère laisser le code que j'ai utilisé en premier
SELECT foccacia.* FROM foccacia
JOIN comprend ON foccacia.id_foccacia = comprend.id_foccacia
WHERE comprend.id_ingredient = 1;

-- requete 9 - but: afficher les ingredients inutilisé
-- resultat attendu: ingredients 23 (salami) et 24(tomate cerise)
-- resultat obtenu: idem
SELECT ingredient.* FROM ingredient
WHERE NOT EXISTS(SELECT * FROM comprend WHERE comprend.id_ingredient = ingredient.id_ingredient);

-- requete 10 - but: afficher la liste des focaccia qui n'ont pas de champignons.
-- resultat attendu: hawaïen (id 6) et americaine(id 7)
-- resultat obtenu: idem
SELECT * FROM foccacia
WHERE NOT EXISTS(SELECT * FROM comprend WHERE comprend.id_foccacia = foccacia.id_foccacia AND comprend.id_ingredient = 7);