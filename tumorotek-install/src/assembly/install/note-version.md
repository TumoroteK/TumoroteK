#### Notes

##### Version 2.4.0.0 - Publiée le [A_RENSEIGNER]
###### Nouveautés
[A_RENSEIGNER]

###### Corrections
[A_RENSEIGNER]

###### Module Gatsbi (version 1.1.0.0)


##### Version 2.3.1.9 - Publiée le 23/11/2026
###### Corrections
- YouTrack [TK-910](https://tumorotek.myjetbrains.com/youtrack/issue/TK-910) : ${import} Amélioration de la gestion des quantités quand colonne quantité sans colonne quantité initiale
- YouTrack [TK-913](https://tumorotek.myjetbrains.com/youtrack/issue/TK-913) : Création d'un ${prelevement} : plantage aléatoire ("Not unique in ID space") lors du passage sur l'écran des échantillons - lié à un double-clic
- YouTrack [TK-914](https://tumorotek.myjetbrains.com/youtrack/issue/TK-914) : Création d'un ${prelevement} : plantage aléatoire ("Not unique in ID space") lors de la recherche d'un patient - lié à un double-clic
- YouTrack [TK-916](https://tumorotek.myjetbrains.com/youtrack/issue/TK-916) : Gatsbi > Problème d'affichage d'un message d'avertissement


##### Version 2.3.1.8 - Publiée le 21/10/2026
###### Corrections
- YouTrack [TK-904](https://tumorotek.myjetbrains.com/youtrack/issue/TK-904) : Création d'un ${echantillon} ou ${produit-derive} : erreur "doublon" dans un cas particulier
- YouTrack [TK-905](https://tumorotek.myjetbrains.com/youtrack/issue/TK-905) : Création d'un ${produit-derive} : ergonomie surprenante avec un champ d'annotation obligatoire
- YouTrack [TK-906](https://tumorotek.myjetbrains.com/youtrack/issue/TK-906) : Création d'un ${echantillon} ou ${produit-derive} : mauvaise valeur prise en compte pour un champ d'annotation de type "liste multiple"  dans un cas très particulier


##### Version 2.3.1.7 - Publiée le 20/10/2026
###### Correction
- YouTrack [TK-903](https://tumorotek.myjetbrains.com/youtrack/issue/TK-903) : ${produit-derive} Valeurs des quantités calculées parfois inexactes au niveau des chiffres après la virgule

##### Version 2.3.1.6 - Publiée le 16/10/2026
###### Correction
- YouTrack [TK-902](https://tumorotek.myjetbrains.com/youtrack/issue/TK-902) : VisionMate > l'attribution des échantillons ou dérivés en mode colonne ne respecte pas l'ordre

##### Version 2.3.1.5 - Publiée le 06/08/2026
###### Corrections
- YouTrack [TK-881](https://tumorotek.myjetbrains.com/youtrack/issue/TK-881) : lors de la création d'une ${cession}, le changement de type efface le numéro de la cession
- YouTrack [TK-897](https://tumorotek.myjetbrains.com/youtrack/issue/TK-897) : GATSBI > Erreur "date postérieure à la date actuelle" en voulant créer un ${prelevement} sur une collection avec un schéma de visites


##### Version 2.3.1.4 - Publiée le 03/08/2026
###### Corrections
- YouTrack [TK-884](https://tumorotek.myjetbrains.com/youtrack/issue/TK-884) : lors de la création d'une ${cession}, le numéro renseigné s'efface
- YouTrack [TK-887](https://tumorotek.myjetbrains.com/youtrack/issue/TK-887) : DiaTK > Message bloquant "patient existant" lors de la création d'un prélèvement sur un patient existant
- YouTrack [TK-888](https://tumorotek.myjetbrains.com/youtrack/issue/TK-888) : ${import} Message bloquant "patient existant" alors que le prélèvement devrait être ajouté
- YouTrack [TK-889](https://tumorotek.myjetbrains.com/youtrack/issue/TK-889) : Modification Multiple ${echantillon} > impossible de supprimer un délai de stockage
- YouTrack [TK-890](https://tumorotek.myjetbrains.com/youtrack/issue/TK-890) : Modification multiple > pour un champ "liste" obligatoire, proposition de la valeur "---" qui remet la valeur à blanc
- YouTrack [TK-893](https://tumorotek.myjetbrains.com/youtrack/issue/TK-893) : GATSBI > Modification multiple sur ${patient}, plantage java.lang.ArrayIndexOutOfBoundsException
- YouTrack [TK-894](https://tumorotek.myjetbrains.com/youtrack/issue/TK-894) : GATSBI > Modification multiple sur ${echantillon} : si la date de stockage est obligatoire, la tentative de suppression de la valeur est mal gérée
- YouTrack [TK-895](https://tumorotek.myjetbrains.com/youtrack/issue/TK-895) : GATSBI > Modification mulitple sur ${patient} : impossible de remettre l'état à blanc mais si le champ est non obligatoire
- YouTrack [TK-896](https://tumorotek.myjetbrains.com/youtrack/issue/TK-896) : GATSBI ${patient} : impossible de remettre à blanc le champ sexe même s'il est non obligatoire


##### Version 2.3.1.3 - Publiée le 24/06/2026
###### Corrections
- YouTrack [TK-875](https://tumorotek.myjetbrains.com/youtrack/issue/TK-875) : Recherche > affichage des 500 premiers : la liste n'est pas mise à jour

###### Corrections dans le module Gatsbi (version 1.0.0.12)
- YouTrack [TK-877](https://tumorotek.myjetbrains.com/youtrack/issue/TK-877) : Un paramétrage archivé n'est plus proposé lors de la création dans TK d'un patient, prélèvement ou échantillon


##### Version 2.3.1.2 - Publiée le 01/06/2026
###### Corrections
- YouTrack [TK-873](https://tumorotek.myjetbrains.com/youtrack/issue/TK-873) : ${import} Plantage lors du chargement du fichier des erreurs d'import si service préleveur non défini

##### Version 2.3.1.1 - Publiée le 11/05/2026
###### Améliorations 
- YouTrack [TK-840](https://tumorotek.myjetbrains.com/youtrack/issue/TK-840) : ${export} des annotations de type ThesaurusM : trier les valeurs par ordre alphabétique avant de les concaténer
- YouTrack [TK-848](https://tumorotek.myjetbrains.com/youtrack/issue/TK-848) : VisionMate > pouvoir mettre les tubes en colonne pour l'affectation des codes barres
- YouTrack [TK-868](https://tumorotek.myjetbrains.com/youtrack/issue/TK-868) : ${administration} Fiche Collection en modification : trier les profils par ordre alphabétique

###### Corrections
- YouTrack [TK-857](https://tumorotek.myjetbrains.com/youtrack/issue/TK-857) : L'application ne rend pas la main après le chargement de la liste des prélèvements
- YouTrack [TK-864](https://tumorotek.myjetbrains.com/youtrack/issue/TK-864) : Annotation > la valeur d'un champ calculé à partir d'une durée est parfois incorrecte 
- YouTrack [TK-865](https://tumorotek.myjetbrains.com/youtrack/issue/TK-865) : Modification multiple d'une durée impossible


##### Version 2.3.1.0 - Publiée le 22/01/2026
###### Nouveautés
- YouTrack [TK-736](https://tumorotek.myjetbrains.com/youtrack/issue/TK-736) : Ajout d'un accès à une "Foire aux questions" (FAQ) sur la page de l'onglet Accueil
- YouTrack [TK-444](https://tumorotek.myjetbrains.com/youtrack/issue/TK-444) : Mise à jour des liens sur la page de l'onglet Accueil
- YouTrack [TK-537](https://tumorotek.myjetbrains.com/youtrack/issue/TK-537) : ${import} Partage d'un modèle d'import pour l'utiliser avec une autre collection
- YouTrack [TK-548](https://tumorotek.myjetbrains.com/youtrack/issue/TK-548) : ${import} Création d'un modèle d'import à partir d'un modèle existant
- YouTrack [TK-538](https://tumorotek.myjetbrains.com/youtrack/issue/TK-538) : ${import} Mettre à jour des champs d'annotation 
- YouTrack [TK-370](https://tumorotek.myjetbrains.com/youtrack/issue/TK-370) : Lors de la définition de l'${import}, pouvoir recopier en automatique les valeurs de "champ associé" dans "nom de la colonne"
- YouTrack [TK-102](https://tumorotek.myjetbrains.com/youtrack/issue/TK-102) : ${stockage} Pouvoir éditer un plan du congélateur pour faciliter la visualisation
- YouTrack [TK-331](https://tumorotek.myjetbrains.com/youtrack/issue/TK-331) : ${stockage} Déplacement d'enceintes : améliorer le message concernant les collections non accessibles par le conteneur cible
- YouTrack [TK-642](https://tumorotek.myjetbrains.com/youtrack/issue/TK-642) : Fiche ${stockage}: dans le tableau des échantillons ajouter des colonnes
- YouTrack [TK-649](https://tumorotek.myjetbrains.com/youtrack/issue/TK-649) : ${stockage} Fiche Conteneur : ajouter un contrôle de doublon à la sortie du champ code
- YouTrack [TK-414](https://tumorotek.myjetbrains.com/youtrack/issue/TK-414) : Lors d'une ${cession}, proposer le déplacement automatique des échantillons dans de nouvelles boites
- YouTrack [TK-592](https://tumorotek.myjetbrains.com/youtrack/issue/TK-592) : Impression d'une ${cession} Ajouter le nombre total de pages en pied de page
- YouTrack [TK-371](https://tumorotek.myjetbrains.com/youtrack/issue/TK-371) : Impression d'une ${cession} Ajouter le numéro de la cession en pied de page
- YouTrack [TK-636](https://tumorotek.myjetbrains.com/youtrack/issue/TK-636) : ${administration} Fiche Collection : améliorer l'affichage dans la liste des conteneurs à ajouter pour distinguer les conteneurs de même nom
- YouTrack [TK-435](https://tumorotek.myjetbrains.com/youtrack/issue/TK-435) : ${administration} Paramètres : gestion de paramètres fonctionnels plateforme dépendants
- YouTrack [TK-730](https://tumorotek.myjetbrains.com/youtrack/issue/TK-730) : ${administration} Comptes : permettre de rechercher sur une partie du login
- YouTrack [TK-731](https://tumorotek.myjetbrains.com/youtrack/issue/TK-731) : ${administration} Comptes : afficher le nombre d'éléments dans la liste
- YouTrack [TK-790](https://tumorotek.myjetbrains.com/youtrack/issue/TK-790) : ${administration} Augmenter la limite max du nombre d'utilisateurs pour passer de 3 à 5
- YouTrack [TK-340](https://tumorotek.myjetbrains.com/youtrack/issue/TK-340) : Pouvoir passer d'une plateforme à l'autre sans se déconnecter / reconnecter
- YouTrack [TK-526](https://tumorotek.myjetbrains.com/youtrack/issue/TK-526) : Afficher en haut des écrans, le nom de la plateforme en cours
- YouTrack [TK-430](https://tumorotek.myjetbrains.com/youtrack/issue/TK-430) : Fiche ${prelevement} : affichage des dérivés des échantillons
- YouTrack [TK-406](https://tumorotek.myjetbrains.com/youtrack/issue/TK-406) : Fiche ${echantillon} en lecture : pour les contextes anapat', ouvrir par défaut le paragraphe "informations complémentaires"
- YouTrack [TK-499](https://tumorotek.myjetbrains.com/youtrack/issue/TK-499) : Fiche ${echantillon} : dans la liste des ${stockage-evenement}, ajouter un drapeau rouge si l'évènement a engendré une dégradation probable du matériel
- YouTrack [TK-499](https://tumorotek.myjetbrains.com/youtrack/issue/TK-499) : Fiche ${produit-derive} : dans la liste des ${stockage-evenement}, ajouter un drapeau rouge si l'évènement a engendré une dégradation probable du matériel
- YouTrack [TK-434](https://tumorotek.myjetbrains.com/youtrack/issue/TK-434) : Création de ${produit-derive} : sécuriser la saisie de la quantité utilisée
- YouTrack [TK-426](https://tumorotek.myjetbrains.com/youtrack/issue/TK-426) : ${produit-derive} Mettre à jour les codes dérivé en cas de modification du code parent
- YouTrack [TK-403](https://tumorotek.myjetbrains.com/youtrack/issue/TK-403) : ${recherche} rapide : expliciter les critères
- YouTrack [TK-413](https://tumorotek.myjetbrains.com/youtrack/issue/TK-413) : ${recherche-complexe} Ajouter la collection d'appartenance en mode Toutes collections
- YouTrack [TK-524](https://tumorotek.myjetbrains.com/youtrack/issue/TK-524) : ${recherche-complexe} Ajouter des contrôles de doublon à la plateforme 


###### Corrections
- YouTrack [TK-715](https://tumorotek.myjetbrains.com/youtrack/issue/TK-715) : Gatsbi > Fiche ${patient} : modification d'un patient existant pour l'ajouter à une collection Gatsbi => plantage FK_PRELEVEMENT_MALADIE_ID
- YouTrack [TK-696](https://tumorotek.myjetbrains.com/youtrack/issue/TK-696) : Création d'un ${prelevement} avec échantillons : erreur "TransientObjectException" lors de la validation
- YouTrack [TK-474](https://tumorotek.myjetbrains.com/youtrack/issue/TK-474) : Création d'un ${prelevement} : la modification du code prélèvement après utilisation du bouton "Retour" n'est pas appliquée sur les écrans des étape 2 (site inter) et étape 3 (saisie échantillon)
- YouTrack [TK-449](https://tumorotek.myjetbrains.com/youtrack/issue/TK-449) : Fiche ${prelevement} en collection sérologie : affichage stérilité du site intermédiaire non formaté
- YouTrack [TK-748](https://tumorotek.myjetbrains.com/youtrack/issue/TK-748) : Fiche ${prelevement} : Gatsbi > problème lors de la désactivation d'un collaborateur défini dans les thesaurus des contextes
- YouTrack [TK-812](https://tumorotek.myjetbrains.com/youtrack/issue/TK-812) : Fiche ${prelevement} > Impression : dans la liste des échantillons, si la date de stockage n'est pas renseignée, "null" est affiché au lieu de "-"
- YouTrack [TK-794](https://tumorotek.myjetbrains.com/youtrack/issue/TK-794) : Modification ${prelevement} : Gatsbi > le préleveur est remis à vide
- YouTrack [TK-787](https://tumorotek.myjetbrains.com/youtrack/issue/TK-787) : Modification ${prelevement} : Gatsbi > message d'erreur lors de la validation de la modification des échantillons dans le cas où il n'y a pas l'écran des sites intermédiaires (aucun champ visible)
- YouTrack [TK-788](https://tumorotek.myjetbrains.com/youtrack/issue/TK-788) : Modification ${prelevement} : Gatsbi > message d'erreur lors de l'annulation de la modification des échantillons dans le cas où il n'y a pas l'écran des sites intermédiaires (aucun champ visible)
- YouTrack [TK-427](https://tumorotek.myjetbrains.com/youtrack/issue/TK-427) : ${echantillon} Mettre à jour le délai de congélation des échantillons lorsque la date de prélèvement est renseignée (après la création des échantillons) ou modifiée
- YouTrack [TK-309](https://tumorotek.myjetbrains.com/youtrack/issue/TK-309) : ${echantillon} Problème de renommage du code
- YouTrack [TK-621](https://tumorotek.myjetbrains.com/youtrack/issue/TK-621) : ${echantillon} Message d'erreur lors de l'impression de la fiche INCA pour un échantillon sans prélèvement
- YouTrack [TK-729](https://tumorotek.myjetbrains.com/youtrack/issue/TK-729) : ${export} de ${produit-derive} : plantage 
- YouTrack [TK-669](https://tumorotek.myjetbrains.com/youtrack/issue/TK-669) : Modification d'un ${produit-derive} : Améliorer le contrôle de longueur du code
- YouTrack [TK-668](https://tumorotek.myjetbrains.com/youtrack/issue/TK-668) : Création d'un ${produit-derive} : Améliorer les contrôles de longueur du code
- YouTrack [TK-656](https://tumorotek.myjetbrains.com/youtrack/issue/TK-656) : Fiche ${produit-derive} : la date de stockage est remise à blanc lors du clic sur Valider
- YouTrack [TK-429](https://tumorotek.myjetbrains.com/youtrack/issue/TK-429) : Liste des ${produit-derive} : recherche rapide "les 30 derniers" ne fait rien
- YouTrack [TK-817](https://tumorotek.myjetbrains.com/youtrack/issue/TK-817) : Création ${stockage-evenement} : message indiquant que les évènements sont créés mais ils ne le sont pas
- YouTrack [TK-818](https://tumorotek.myjetbrains.com/youtrack/issue/TK-818) : Permutation au sein d'une boîte : l'objet à l'emplacement de destination n'a pas l'${stockage-evenement} 
- YouTrack [TK-531](https://tumorotek.myjetbrains.com/youtrack/issue/TK-531) : ${cession} En mode modification, si l'utilisateur va dans le champ numéro, un message intempestif de doublon apparaît et bloque la validation
- YouTrack [TK-463](https://tumorotek.myjetbrains.com/youtrack/issue/TK-463) : ${cession} Impression : retirer le nom du patient dans les champs à imprimer par défaut
- YouTrack [TK-795](https://tumorotek.myjetbrains.com/youtrack/issue/TK-795) : ${export} de ${cession} : message d'erreur si le numéro d'au moins une cession de l'export fait plus de 50 caractères
- YouTrack [TK-421](https://tumorotek.myjetbrains.com/youtrack/issue/TK-421) : ${stockage} Au niveau du nom des conteneurs partagés, ajouter le nom de la plateforme d'appartenance 
- YouTrack [TK-369](https://tumorotek.myjetbrains.com/youtrack/issue/TK-369) : ${stockage} Déplacement échantillon : fiche d'impression affiche 2 fois la boîte cible
- YouTrack [TK-771](https://tumorotek.myjetbrains.com/youtrack/issue/TK-771) : ${stockage} et ${administration} Impossible de supprimer le partage d'un conteneur
- YouTrack [TK-723](https://tumorotek.myjetbrains.com/youtrack/issue/TK-723) : ${administration} Fusion de patient "Gatsbi" : l'identifiant du patient supprimé n'est pas reporté sur le patient gardé
- YouTrack [TK-440](https://tumorotek.myjetbrains.com/youtrack/issue/TK-440) : ${administration} Fusion de collaborateur - plantage aléatoire
- YouTrack [TK-635](https://tumorotek.myjetbrains.com/youtrack/issue/TK-635) : ${administration} Impression Fiche Collection > liste des conteneurs : ajouter la colonne plateforme si au moins un conteneur est partagé
- YouTrack [TK-627](https://tumorotek.myjetbrains.com/youtrack/issue/TK-627) : ${administration} Collections : ajouter un tri sur toutes les entêtes de colonne
- YouTrack [TK-800](https://tumorotek.myjetbrains.com/youtrack/issue/TK-800) : ${administration} Fiche Collection : l'assignation d'une couleur pour les échantillons n'est pas possible
- YouTrack [TK-625](https://tumorotek.myjetbrains.com/youtrack/issue/TK-625) : ${administration} Impression > sélection d'un modèle existant : les blocs apparaissent en double
- YouTrack [TK-819](https://tumorotek.myjetbrains.com/youtrack/issue/TK-819) : ${administration} Numérotation > mauvaise gestion du format de date aa-mm-jj
- YouTrack [TK-460](https://tumorotek.myjetbrains.com/youtrack/issue/TK-460) : ${statistiques} : plantage lors du tri sur le résultat d'un indicateur

###### Corrections dans le module Gatsbi (version 1.0.0.11)
- YouTrack [TK-748](https://tumorotek.myjetbrains.com/youtrack/issue/TK-748) : Fiche ${prelevement} : Gatsbi > problème lors de la désactivation d'un collaborateur défini dans les thesaurus des contextes


##### Version 2.3.0.18 - Publiée le le 05/09/2025
###### Corrections dans TK
- YouTrack [TK-711](https://tumorotek.myjetbrains.com/youtrack/issue/TK-711) : Saisie ${prelevement} : correction pour que tous les cas concernant la création / récupération d'un patient avec ou sans le niveau maladie fonctionnent

##### Version 2.3.0.17 - Publiée le 22/07/2025 pour le CLCC de Rennes
- Retour arrière sur la modification faite pour TG-255 : correction OK dans le cas d'utilisation concerné mais régression pour un autre [TK-711](https://tumorotek.myjetbrains.com/youtrack/issue/TK-711)


##### Version 2.3.0.16 - Publiée le 16/04/2025
###### Corrections dans TK
- YouTrack [TK-674](https://tumorotek.myjetbrains.com/youtrack/issue/TK-674) : Création des échantillons dans la foulée du prélèvement : code échantillon non visible en entier dans la liste


##### Version 2.3.0.15 - Publiée le 07/04/2025
###### Corrections dans TK
- YouTrack [TK-533](https://tumorotek.myjetbrains.com/youtrack/issue/TK-533) : Export ${prelevement} : pour le champ quantité du bloc "Arrivée au site de stockage" (page 2), l'unité n'est pas exportée

###### Corrections dans TK pour un contexte Gatsbi
- YouTrack [TK-658](https://tumorotek.myjetbrains.com/youtrack/issue/TK-658) : Export Gatsbi : le statut de l'échantillon n'est pas exporté

###### Améliorations dans le module Gatsbi (version 1.0.0.10)
- YouTrack [TK-661](https://tumorotek.myjetbrains.com/youtrack/issue/TK-661) : Contexte > popup de sélection des études : Améliorer l'affichage quand il y en a beaucoup
- YouTrack [TK-663](https://tumorotek.myjetbrains.com/youtrack/issue/TK-663) : Contexte : Améliorer l'affichage des études quand il y en a beaucoup
- YouTrack [TK-664](https://tumorotek.myjetbrains.com/youtrack/issue/TK-664) : Avertir l'utilisateur quand il a oublié de rattacher le contexte à une étude
- YouTrack [TK-662](https://tumorotek.myjetbrains.com/youtrack/issue/TK-662) : Figer le menu lors du scroll
- YouTrack [TK-665](https://tumorotek.myjetbrains.com/youtrack/issue/TK-665) : Liste : toujours afficher la pagination et le champ de  recherche sans avoir à scroller


##### Version 2.3.0.14 - Publiée le 27/01/2025
###### Corrections ano pour un contexte Gatsbi
- YouTrack [TK-611](https://tumorotek.myjetbrains.com/youtrack/issue/TK-611) : Export collection Gatsbi avec un contexte non défini : les colonnes de ce contexte n'apparaissent pas
- YouTrack [TG-272](https://tumorotek.myjetbrains.com/youtrack/issue/TG-272) : Impossible de supprimer une collection Gatsbi dans un cas particulier

###### Amélioration du code dans le module Gatsbi (version 1.0.0.9)


##### Version 2.3.0.13 - Publiée le 13/01/2025
- YouTrack [TK-589](https://tumorotek.myjetbrains.com/youtrack/issue/TK-589) : Problème lors de la création d'un index à cause d'une valeur par défaut à 0000-00-00 00:00:00, valeur qui n'est plus autorisée
- YouTrack [TK-593](https://tumorotek.myjetbrains.com/youtrack/issue/TK-593) : Indicateurs : plantage lors de l'exécution si sélection de l'indicateur "Prélèvements groupés par patient et par date de prélèvement"

###### Corrections ano pour un contexte Gatsbi
- YouTrack [TG-255](https://tumorotek.myjetbrains.com/youtrack/issue/TG-255) : [TK] ${prelevement} : erreur lors de la création d'un prélèvement (failed to lazily initialize a collection of role) dans un cas bien particulier


##### Version 2.3.0.12 - Publiée le 14/10/2024
###### Report de la correction faite sur la version 2.2.11
- YouTrack [TK-568](https://tumorotek.myjetbrains.com/youtrack/issue/TK-568) : Interfaçage VisionMate : erreur lors du scan des boîtes avec mysql v8
- YouTrack [TK-569](https://tumorotek.myjetbrains.com/youtrack/issue/TK-569) : Scan de boîte pour contrôle d'une cession : en cas d'échantillon / dérivé ne faisant pas partie de la cession, popup d'avertissement vide

##### Version 2.3.0.11 - Publiée le 16/09/2024
- YouTrack [TG-154](https://tumorotek.myjetbrains.com/youtrack/issue/TG-154) : [TK] : Ajout du guide utilisateur de Gatsbi sur la page d'accueil de TK


###### Corrections ano tous contextes
- YouTrack [TG-266](https://tumorotek.myjetbrains.com/youtrack/issue/TG-266) : Fiche ${prelevement} en édition : le n° de dossier patient (nda) n'est plus modifiable (régression)
- YouTrack [TK-539](https://tumorotek.myjetbrains.com/youtrack/issue/TK-539) : Historique (d'un objet ou dans l'admin) : l'information "import" n'est pas précisée lorsque la création a été effectuée par un ${import}
- YouTrack [TK-552](https://tumorotek.myjetbrains.com/youtrack/issue/TK-552) : Liste ${prelevement} en contexte sérologie : les informations patient ne sont pas cachées si le profil a Anonymisation est à Oui (régression)
- YouTrack [TK-553](https://tumorotek.myjetbrains.com/youtrack/issue/TK-553) : Fiche Profil : ne pas proposer l'export nominatif si anonymisation est coché


###### Corrections ano pour un contexte Gatsbi
- YouTrack [TG-235](https://tumorotek.myjetbrains.com/youtrack/issue/TG-235) : [TK] - Contexte Gatsbi : Plantage lors de la modification multiple sur des patients
- YouTrack [TG-256](https://tumorotek.myjetbrains.com/youtrack/issue/TG-256) : [TK] - Contexte Gatsbi : ${import} ${prelevement} : erreur IndexOutOfBoundException pour certaines lignes
- YouTrack [TG-265](https://tumorotek.myjetbrains.com/youtrack/issue/TG-265) : [TK] - Contexte Gatsbi, création ${prelevement} avec utilisation de la numérotation : incrémentation de 2 au lieu de 1 quand un paramétrage Gatsbi est défini


##### Version 2.3.0.10 - Publiée le 01/07/2024
###### Corrections dans TK pour un contexte Gatsbi
- YouTrack [TG-227](https://tumorotek.myjetbrains.com/youtrack/issue/TG-227) : [TK] - Fiche ${patient} : modification maladie : champ code diagnostic trop haut
- YouTrack [TG-251](https://tumorotek.myjetbrains.com/youtrack/issue/TG-251) : [TK] - Fiche ${prelevement} Gatsbi > champ risque infectieux : problème d'affichage
- YouTrack [TG-254](https://tumorotek.myjetbrains.com/youtrack/issue/TG-254) : [TK] - Fiche ${prelevement} en consultation : problème d'affichage des colonnes
- YouTrack [TG-259](https://tumorotek.myjetbrains.com/youtrack/issue/TG-259) : [TK] - Création d'un ${prelevement} sans site intermédiaire (collection Gatsbi): rien ne se passe lors du clic sur Suivant, qui devrait afficher l'écran de saisie des échantillons
- YouTrack [TG-262](https://tumorotek.myjetbrains.com/youtrack/issue/TG-262) : [TK] - Fiche ${prelevement} : le contrôle sur le champ identifiant du patient ajouté n'est pas correct


###### Corrections dans le module Gatsbi (version 1.0.0.8)
- YouTrack [TG-257](https://tumorotek.myjetbrains.com/youtrack/issue/TG-257) : [Gatsbi] > Création d'une étude : plantage lors de la recherche d'une maladie


##### Version 2.3.0.9 - Publiée le 19/04/2024
###### Corrections dans TK
- YouTrack [TK-498](https://tumorotek.myjetbrains.com/youtrack/issue/TK-498) : Fiche ${prelevement} séro > zone échantillons : des colonnes ne sont pas affichées


##### Version 2.3.0.8 - Publiée le 25/03/2024
###### Corrections dans TK pour un contexte Gatsbi
- YouTrack [TG-236](https://tumorotek.myjetbrains.com/youtrack/issue/TG-236) : [TK] - ${recherche-complexe} Lors du choix d'afficher la colonne Patient - Identifiant, le nom de colonne n'est pas valorisée
- YouTrack [TG-238](https://tumorotek.myjetbrains.com/youtrack/issue/TG-238) : [TK] - ${recherche-complexe} La colonne identifiant patient est toujours vide dans le tableau résultat
- YouTrack [TG-237](https://tumorotek.myjetbrains.com/youtrack/issue/TG-237) : [TK] - ${prelevement} Impossible de changer de maladie si le contexte ne contient pas le champ nature
- YouTrack [TG-240](https://tumorotek.myjetbrains.com/youtrack/issue/TG-240) : [TK] - Fiche ${prelevement} en édition : info patient affichées dans les mauvaises colonnes du tableau
- YouTrack [TG-242](https://tumorotek.myjetbrains.com/youtrack/issue/TG-242) : [TK] - ${cession} Plantage lors de l'export des échantillons d'une collection Gatsbi
- YouTrack [TG-244](https://tumorotek.myjetbrains.com/youtrack/issue/TG-244) : [TK] - ${echantillon} Création depuis un prélèvement : le paramétrage Gatsbi défini pour les codes n'est pas pris en compte


##### Version 2.3.0.7 - Publiée le 31/01/2024
###### Corrections dans TK pour un contexte Gatsbi
- YouTrack [TG-228](https://tumorotek.myjetbrains.com/youtrack/issue/TG-228) : [TK] - Fiche ${patient} : dans la liste des prélèvements les données ne sont pas affichées dans les bonnes colonnes si le service préleveur est à afficher
- YouTrack [TG-232](https://tumorotek.myjetbrains.com/youtrack/issue/TG-232) : [TK] - En édition, les listes des thésaurus affichent 2 lignes blanches si aucun filtre n'est défini

##### Version 2.3.0.6 - Publiée le 24/01/2024
###### Corrections dans TK pour un contexte Gatsbi
- YouTrack [TG-171](https://tumorotek.myjetbrains.com/youtrack/issue/TG-171) : [TK] - ${echantillon} bug d'affichage de la quantité : champ trop haut
- YouTrack [TG-214](https://tumorotek.myjetbrains.com/youtrack/issue/TG-214) : [TK] - ${echantillon} : bug d'affichage du délai de congélation : champ trop haut  
- YouTrack [TG-215](https://tumorotek.myjetbrains.com/youtrack/issue/TG-215) : [TK] - ${prelevement} : bug d'affichage du bloc informations patient : champs "text" trop hauts
- YouTrack [TG-185](https://tumorotek.myjetbrains.com/youtrack/issue/TG-185) : [TK] - Import : amélioration de la gestion des thesaurus et du filtre défini dans Gatsbi
- YouTrack [TG-197](https://tumorotek.myjetbrains.com/youtrack/issue/TG-197) : [TK] - Modèle d'import avec annotation : Plantage lors du clic sur le bouton modifier
- YouTrack [TG-198](https://tumorotek.myjetbrains.com/youtrack/issue/TG-198) : [TK] - Affichage de la liste non optimale lors de l'ouverture d'une fiche ${prelevement} ou ${echantillon} d'une collection Gatsbi
- YouTrack [TG-199](https://tumorotek.myjetbrains.com/youtrack/issue/TG-199) : [TK] - Liste ${echantillon} d'une collection Gatsbi : afficher systématiquement les colonnes Statut et Emplacement
- YouTrack [TG-200](https://tumorotek.myjetbrains.com/youtrack/issue/TG-200) : [TK] - Modification d'un ${prelevement} "Gatsbi"- écran des échantillons : plantage lors du clic sur l'entête des colonnes du tableau des échantillons
- YouTrack [TG-203](https://tumorotek.myjetbrains.com/youtrack/issue/TG-203) : [TK & Gatsbi] - Contexte ${prelevement} : gérer le champ Transporteur comme un thesaurus
- YouTrack [TG-204](https://tumorotek.myjetbrains.com/youtrack/issue/TG-204) : [TK & Gatsbi] - Contextes ${prelevement} et ${echantillon} : gérer les champs liés à la table "Collaborateur" comme un thesaurus
- YouTrack [TG-206](https://tumorotek.myjetbrains.com/youtrack/issue/TG-206) : [TK & Gatsbi] - Contexte ${prelevement} : gérer le champ "Service préleveur" à partir du thesaurus Collaborateur
- YouTrack [TG-209](https://tumorotek.myjetbrains.com/youtrack/issue/TG-209) : [TK] - ${export} ${echantillon} plantage si évènements de stockage présents
- YouTrack [TG-211](https://tumorotek.myjetbrains.com/youtrack/issue/TG-211) : [Gatsbi & TK] - Création ${prelevement} : affichage des visites non triées
- YouTrack [TG-216](https://tumorotek.myjetbrains.com/youtrack/issue/TG-216) : [TK] - ${stockage-evenement} : appliquer le filtre Gatsbi (Echantillon) sur le champ Opérateur
- YouTrack [TG-217](https://tumorotek.myjetbrains.com/youtrack/issue/TG-217) : [TK] - ${echantillon} Avoir systématiquement date de stockage et délai de stockage sur la même ligne
- YouTrack [TG-218](https://tumorotek.myjetbrains.com/youtrack/issue/TG-218) : [TK] - Création ${prelevement}, saisie informations patient : entête du tableau incorrecte
- YouTrack [TG-219](https://tumorotek.myjetbrains.com/youtrack/issue/TG-219) : [TK] - Contexte ${echantillon} par défaut : la quantité n'est pas affichée dans le tableau de l'onglet Echantillon
- YouTrack [TG-220](https://tumorotek.myjetbrains.com/youtrack/issue/TG-220) : [TK] - Liste ${prelevement} : renommer la colonne Maladie en Visite pour les collections Gatsbi
- YouTrack [TG-221](https://tumorotek.myjetbrains.com/youtrack/issue/TG-221) : [TK] - Création d'un ${prelevement} sans site intermédiaire : la popup de sélection du paramétrage échantillon n'apparaît pas.


###### Corrections dans le module Gatsbi (version 1.0.0.6)
- YouTrack [TG-155](https://tumorotek.myjetbrains.com/youtrack/issue/TG-155) : [Gatsbi] - création schéma de visite : ne proposer que les paramétrages actifs au niveau des visites
- YouTrack [TG-207](https://tumorotek.myjetbrains.com/youtrack/issue/TG-207) : [Gatsbi] - popup thesaurus : perte du tri lors de la désélection d'un élément
- YouTrack [TG-208](https://tumorotek.myjetbrains.com/youtrack/issue/TG-208) : [Gatsbi] - doublon suite à la sélection des valeurs de thesaurus, dans un cas particulier


##### Version 2.3.0.5 - Publiée le 07/11/2023
###### Corrections hors Gatsbi
- YouTrack [TK-442](https://tumorotek.myjetbrains.com/youtrack/issue/TK-442) : ${cession} en contexte sérologie : plantage lors de l'ajout multiple d'échantillons

###### Corrections dans le module Gatsbi (version 1.0.0.5)
- YouTrack [TG-170](https://tumorotek.myjetbrains.com/youtrack/issue/TG-170) : [Gatsbi] - Contexte : erreur lors de la désélection du champ "risques infectieux" précédemment visible, pour certains adhérents (bases de données mariaDb).


##### Version 2.3.0.4 - Publiée le 19/10/2023
###### Corrections hors Gatsbi
- intégration de la correction de la version 2.2.9
- YouTrack [TG-168](https://tumorotek.myjetbrains.com/youtrack/issue/TG-168) : [TK] - Imports : plantage lors du clic sur Nouveau modèle dérivés

###### Corrections dans TK pour un contexte Gatsbi
- YouTrack [TG-181](https://tumorotek.myjetbrains.com/youtrack/issue/TG-181) : [TK] - Import ${echantillon} : échec systématique à cause du champ unité de la quantité
- YouTrack [TG-182](https://tumorotek.myjetbrains.com/youtrack/issue/TG-182) : [TK] - Liste ${patient} : plantage lors du tri sur la colonne identifiant
- YouTrack [TG-183](https://tumorotek.myjetbrains.com/youtrack/issue/TG-183) : [TK] - Fiche ${patient} : erreur "doublon" quand modification du libellé d'une visite
- YouTrack [TG-187](https://tumorotek.myjetbrains.com/youtrack/issue/TG-187) : [TK] - Plantage sur la liste ${patient} en "toutes collections"
- YouTrack [TG-188](https://tumorotek.myjetbrains.com/youtrack/issue/TG-188) : [TK] - Fiche ${echantillon} : Patient vide dans bloc Prélèvement pour collection Gatsbi et patient avec uniquement un identifiant
- YouTrack [TG-192](https://tumorotek.myjetbrains.com/youtrack/issue/TG-192) : [TK] - Liste ${patient} en toutes collections, affichage de l'identifiant pour les patients anonymes "Gatsbi" pour éviter les lignes vides
- YouTrack [TG-193](https://tumorotek.myjetbrains.com/youtrack/issue/TG-193) : [TK] - Fiche ${patient} anonyme "Gatsbi", en toutes collections : affichage de l'identifiant du patient (unique dans ce cas) pour éviter un haut de fiche vide

###### Corrections dans le module Gatsbi (version 1.0.0.4)
- YouTrack [TG-184](https://tumorotek.myjetbrains.com/youtrack/issue/TG-184) : [Gatsbi] - Contexte : même valeur présente plusieurs fois sur certains thesaurus


##### Version 2.3.0.3 - Publiée le 17/07/2023
###### Corrections dans TK pour un contexte Gatsbi
- YouTrack [TG-163](https://tumorotek.myjetbrains.com/youtrack/issue/TG-163) : [TK] - ${prelevement} & ${echantillon} : filtre sur les thesaurus d'un champ lié non pris en compte
- YouTrack [TG-165](https://tumorotek.myjetbrains.com/youtrack/issue/TG-165) : [TK] - Permettre de définir une collection Gatsbi sans le niveau maladie
- YouTrack [TG-173](https://tumorotek.myjetbrains.com/youtrack/issue/TG-173) : [TK & Gatsbi] - Contexte ${prelevement} par défaut : le champ statut juridique n'est pas obligatoire
- YouTrack [TG-174](https://tumorotek.myjetbrains.com/youtrack/issue/TG-174) : [TK & Gatsbi] - Création ${echantillon} : le champ quantité défini comme obligatoire dans Gatsbi n'a pas l'astérisque rouge dans TK
- YouTrack [TG-175](https://tumorotek.myjetbrains.com/youtrack/issue/TG-175) : [TK] - Création d'un ${prelevement} / ${echantillon} : trier les paramétrages par ordre alphabétique dans la popup de sélection


###### Corrections dans le module Gatsbi (version 1.0.0.3)
- YouTrack [TG-152](https://tumorotek.myjetbrains.com/youtrack/issue/TG-152) : [Gatsbi] - Schéma de visite : en mode édition, le champ étude n'est plus affiché en gris
- YouTrack [TG-159](https://tumorotek.myjetbrains.com/youtrack/issue/TG-159) : [Gatsbi] - ${echantillon} : Supprimer le lien entre Date de stockage et délai de congélation
- YouTrack [TG-160](https://tumorotek.myjetbrains.com/youtrack/issue/TG-160) : [Gatsbi] - Contexte ${echantillon} : erreur de traduction : quantity au lieu de Quality
- YouTrack [TG-161](https://tumorotek.myjetbrains.com/youtrack/issue/TG-161) : [Gatsbi] - Contexte et Paramétrage : les noms des champs de TK sont en anglais ...
- YouTrack [TG-164](https://tumorotek.myjetbrains.com/youtrack/issue/TG-164) : [Gatsbi] - Contexte : non prise en compte en base de données d'une mise à jour de filtre de thesaurus

###### Corrections hors Gatsbi
- intégration des corrections / évolutions de la version 2.2.8
- YouTrack [TK-404](https://tumorotek.myjetbrains.com/youtrack/issue/TK-404) : Création d'un dérivé : position du curseur à l'affichage de l'écran


***
##### Version 2.2.12 - Publiée le 04/09/2025
###### Spécifique aux installations en HTTPs avec transmission des url TK (à DIAMIC par exemple)
- YouTrack [TK-623](https://tumorotek.myjetbrains.com/youtrack/issue/TK-623) : prise en compte du paramétrage HTTPs dans la construction des url des fiches prélèvements transmises aux SGL 

##### Version 2.2.11 - Publiée le 14/10/2024
###### Correction
- YouTrack [TK-568](https://tumorotek.myjetbrains.com/youtrack/issue/TK-568) : Interfaçage VisionMate : erreur lors du scan des boîtes avec mysql v8
- YouTrack [TK-569](https://tumorotek.myjetbrains.com/youtrack/issue/TK-569) : Scan de boîte pour contrôle d'une cession : en cas d'échantillon / dérivé ne faisant pas partie de la cession, popup d'avertissement vide

##### Version 2.2.10 (dernière version sans le module Gatsbi) - Publiée le 20/05/2024
###### Amélioration
- YouTrack [TK-486](https://tumorotek.myjetbrains.com/youtrack/issue/TK-486) : Interfaçage identité patient : les noms (usuel et patronymique) et le prénom transmis par l'interfaçage sont tronqués s'ils font plus de 50 caractères, pour que l'intégration dans TK se fasse correctement

##### Version 2.2.9 - Publiée le 14/09/2023
###### Corrections
- YouTrack [TK-446](https://tumorotek.myjetbrains.com/youtrack/issue/TK-446) : ${export} correction du plantage avec Mysql8 à cause de la valeur par défaut de sql_mode (pas de problème avec Mariadb)

##### Version 2.2.8 - Publiée le 17/05/2023
###### Corrections
- YouTrack [TK-322](https://tumorotek.myjetbrains.com/youtrack/issue/TK-322) : la désactivation d'un compte avec accès LDAP n'est pas prise en compte
- YouTrack [TK-333](https://tumorotek.myjetbrains.com/youtrack/issue/TK-333) : ${stockage-evenement} Sécurisation de  la gestion de l'attribut stérile lors d'un déplacement de boîte
- YouTrack [TK-358](https://tumorotek.myjetbrains.com/youtrack/issue/TK-358) : ${recherche-avancee} Plantage si saisie d'un critère sur complément diagnostic
- YouTrack [TK-368](https://tumorotek.myjetbrains.com/youtrack/issue/TK-368) : ${recherche} Mauvaise actualisation du nombre de résultats de la recherche, dans le titre au dessus de la liste
- YouTrack [TK-373](https://tumorotek.myjetbrains.com/youtrack/issue/TK-373) : ${export} ${echantillon} Heures des dates toujours à 00:00 au niveau des évènements de stockage
- YouTrack [TK-374](https://tumorotek.myjetbrains.com/youtrack/issue/TK-374) : ${administration} Initialisation TK : contexte Sérologie non proposé
- YouTrack [TK-377](https://tumorotek.myjetbrains.com/youtrack/issue/TK-377) : ${export} En toutes collections, champs d'annotation affichés plusieurs fois
- YouTrack [TK-378](https://tumorotek.myjetbrains.com/youtrack/issue/TK-378) : ${export} En toutes collections, champs d'annotation non regroupés par table d'annotation
- YouTrack [TK-379](https://tumorotek.myjetbrains.com/youtrack/issue/TK-379) : ${impression-bon-livraison} Afficher la date de mise à disposition au format anglais, si choix de la langue anglaise
- YouTrack [TK-390](https://tumorotek.myjetbrains.com/youtrack/issue/TK-390) : ${export} Correction de l'erreur "Data truncated for column 'A1_1' at row 1"
- YouTrack [TK-395](https://tumorotek.myjetbrains.com/youtrack/issue/TK-395) : ${stockage} Conteneur attribué automatiquement à des collections à tort
- YouTrack [TK-397](https://tumorotek.myjetbrains.com/youtrack/issue/TK-397) : ${stockage-evenement} Sécurisation de la modification d'un évènement de stockage, rendue impossible pour ceux créés automatiquement lors d'une cession totale ou une transformation totale
- YouTrack [TK-398](https://tumorotek.myjetbrains.com/youtrack/issue/TK-398) : popup ${stockage-evenement} Correction du titre en fonction du cas courant (création ou modification)
- YouTrack [TK-400](https://tumorotek.myjetbrains.com/youtrack/issue/TK-400) : Exécution ${recherche-complexe} Ajout de la valeur "Toutes les collections" pour afficher toutes les requêtes quelque soit la collection de création (comme c'était le cas sur la version 2.1.4)
- YouTrack [TK-402](https://tumorotek.myjetbrains.com/youtrack/issue/TK-402) : ${export} ${cession} impossible pour certaines installations mysql version 8

###### Améliorations
- YouTrack [TK-342](https://tumorotek.myjetbrains.com/youtrack/issue/TK-342) : ${administration} Création d'une collection : trier la liste des utilisateurs par ordre alphabétique
- YouTrack [TK-365](https://tumorotek.myjetbrains.com/youtrack/issue/TK-365) : Amélioration pour faciliter la saisie des heures, sur les champs de type date+heure
- YouTrack [TK-382](https://tumorotek.myjetbrains.com/youtrack/issue/TK-382) : ${export} Pose d'un index sur la table OBJET_NON_CONFORME
- YouTrack [TK-383](https://tumorotek.myjetbrains.com/youtrack/issue/TK-383) : Page d'accueil : le bloc "nouvelles fonctionnalités" ne propose plus qu'un lien vers le site statique lié à la version installée
- YouTrack [TK-399](https://tumorotek.myjetbrains.com/youtrack/issue/TK-333) : ${stockage-evenement} Optimisation du temps de création (pose d'un index)

***

##### Version 2.3.0.2 - Publiée le 08/03/2023
- Adaptations pour le module Gatsbi (version 1.0.0.2, publiée le 08/03/2023)

***

##### Version 2.2.7 - Publiée le 08/03/2023
###### Correction
- YouTrack [TK-357](https://tumorotek.myjetbrains.com/youtrack/issue/TK-357) : ${export} ${patient} Barre d'avancement bloquée à 0 %

***

##### Version 2.2.6 - Publiée le 29/09/2022
###### Adaptation pour projet IRELEC - CHU Grenoble
- YouTrack [TK-339](https://tumorotek.myjetbrains.com/youtrack/issue/TK-339) : ROBOT Grenoble - accès bouton "Stockage automatisé" et "Déstockage automatisé"

***

##### Version 2.2.5 - Publiée le 06/07/2022
###### Corrections
- YouTrack [TK-330](https://tumorotek.myjetbrains.com/youtrack/issue/TK-330) : ${prelevement} Saisie d'un ${prelevement} en contexte sérologique : ajout de l'aide à la saisie du statut juridique comme pour le contexte anapath
- YouTrack [TK-328](https://tumorotek.myjetbrains.com/youtrack/issue/TK-328) : ${export} Mauvaise gestion de l'anonymisation pour les profils "administrateur de collections" 
- YouTrack [TK-313](https://tumorotek.myjetbrains.com/youtrack/issue/TK-313) : ${administration} Conteneurs partagés : mauvaise prise en compte de la restriction de stockage à l'administrateur - déplacements bloqués à tort
- YouTrack [TK-314](https://tumorotek.myjetbrains.com/youtrack/issue/TK-314) : ${administration} Conteneurs partagés : mauvaise prise en compte de la restriction de stockage à l'administrateur - problème d'affichage des conteneurs
- YouTrack [TK-320](https://tumorotek.myjetbrains.com/youtrack/issue/TK-320) : ${export} Plantage systématique lors des exports en "Toutes collections".
- YouTrack [TK-321](https://tumorotek.myjetbrains.com/youtrack/issue/TK-321) : ${export} Amélioration d'un message d'erreur pour le rendre plus parlant.
- YouTrack [TK-325](https://tumorotek.myjetbrains.com/youtrack/issue/TK-325) : ${administration} Fiche Plateforme : tri des conteneurs par ordre alphabétique du nom
- YouTrack [TK-326](https://tumorotek.myjetbrains.com/youtrack/issue/TK-326) : ${administration} Fiche Collection (mode édition) : dans la liste déroulante "assigner un conteneur", tri par ordre alphabétique du nom des conteneurs

***

##### Version 2.2.3-fix305 - Publiée le 21/09/2021
###### Corrections
- YouTrack [TK-305](https://tumorotek.myjetbrains.com/youtrack/issue/TK-305)
- YouTrack [TK-302](https://tumorotek.myjetbrains.com/youtrack/issue/TK-302)
- YouTrack [TK-299](https://tumorotek.myjetbrains.com/youtrack/issue/TK-299)

***

##### Version 2.2.3 - Publiée le 09/06/2021
###### Nouveautés
- YouTrack [TKB-4](https://tumorotek.myjetbrains.com/youtrack/issue/TKB-4) : ${prelevement} Amélioration de la signification : congélation à l'arrivé à la biothèque
- YouTrack [TK-14](https://tumorotek.myjetbrains.com/youtrack/issue/TK-14) : ${administration} Evolution de la partie Numérotation
- YouTrack [TK-61](https://tumorotek.myjetbrains.com/youtrack/issue/TK-61) : ${impression-modele-doc} Pouvoir créer un modèle de document DOCx contenant des placeholders (clé) correspondants des champs et les remplacer par leur valeur à l'impression.
- YouTrack [TK-98](https://tumorotek.myjetbrains.com/youtrack/issue/TK-98) : ${annotation-champ-calcule} Mise en place des champs calculés.
- YouTrack [TK-110](https://tumorotek.myjetbrains.com/youtrack/issue/TK-110) : ${statistiques} Amélioration de la partie Statistiques/Indicateurs
- YouTrack [TK-119](https://tumorotek.myjetbrains.com/youtrack/issue/TK-119) : ${administration} Pouvoir affecter à plusieurs collections une même table d'annotation
- YouTrack [TK-160](https://tumorotek.myjetbrains.com/youtrack/issue/TK-160) : ${cession} Cessions de type Traitement permettant un retour d'objets cédés sous forme de produits dérivés
- YouTrack [TK-172](https://tumorotek.myjetbrains.com/youtrack/issue/TK-172) : Afficher les actions du super utilisateur dans l'historique
- YouTrack [TK-196](https://tumorotek.myjetbrains.com/youtrack/issue/TK-196) : Implémentation du contexte Sérologie
- YouTrack [TK-199](https://tumorotek.myjetbrains.com/youtrack/issue/TK-199) : Choisir la température ou mettre la température de transport par défaut dans un évènement de stockage lié à une cession
- YouTrack [TK-200](https://tumorotek.myjetbrains.com/youtrack/issue/TK-200) : ${administration} Ajouter des accès utilisateur depuis l'onglet Administration > Collection
- YouTrack [TK-201](https://tumorotek.myjetbrains.com/youtrack/issue/TK-201) : Ajouter les champs annotations / maladie dans l'impression des étiquettes paramétrables
- YouTrack [TK-203](https://tumorotek.myjetbrains.com/youtrack/issue/TK-203) : Pouvoir ajouter un logo et un message d'accueil sur la page de login
- YouTrack [TK-210](https://tumorotek.myjetbrains.com/youtrack/issue/TK-210) : Possibilité de choisir le mode d'authentification à la création d'un compte utilisateur

###### Corrections
- YouTrack [TK-111](https://tumorotek.myjetbrains.com/youtrack/issue/TK-111) : ${statistiques} Modifier le libellé DGOS... en Totaux des prélèvements
- YouTrack [TK-155](https://tumorotek.myjetbrains.com/youtrack/issue/TK-155) : Correction de la fonctionnalité de déplacement de prélèvement/échantillon/dérivé de collection afin de mettre à jour les liens vers les fichiers associés
- YouTrack [TK-159](https://tumorotek.myjetbrains.com/youtrack/issue/TK-159) : Suppression de l'erreur au remplissage d'un composant datebox au format d/M/yy.
- YouTrack [TK-173](https://tumorotek.myjetbrains.com/youtrack/issue/TK-173) : ${statistiques} Renommer les indicateurs MERRI en enlevant la notion DGOS
- YouTrack [TK-204](https://tumorotek.myjetbrains.com/youtrack/issue/TK-204) : Il manque des pastilles de couleur lors de l'impression du contenu d'une boîte

***

##### Version 2.1.4 - Publiée le 29/01/2018
###### Nouveautés
- YouTrack [TK-78](https://tumorotek.myjetbrains.com/youtrack/issue/TK-78) : Amélioration de Liquibase pour faciliter la mise à jour de la base de données

###### Corrections
- YouTrack [TK-58](https://tumorotek.myjetbrains.com/youtrack/issue/TK-58) : \[ANNOTATIONS] Les annotations boolean OBLIGATOIRES sans valeur par défaut se mettent quand même à TRUE à l'enregistrement.
- YouTrack [TK-62](https://tumorotek.myjetbrains.com/youtrack/issue/TK-62) : \[Impression] BUG Impression Patient
- YouTrack [TK-74](https://tumorotek.myjetbrains.com/youtrack/issue/TK-74) : \[RECHERCHE] Affichage: NullPointer à l'ajout de colonnes si pas de sélections de champs.
- YouTrack [TK-76](https://tumorotek.myjetbrains.com/youtrack/issue/TK-76) : \[LABELS] Label manquant pour Echantillon Température de Stockage
- YouTrack [TK-79](https://tumorotek.myjetbrains.com/youtrack/issue/TK-79) : \[STOCKAGE] Création d'un service à partir de la fiche de conteneur (aide à la saisie) si pas d'établissement -> IndexOutOfBounds
- YouTrack [TK-83](https://tumorotek.myjetbrains.com/youtrack/issue/TK-83) : \[HISTORIQUE] Erreur si aucune date renseignée

***

##### Version 2.1.3 - Publiée le 09/01/2018
###### Corrections
- YouTrack [TKB-3](https://tumorotek.myjetbrains.com/youtrack/issue/TKB-3) : La suppression d'une cession depuis la liste de ces dernières bloque les échantillons concernés dans le statut RESERVE
- YouTrack [TK-64](https://tumorotek.myjetbrains.com/youtrack/issue/TK-64) : Les annotations de cession ne se déverrouillent pas quand on fait une nouvelle cession  

***

##### Version 2.1.2 - Publiée le 02/01/2018
###### Corrections
- YouTrack [TKB-1](https://tumorotek.myjetbrains.com/youtrack/issue/TKB-1) : La recherche ne fonctionne pas sur les ID de cession  
- YouTrack [TKB-2](https://tumorotek.myjetbrains.com/youtrack/issue/TKB-2) : La recherche de date dans les annotations sur les dérivés ne fonctionne pas  
- YouTrack [TK-47](https://tumorotek.myjetbrains.com/youtrack/issue/TK-47) : Erreurs sur les propriétés d'internationalisation  
- YouTrack [TK-48](https://tumorotek.myjetbrains.com/youtrack/issue/TK-48) : Erreur quand on veut faire une recherche complexe sur la date du consentement juridique
- YouTrack [TK-68](https://tumorotek.myjetbrains.com/youtrack/issue/TK-68) : \[TK-DIAMIC] Erreur lors de la création d'un UDM Q05: Unsolicited display update message quand on est au mois de Janvier

***

##### Version 2.1.1  
25/01/2017  
Interfacage robot IRELEC: ajout emetteur fichier tabulé (package: storageRobot) + paramétrage Camel.  
13/02/2017  
InterfacageParsingUtils getValueFromEmplacement aucune valeur enregistrée si ""  
10/03/2013  
Premiers développements couche service prelechansManager + tests d'integration en vue de la livraison d'un formulaire unique permettant l'enregistrement minimaliste d'un dossier complet patient/prelevement/echantillons  
10/05/2017  
AnnotationValeur formateAnnotationValeur prend en compte formatage si annotation type fichier (affichage recherche complexe)  
12/06/2017  
refactorisation code + correctifs + tests sur les méthodes de revert objects lors de suppression, refus, retrait echantillon/dérivé d'une cession totale.  
15/06/2017  
FicheEtiquetteModale getPremierNumeroTube() <= getDernierNumeroTube sinon bug quand impression incrementation 1 à 1 (Boudot Grenoble)  

***

##### Version 2.1  
04/04/2016  
Contrôle doublons élevés à la PF pour entités Prelevement/Echantillon/ProdDerive/Cession  
16/04/2016  
Profil devient archivable et géré par PF  
Ajout liste utilisateurs + banque, cliquable + filtre affichage sur état archivé dans FicheProfil.zul  
Ajout lien cliquable vers Administration>Profil dans FicheBanque.zul  + filtre affichage sur état archivé utilisateur  
Correction Bug FichePlateforme InitEditableMode pfs empty where superadmin  
20/05/2016  
Correction FicheTerminale.getDroitProdDeriveConsultation superadmin  
Correction NullPointerException FicheProdDeriveEdit.onClick$operateurAideSaisieDerive si banqueProprietaire == null  
27/07/2016  
Thermofischer barcode 2D: liste contenu, recherche boite par code, stockage/déstockage/déplacement à partir de la boite, validations contenus  
02/12/2016  
CodeAssigneEditableGrid fix codebox.onBlur / validate.onClick problem (L. Milian CHU BDX)  
09/12/2016  
Prelevement RowRenderer message onClickDossierExt pour appeler dossier externe depuis la liste  
30/12/2016  
ImportDossierExterneModale: onClickImporter Ajout checkEchans pour avertir lorsqu'aucun échantillon n'est sélectionné (N. Dufay)  
InterfacagesParsingUtilsImpl: getValueFromEmplacement: Vérifie que la valeur retournée n'est pas une suite d'espaces, return null si oui  

***

##### Version 2.0.13.3  
14/10/2016  
Merge Impression JScript from branche 2.1  
Correction stream = null cause AsbtractFicheEditController updateObjectWithAnnots() clearValeurLists(false)  
07/11/2016  
Modification ImprimanteModeleModale pour prise en charge BarcodeByJS  
Ajout \r dans la printJSCRIPT + ligne vide à la fin du fichier.  
ComponentPrinter.printRaw remplacement outpustream.write(byte[]) par writeBytes  
01/01/2017  
Export code assigne mysql group_concat order by ca.ordre  
23/03/2017  
Correction import dérivés batch parent=null (pas transformation)  
Modification DerivesImportBatches et ImportManagerImpl pour gérer parent = null   

***

##### Version 2.0.13.2  
30/05/2016  
Onglet connexion quand profil désactive PrelevementTab MainTabbox.initFirstTab (D. Desigaux IRCM)  
Premier onglet accessible quand updateSelectedBanque MainWindow.setStartingPanel  
01/06/2016  
Methode translateBoolValue jamais accessible dans setPropertyForImportColonne cause matches boolean  
02/06/2016  
Import thesaurus multiple annotations  
15/06/2016  
Modification EchantillonManager.checkEmplacementDerive en checkEmplacementOccupied pour elargir verification occupation emplacement aux echantillons également  
Modification ProdDeriveManager.checkEmplacementDerive en checkEmplacementOccupied pour elargir verification occupation emplacement aux dérivés également  
Gestion revert statut stockage + emplacement FicheMultiEchantillons et FicheMultiProdDerive createNewObjectet updateObject en cas rollback transaction.  
Si Rollback erreur stockage, met à jour le TkObjet concerné pour être restockable.  
24/07/2016  
Modification Export.closeAll()  getConnection.Rollback pour éviter Dead lock sur table OPERATION lors click Cancel sur ProgressBarComponent (bien que blocage soit non reproduit)  
28/07/2016  
AnnotationComponent.setAnnotationValeurFichier Remplacement InputStream par AMedia car Stream ne se ferment pas, et erreur observée par C. Avignon lors de l'ouverture d'une centaine de fichier SocketException too many open files.  
01/08/2016  
formatImpressionHtml.xsl remplacement &amp;&nbsp; en &#160; pour impression HMTL7  
28/09/2016  
AbstractObjectTabController postIdsToOtherEntiteTab nettoie doublons ids venant de resultat recherche complexe (Vergely Nîmes + Schummer Grenoble)  

***

##### Version 2.0.13.1  
25/02/2016  
Traçage consultation des dossiers externes  
09/03/2016  
Ajout x-scrollbar terminale et terminale type grande largeur  
10/03/2016  
Ajout flexibilité horizontale tous champs raison non-conformités (B. Leveaux VIROBIOTEC)  
Ajout icônes impact + nonconfs dans tableaux échantillons/dérivés cessions consultation/édition  
16/03/2016  
Correction bug 'Objets associés' CorrespondanceIdManager.execTypedQuery: utilisation HashSet pour éviter doublons ids pour grandes listes (G. Schummer - SEPAGES)  
21/03/2016  
BIOCAP export ajout ligne intermédiaire dans ResulsetToExcel.java  
22/03/2016  
Ajout contrainte ConstWordNoPunct pour application sur noms conteneurs/enceintes/terminales afin d'éviter l'utilisation du '.'  
30/03/2016  
Correction double-click selectPatientModale 'not unique id page'  
Correction CodesController.getSelectedParentNodeFromBrowser si destruction CodeBrowser  
12/05/2016  
Correction export anonymisé C. Girard ResultSetToExcel.writeCell force cellType à Varchar  

***

##### Version 2.0.13  
05/11/2015  
Ajout température stockage dans champEntite pour recherche avancee + complexe (affichage + critere)  
23/11/2015  
Recherche thesaurus multiple risque + patient etat + sexe + annotation  
25/11/2015  
Assistant consentement déja utilisés lors de la création modification/prélèvement  
02/12/2015  
Dessins emplacement: remplacement Img par EmplacementDiv (pile de Div) permettant l'ajout d'un calque coloré fonction du statut de l'objet  
18/12/2015  
Correction Import patient ajout getExistingPatientManager setAllPropertiesForPatient (3B Pereira + Mao)  
21/12/2015  
Correction deleteItem droit isCanDelete AsbtractListController.disableObjetsSelectionItemsdisableObjetsSelectionItems  
03/01/2016  
Ajout Index PATIENT_SIP(NIP) suite à faible performance observée lors récupération 700 000 fichiers HCLs.   
07/01/2016  
Ajout Schedule Spring ExpireAccountScheduler + UtilisaterManager.archiveScheduledUtilisateursManager (modification UtilisateurDao.findByTimeoutBefore)  
22/02/2016  
Correction update Patient onglet List après fusion  
24/02/2016  
Modification interfacage SGL pour intégration echantillon lors import du dossier + non suppression dossier si validation depuis onglet Prélèvement  

***

##### Version 2.0.12b1  
31/07/2015  
Choix du séparateur dans code échantillon/dérivés  
modifications multiples fichier + recherche fichier  
Recherche patient état (sauf depuis Recherche avancée dérivé)  
Ajout NIP dans ListePrelevementRowRendere  
09/09/2015  
Correction modification multiple + effacement non conformités (FicheModifMultiEchantillon, FicheModifMultiPrelevement, FicheModifMultiProdDerive)  
15/10/2015  
Distinction de l'export de type texte pour augmenter le nombre de caractères exportés (demande PELICAN)  
Export.java + export_mysql.sql  
!! Non testé sous Oracle !!  
02/11/2015  
ActiveDirectory Authentification avec expiration compte TK associé (SelectBanqueController.InitWindow)  

***

##### Version 2.0.12  
Import en modification PRELEVEMENT + PATIENT pour projet PELICAN  
16/02/2015  
Refactoring creation derive List Manager  
Import derives derives  

***

##### Version 2.0.11  
Modification générale du système de gestion des fichiers (annotations et CR_ANAPATH) associés.  
27/01/2015  
Modification taille varchar(50) PROD_DERIVE code labo  
Modification taille varchar(20) CONTENEUR piece  
09/02/2015  
Intégration impression RAW Socket & Driver ZPL  

***

##### Version 2.0.10.6  
15/12/2014  
Correction CHAMP_ENTITE ConsentDate type = DATE (Jean-Baptiste GAILLARD CHU Nimes)  
18/12/2014  
Import: import formules format xlsx   
07/01/2015  
Import: choix du feuillet  
12/01/2015  
Correction export nb derives PRELVEMENT/ECHANTILLON/DERIVE (B. Massemin)  
Ajout '=' alphanum validation MOTREGEXP ValidationUtilities  
19/01/2015  
Correction action.historique OperationRenderer l.65 utilisateur_peut être null!  

***

##### Version 2.0.10.5  
Date: 20/11/2014 svn 1542  
Correction opération Destockage seulement validation statut EPUISE dans FicheCessionEdit.  
Export BIOCAP  
01/12/2014 svn 1544  
Etiquettes codes-barres -> 33 chars  
Export cession modification ordre colonne quantite demandée  
02/12/2014  
Correction Export Annotations Dérivés RestrictTableModale getTables  
03/12/2014  
Correction bug ORA-01795 CorrespondanceIdManager execTypedQuery() TypeQuery sur liste toujours < 1000  
Mise à jour des accès catalogues en toutes collections si toutes les collections y ont accès  
04/12/2014  
Correction Export GSO Type echantillon et 022 : TYPE_EVENT export totalité champ (xx : xxxx)  

***

##### Version 2.0.10.4  
Date: 14/11/2014 svn: 1541  
Modifications nulls et taille varchar de champs dans CONTRAT, CESSION, CONTENEUR suite   
à des problèmes rencontrés dans la récupération des données sigbio-bt5 pour le CHU de Nantes  
Date: 18/11/2014  
Finalisation de l'émission des messages lors de l'enregistrement/modification/import   
de prélèvements dans l'interfacage DME demandé par le centre Eugene Marquis de Rennes.   

***

##### Version 2.0.10.3  
Date 10/10/2014 svn: 1537  
Correction recherche annotation numérique dérivé FicheRechercheAvancee  
Ajout de l'interface DME + ConnexionUtils recepteurs  
Ordre échantillons stockage (NEUROBIOTEC)  
Gestion \n modification in-line code échantillons (NEUROBIOTEC)  
Date 17/10/2014  
CorrespondanceManager recupEntiteViaDautres l162 Hibernate.getClass à cause de lazy loading  

***

##### Version 2.0.10.2  
Date 10/09/2014 svn : 1530  
Ajout type Echantillon Copeau (Blandine Massemin)  
Correction affichage des annotations hflex + div remplace grid (Christophe Avignon)  

***

##### Version 2.0.10.1  
Date 10/09/2014 svn : 1529  
Correction Cession dérivé n'ayant unité quantité spécifiée (Bug remonté par Blandine Massemin)  
Ajout des unités discretes à la quantité des dérivés  