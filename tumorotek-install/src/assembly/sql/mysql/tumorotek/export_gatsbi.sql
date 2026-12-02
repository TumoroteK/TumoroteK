-- delimiter &&

DROP FUNCTION IF EXISTS `is_chp_visible`&&

CREATE FUNCTION `is_chp_visible`(p_chp_id INTEGER, p_etude_id INTEGER)
  RETURNS VARCHAR(100)
DETERMINISTIC
READS SQL DATA

BEGIN
    -- il faut gérer le cas des études pour lesquelles aucun contexte n'est défini pour le type (Patient, Prelevement, Echantillon)
    -- correspondant au champ_id passé en paramètre. Dans ce cas, TK considère que tous les champs sont visibles.
    -- pour forcer la requête à ramener quelque chose dans ce cas, passage par une sous-requête qui ramène forcément quelque chose pour l'étude courante, jointe à gauche
    -- avec la requête qui récupère la visibilité quand le contexte est défini
    -- le cast permet de transformer le bit type du "booléen" visible en un entier
	 SET @test = (SELECT ifnull(info_visible.visible, 1) AS visible FROM
 					(SELECT etude_id FROM GATSBI_ETUDE  WHERE ETUDE_ID = p_etude_id) AS etude 
 					LEFT OUTER JOIN 
 					(SELECT ec.etude_ID, cast(cce.visible AS UNSIGNED) AS visible FROM GATSBI_ETUDE_CONTEXTE ec INNER JOIN GATSBI_CONTEXTE_CHAMP_ENTITE cce ON ec.CONTEXTE_ID=cce.CONTEXTE_ID 
 						WHERE cce.CHAMP_ENTITE_ID = p_chp_id AND ec.ETUDE_ID = p_etude_id) AS info_visible
 					ON etude.etude_id = info_visible.etude_id);

	RETURN @test;

END&&


DROP PROCEDURE IF EXISTS `create_tmp_patient_table_gatsbi`&&
CREATE PROCEDURE `create_tmp_patient_table_gatsbi`(IN etude_id INTEGER)
  BEGIN

    DROP TEMPORARY TABLE IF EXISTS TMP_PATIENT_EXPORT;
    
    SET @sql = CONCAT('CREATE TEMPORARY TABLE TMP_PATIENT_EXPORT (',
		'PATIENT_ID int(10), ',
		'IDENTIFIANT varchar(20), ', 	
	    IF ((is_chp_visible(2, etude_id)), 'NIP varchar(20), ', ''),
	    IF ((is_chp_visible(4, etude_id)), 'NOM_NAISSANCE varchar(50), ', ''),
	    IF ((is_chp_visible(3, etude_id)), 'NOM varchar(50), ', ''),
	    IF ((is_chp_visible(5, etude_id)), 'PRENOM varchar(50), ', ''),
	    IF ((is_chp_visible(6, etude_id)), 'SEXE char(3), ', ''),
	    IF ((is_chp_visible(7, etude_id)), 'DATE_NAISSANCE date, ', ''),
	    IF ((is_chp_visible(8, etude_id)), 'VILLE_NAISSANCE varchar(100), ', ''),
	    IF ((is_chp_visible(9, etude_id)), 'PAYS_NAISSANCE varchar(100), ', ''),
	    IF ((is_chp_visible(10, etude_id)), 'PATIENT_ETAT char(10), ', ''),
	    IF ((is_chp_visible(11, etude_id)), 'DATE_ETAT date, DATE_DECES date, ', ''),
	    IF ((is_chp_visible(227, etude_id)), 'MEDECIN_PATIENT varchar(300), ', ''),
	   'NOMBRE_PRELEVEMENT int(4), 
        DATE_HEURE_SAISIE    datetime,
        UTILISATEUR_SAISIE   varchar(100),
        MALADIE_ID           varchar(100),
        PRIMARY KEY (PATIENT_ID)
		) ENGINE = MYISAM, default character SET = utf8');
        
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

END&&

DROP PROCEDURE IF EXISTS `fill_tmp_table_patient_gatsbi`&&
CREATE PROCEDURE `fill_tmp_table_patient_gatsbi`(IN pat_id INTEGER, IN banque_id INTEGER, IN etude_id INTEGER)
  BEGIN

	-- /!\ il ne faut pas mettre de retour chariot après la condition du is_chp_visible
	-- car celui-ci est interprété comme un 0 qui est concaténé donc la requête construite n'est plus valide 
	-- (pb rencontré après la condition (is_chp_visible(227, etude_id)... 
    SET @sql = CONCAT('INSERT INTO TMP_PATIENT_EXPORT SELECT ',
    	'p.patient_id, ', 
    	'pi.identifiant, ',
    	IF ((is_chp_visible(2, etude_id)), 'p.nip, ', ''),
		IF ((is_chp_visible(4, etude_id)), 'p.nom_naissance, ', ''),
		IF ((is_chp_visible(3, etude_id)), 'p.nom, ', ''),
		IF ((is_chp_visible(5, etude_id)), 'prenom, ', ''),
		IF ((is_chp_visible(6, etude_id)), 'sexe, ', ''),
		IF ((is_chp_visible(7, etude_id)), 'date_naissance, ', ''),
		IF ((is_chp_visible(8, etude_id)), 'ville_naissance, ', ''),
		IF ((is_chp_visible(9, etude_id)), 'pays_naissance, ', ''),
		IF ((is_chp_visible(10, etude_id)), 'patient_etat, ', ''),
		IF ((is_chp_visible(11, etude_id)), 'date_etat, date_deces, ', ''),
		IF ((is_chp_visible(227, etude_id)), CONCAT('LEFT((SELECT GROUP_CONCAT(c.nom) FROM PATIENT_MEDECIN pm 
				JOIN COLLABORATEUR c WHERE pm.COLLABORATEUR_ID = c.COLLABORATEUR_ID AND pm.PATIENT_id = ', pat_id, '), 200), '), ''),
		'(SELECT count(*) FROM PRELEVEMENT pr INNER JOIN MALADIE m WHERE pr.maladie_id = m.maladie_id AND m.patient_id = ', pat_id, '),
	    (SELECT op.date_ FROM OPERATION op WHERE op.OPERATION_TYPE_ID = 3 AND op.entite_id = 1 AND op.objet_id = ', pat_id, '),
        (SELECT ut.login FROM UTILISATEUR ut JOIN OPERATION op ON ut.utilisateur_id = op.utilisateur_id WHERE op.OPERATION_TYPE_ID = 3 AND op.entite_id = 1 AND op.objet_id = ', pat_id, '),
        LEFT((SELECT GROUP_CONCAT(maladie_id) FROM MALADIE m WHERE m.patient_id = ', pat_id, '), 100) 
    	FROM PATIENT p JOIN PATIENT_IDENTIFIANT pi on p.patient_id = pi.patient_id WHERE p.patient_id = ', pat_id, ' AND pi.banque_id = ', banque_id);
    
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

END&&

DROP PROCEDURE IF EXISTS `create_tmp_anonyme_table_gatsbi`&&
CREATE PROCEDURE `create_tmp_anonyme_table_gatsbi`(IN etude_id INTEGER)
  BEGIN

    DROP TEMPORARY TABLE IF EXISTS TMP_PATIENT_EXPORT;
    
    SET @sql = CONCAT('CREATE TEMPORARY TABLE TMP_PATIENT_EXPORT (',
      	'PATIENT_ID int(10), ',
		'IDENTIFIANT varchar(20), ', 	
	    IF ((is_chp_visible(6, etude_id)), 'SEXE char(3), ', ''),
	    IF ((is_chp_visible(7, etude_id)), 'DATE_NAISSANCE date, ', ''),
	    IF ((is_chp_visible(8, etude_id)), 'VILLE_NAISSANCE varchar(100), ', ''),
	    IF ((is_chp_visible(9, etude_id)), 'PAYS_NAISSANCE varchar(100), ', ''),
	    IF ((is_chp_visible(10, etude_id)), 'PATIENT_ETAT char(10), ', ''),
	    IF ((is_chp_visible(11, etude_id)), 'DATE_ETAT date, DATE_DECES date, ', ''),
	    IF ((is_chp_visible(227, etude_id)), 'MEDECIN_PATIENT varchar(300), ', ''),
      	'NOMBRE_PRELEVEMENT int(4),
      	DATE_HEURE_SAISIE  datetime,
	    UTILISATEUR_SAISIE varchar(100),
	    MALADIE_ID         varchar(100),
	    PRIMARY KEY (PATIENT_ID)
	  	) ENGINE = MYISAM, default character SET = utf8');
        
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

END&&

DROP PROCEDURE IF EXISTS `fill_tmp_anonyme_table_gatsbi`&&
CREATE PROCEDURE `fill_tmp_anonyme_table_gatsbi`(IN pat_id INTEGER, IN banque_id INTEGER, IN etude_id INTEGER)
  BEGIN

	-- /!\ il ne faut pas mettre de retour chariot après la condition du is_chp_visible si la suite n'est pas entre ' ' (appel d'une function)
	-- car le retour chariot est interprété comme un 0 qui est concaténé. La requête construite n'est donc plus valide 
	-- (pb rencontré après la condition (is_chp_visible(227, etude_id) qui appelle une function...) 
    SET @sql = CONCAT('INSERT INTO TMP_PATIENT_EXPORT SELECT ',
    	'p.patient_id, ', 
    	'pi.identifiant, ',
		IF ((is_chp_visible(6, etude_id)), 'sexe, ', ''),
		IF ((is_chp_visible(7, etude_id)), 'date_naissance, ', ''),
		IF ((is_chp_visible(8, etude_id)), 'ville_naissance, ', ''),
		IF ((is_chp_visible(9, etude_id)), 'pays_naissance, ', ''),
		IF ((is_chp_visible(10, etude_id)), 'patient_etat, ', ''),
		IF ((is_chp_visible(11, etude_id)), 'date_etat, date_deces, ', ''),
		IF ((is_chp_visible(227, etude_id)), CONCAT('LEFT((SELECT GROUP_CONCAT(c.nom) FROM PATIENT_MEDECIN pm 
				JOIN COLLABORATEUR c WHERE pm.COLLABORATEUR_ID = c.COLLABORATEUR_ID AND pm.PATIENT_id = ', pat_id, '), 200), '), ''),
		'(SELECT count(*) FROM PRELEVEMENT pr INNER JOIN MALADIE m WHERE pr.maladie_id = m.maladie_id AND m.patient_id = ', pat_id, '),
	    (SELECT op.date_ FROM OPERATION op WHERE op.OPERATION_TYPE_ID = 3 AND op.entite_id = 1 AND op.objet_id = ', pat_id, '),
        (SELECT ut.login FROM UTILISATEUR ut JOIN OPERATION op ON ut.utilisateur_id = op.utilisateur_id WHERE op.OPERATION_TYPE_ID = 3 AND op.entite_id = 1 AND op.objet_id = ', pat_id, '),
        LEFT((SELECT GROUP_CONCAT(maladie_id) FROM MALADIE m WHERE m.patient_id = ', pat_id, '), 100) 
    	FROM PATIENT p JOIN PATIENT_IDENTIFIANT pi on p.patient_id = pi.patient_id WHERE p.patient_id = ', pat_id, ' AND pi.banque_id = ', banque_id);
      	    
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

END&&

DROP PROCEDURE IF EXISTS `create_tmp_maladie_table_gatsbi`&&
CREATE PROCEDURE `create_tmp_maladie_table_gatsbi`(IN etude_id INTEGER)
  BEGIN

    DROP TEMPORARY TABLE IF EXISTS TMP_MALADIE_EXPORT;
        
    SET @sql = CONCAT('CREATE TEMPORARY TABLE TMP_MALADIE_EXPORT (', 
      'LIBELLE varchar(1000),',
      'DATE_VISITE varchar(1000),',
	  IF ((is_chp_visible(18, etude_id)), 'CODE_MALADIE varchar(1000), ', ''),
	  IF ((is_chp_visible(19, etude_id)), 'DATE_DIAGNOSTIC varchar(1000), ', ''),
      'PATIENT_ID int(10),
      PRIMARY KEY (PATIENT_ID),
      INDEX (PATIENT_ID)
    ) ENGINE = MYISAM, default character SET = utf8');
        
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

END&&

-- delimiter &&

DROP PROCEDURE IF EXISTS `fill_tmp_table_maladie_gatsbi`&&
CREATE PROCEDURE `fill_tmp_table_maladie_gatsbi`(IN pat_id INTEGER, IN etude_id INTEGER)
  BEGIN
    SET @sql = CONCAT('INSERT INTO TMP_MALADIE_EXPORT SELECT ', 
		'LEFT(GROUP_CONCAT(libelle SEPARATOR " ; "), 200), ',
    	'LEFT(GROUP_CONCAT(date_debut SEPARATOR " ; "), 200), ',
		IF ((is_chp_visible(18, etude_id)), 'LEFT(GROUP_CONCAT(code SEPARATOR " ; " ), 200), ', ''),
        IF ((is_chp_visible(19, etude_id)), 'LEFT(GROUP_CONCAT(date_diagnostic SEPARATOR " ; "), 200), ', ''),
        'patient_id
    FROM MALADIE
    WHERE patient_id = ', pat_id,  ' group by patient_id');
  
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

END&&


DROP PROCEDURE IF EXISTS `create_tmp_prelevement_table_gatsbi`&&
CREATE PROCEDURE `create_tmp_prelevement_table_gatsbi`(IN etude_id INTEGER)
  BEGIN

    DROP TEMPORARY TABLE IF EXISTS TMP_PRELEVEMENT_EXPORT;
    
    SET @sql = CONCAT('CREATE TEMPORARY TABLE TMP_PRELEVEMENT_EXPORT (',
		'PRELEVEMENT_ID int(10), ',
		'BANQUE varchar(300), ',
		'CODE varchar(50), ', 
	    IF ((is_chp_visible(45, etude_id)), 'NUMERO_LABO varchar(50), ', ''),
	    IF ((is_chp_visible(24, etude_id)), 'NATURE varchar(200), ', ''),
	    IF ((is_chp_visible(274, etude_id)), 'PROTOCOLES varchar(200), ', ''),
	    IF ((is_chp_visible(277, etude_id)), 'ISSU_SOIN boolean, ', ''),	    
	    IF ((is_chp_visible(30, etude_id)), 'DATE_PRELEVEMENT datetime, ', ''),
	    IF ((is_chp_visible(31, etude_id)), 'PRELEVEMENT_TYPE varchar(200), ', ''),
	    IF ((is_chp_visible(47, etude_id)), 'STERILE boolean, ', ''),
	    IF ((is_chp_visible(249, etude_id)), 'RISQUE varchar(200), ', ''),
	    IF ((is_chp_visible(256, etude_id)), 'CONFORME_ARRIVEE boolean, RAISON_NC_TRAITEMENT varchar(1000), ', ''),
	    IF ((is_chp_visible(29, etude_id)), 'ETABLISSEMENT varchar(100), SERVICE_PRELEVEUR varchar(100), ', ''),
	    IF ((is_chp_visible(28, etude_id)), 'PRELEVEUR varchar(100), ', ''),
	    IF ((is_chp_visible(32, etude_id)), 'CONDIT_TYPE varchar(200), ', ''),
	    IF ((is_chp_visible(34, etude_id)), 'CONDIT_NBR int(11), ', ''),
	    IF ((is_chp_visible(33, etude_id)), 'CONDIT_MILIEU varchar(200), ', ''),
	    IF ((is_chp_visible(26, etude_id)), 'CONSENT_TYPE varchar(200), ', ''),
	    IF ((is_chp_visible(27, etude_id)), 'CONSENT_DATE date, ', ''),
	    IF ((is_chp_visible(275, etude_id)), 'COMPLEMENT_DIAGNOSTIC varchar(300), ', ''),
	    IF ((is_chp_visible(35, etude_id)), 'DATE_DEPART datetime, ', ''),
	    IF ((is_chp_visible(36, etude_id)), 'TRANSPORTEUR varchar(50), ', ''),
	    IF ((is_chp_visible(37, etude_id)), 'TRANSPORT_TEMP DECIMAL(12, 3), ', ''),
	    IF ((is_chp_visible(38, etude_id)), 'DATE_ARRIVEE datetime, ', ''),
	    IF ((is_chp_visible(39, etude_id)), 'OPERATEUR varchar(50), ', ''),
	    IF ((is_chp_visible(269, etude_id)), 'CONG_DEPART boolean, ', ''),
	    IF ((is_chp_visible(270, etude_id)), 'CONG_ARRIVEE boolean, ', ''),
	    IF ((is_chp_visible(273, etude_id)), 'LABO_INTER varchar(3), ', ''),
        IF ((is_chp_visible(40, etude_id)), 'QUANTITE DECIMAL(12, 3), QUANTITE_UNITE varchar(25), ', ''),
	    IF ((is_chp_visible(44, etude_id)), 'PATIENT_NDA varchar(20), ', ''),
	    IF ((is_chp_visible(229, etude_id)), 'CODE_ORGANES VARCHAR(500), ', ''),
	    IF ((is_chp_visible(230, etude_id)), 'CODE_MORPHOS VARCHAR(500), ', ''),
        'ECHAN_TOTAL          int(4),
        ECHAN_RESTANT        int(4),
        ECHAN_STOCKE         int(4),
        AGE_PREL             int(4),
        NOMBRE_DERIVES       int(4),
        DATE_HEURE_SAISIE    datetime,
        UTILISATEUR_SAISIE   varchar(100),
        MALADIE_ID           int(10),
        LIBELLE              varchar(300),
		DATE_VISITE          date, ',
        IF ((is_chp_visible(18, etude_id)), 'CODE_MALADIE varchar(50), ', ''),
        IF ((is_chp_visible(19, etude_id)), 'DATE_DIAGNOSTIC date, ', ''),
        IF ((is_chp_visible(250, etude_id)), 'MEDECIN_MALADIE varchar(300), ', ''),
        'PATIENT_ID           int(10),
        PRIMARY KEY (PRELEVEMENT_ID),
        INDEX (PATIENT_ID),
         INDEX (MALADIE_ID)
        ) ENGINE = MYISAM, default character SET = utf8');
      
      SELECT @sql;
  
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

END&&

DROP PROCEDURE IF EXISTS `fill_tmp_table_prel_gatsbi`&&
CREATE PROCEDURE `fill_tmp_table_prel_gatsbi`(IN prel_id INTEGER, IN etude_id INTEGER)
  BEGIN

	-- /!\ il ne faut pas mettre de retour chariot après la condition du is_chp_visible si la suite n'est pas entre ' ' (appel d'une function)
	-- car le retour chariot est interprété comme un 0 qui est concaténé. La requête construite n'est donc plus valide 
    SET @sql = CONCAT('INSERT INTO TMP_PRELEVEMENT_EXPORT SELECT ', 
        'p.prelevement_id, ',
        'b.nom, ',
        'p.code, ',
        IF ((is_chp_visible(45, etude_id)), 'p.numero_labo, ', ''),
        IF ((is_chp_visible(24, etude_id)), 'n.nature, ', ''),
        IF ((is_chp_visible(274, etude_id)), 'LEFT((select GROUP_CONCAT(pt.nom) from PROTOCOLE pt JOIN PRELEVEMENT_PROTOCOLE pp ON pt.protocole_id = pp.protocole_id WHERE pp.prelevement_id = p.prelevement_id), 200) , ', ''),
        IF ((is_chp_visible(277, etude_id)), 'p.issu_soin , ', ''),
        IF ((is_chp_visible(30, etude_id)), 'p.date_prelevement, ', ''),
        IF ((is_chp_visible(31, etude_id)), 'pt.type, ', ''),
        IF ((is_chp_visible(47, etude_id)), 'p.sterile, ', ''),
        IF ((is_chp_visible(249, etude_id)), 'LEFT((select GROUP_CONCAT(r.nom) from RISQUE r JOIN PRELEVEMENT_RISQUE pr ON r.risque_id = pr.risque_id WHERE pr.prelevement_id = p.prelevement_id), 200) , ', ''),
        IF ((is_chp_visible(256, etude_id)), 'p.conforme_arrivee, LEFT((select GROUP_CONCAT(nc.nom) FROM OBJET_NON_CONFORME onc LEFT JOIN NON_CONFORMITE nc ON onc.non_conformite_id = nc.non_conformite_id LEFT JOIN CONFORMITE_TYPE ct ON nc.conformite_type_id = ct.conformite_type_id WHERE ct.conformite_type_id = 1 AND p.prelevement_id = onc.objet_id), 1000), ', ''),
        IF ((is_chp_visible(29, etude_id)), 'et.nom,  s.nom,', ''),
        IF ((is_chp_visible(28, etude_id)), 'co.nom, ', ''),
        IF ((is_chp_visible(32, etude_id)), 'ct.type, ', ''),
        IF ((is_chp_visible(34, etude_id)), 'p.condit_nbr, ', ''),
        IF ((is_chp_visible(33, etude_id)), 'cm.milieu, ', ''),
        IF ((is_chp_visible(26, etude_id)), 'consent.type, ', ''),
        IF ((is_chp_visible(27, etude_id)), 'p.consent_date, ', ''),
        IF ((is_chp_visible(275, etude_id)), 'p.COMPLEMENT_DIAGNOSTIC, ', ''),
        IF ((is_chp_visible(35, etude_id)), 'p.date_depart, ', ''),
        IF ((is_chp_visible(36, etude_id)), 'tr.nom, ', ''),
        IF ((is_chp_visible(37, etude_id)), 'p.transport_temp, ', ''),
        IF ((is_chp_visible(38, etude_id)), 'p.date_arrivee, ', ''),
        IF ((is_chp_visible(39, etude_id)), 'coco.nom, ', ''),
        IF ((is_chp_visible(269, etude_id)), 'p.cong_depart, ', ''),
        IF ((is_chp_visible(270, etude_id)), 'p.cong_arrivee, ', ''),
        IF ((is_chp_visible(273, etude_id)), CONCAT('(select count(l.labo_inter_id) FROM LABO_INTER l where l.prelevement_id = ', prel_id, '),'), ''),
        IF ((is_chp_visible(40, etude_id)), 'p.quantite, u.unite, ', ''),
        IF ((is_chp_visible(44, etude_id)), 'p.patient_nda, ', ''),
        IF ((is_chp_visible(229, etude_id)), CONCAT('LEFT((SELECT GROUP_CONCAT(distinct(ca.code) ORDER BY ca.ordre) FROM CODE_ASSIGNE ca INNER JOIN ECHANTILLON e ON e.echantillon_id = ca.echantillon_id WHERE ca.IS_ORGANE = 1 AND e.prelevement_id = ', prel_id, '), 500), '), ''), 
        IF ((is_chp_visible(230, etude_id)), CONCAT('LEFT((SELECT GROUP_CONCAT(distinct(ca.code) ORDER BY ca.ordre) FROM CODE_ASSIGNE ca INNER JOIN ECHANTILLON e ON e.echantillon_id = ca.echantillon_id WHERE ca.IS_MORPHO = 1 AND e.prelevement_id =',  prel_id, '), 500), '), ''),  
          '(SELECT count(e.prelevement_id) FROM ECHANTILLON e WHERE e.prelevement_id = p.prelevement_id),
           (SELECT count(e1.prelevement_id) FROM ECHANTILLON e1 WHERE e1.prelevement_id = p.prelevement_id AND e1.quantite > 0),
           (SELECT count(e2.prelevement_id)
            FROM ECHANTILLON e2
                   INNER JOIN OBJET_STATUT os ON e2.objet_statut_id = os.objet_statut_id AND (os.statut = ''STOCKE'' OR os.statut = ''RESERVE'')
                    WHERE e2.prelevement_id = p.prelevement_id),
           (select FLOOR(datediff(p.date_prelevement, pat.DATE_NAISSANCE) / 365.25)),
           (SELECT COUNT(tr.objet_id) FROM TRANSFORMATION tr
                   INNER JOIN PROD_DERIVE pd ON tr.TRANSFORMATION_ID = pd.TRANSFORMATION_ID
                    WHERE tr.OBJET_ID = ', prel_id, ' and tr.entite_id = 2),
           (SELECT op.date_ FROM OPERATION op WHERE op.OPERATION_TYPE_ID = 3
                                                AND op.entite_id = 2
                                                AND op.objet_id = ', prel_id, '),
           (SELECT ut.login
            FROM UTILISATEUR ut
                   JOIN OPERATION op ON ut.utilisateur_id = op.utilisateur_id
            WHERE op.OPERATION_TYPE_ID = 3
              AND op.entite_id = 2
              AND op.objet_id = ', prel_id, '), 
           p.maladie_id,
           m.libelle,
           m.date_debut, ',
		IF ((is_chp_visible(18, etude_id)), 'm.code, ', ''),
		IF ((is_chp_visible(19, etude_id)), 'm.date_diagnostic, ', ''),
		IF ((is_chp_visible(250, etude_id)), 
			'LEFT((select GROUP_CONCAT(c.nom) FROM MALADIE_MEDECIN mm JOIN COLLABORATEUR c ON mm.collaborateur_id = c.collaborateur_id WHERE p.maladie_id = mm.maladie_id), 200),', ''),   
        'pat.patient_id
    FROM PRELEVEMENT p
           INNER JOIN BANQUE b
           INNER JOIN ENTITE ent 
           LEFT JOIN NATURE n ON p.nature_id = n.nature_id 
           LEFT JOIN PRELEVEMENT_TYPE pt ON p.prelevement_type_id = pt.prelevement_type_id
           LEFT JOIN SERVICE s ON p.service_preleveur_id = s.service_id
           LEFT JOIN ETABLISSEMENT et ON s.etablissement_id = et.etablissement_id
           LEFT JOIN COLLABORATEUR co ON p.preleveur_id = co.collaborateur_id
           LEFT JOIN CONDIT_TYPE ct ON p.condit_type_id = ct.condit_type_id
           LEFT JOIN CONDIT_MILIEU cm ON p.condit_milieu_id = cm.condit_milieu_id
           LEFT JOIN CONSENT_TYPE consent ON p.consent_type_id = consent.consent_type_id
           LEFT JOIN TRANSPORTEUR tr ON p.transporteur_id = tr.transporteur_id
           LEFT JOIN COLLABORATEUR coco ON p.operateur_id = coco.collaborateur_id
           LEFT JOIN MALADIE m on p.maladie_id = m.maladie_id
           LEFT JOIN PATIENT pat ON m.patient_id = pat.patient_id
           LEFT JOIN UNITE u ON p.quantite_unite_id = u.unite_id
    WHERE p.banque_id = b.banque_id
      AND ent.ENTITE_ID = 2
      AND p.prelevement_id = ', prel_id);
      	
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

END&&

DROP PROCEDURE IF EXISTS `create_tmp_echantillon_table_gatsbi`&&
CREATE PROCEDURE `create_tmp_echantillon_table_gatsbi`(IN etude_id INTEGER)
  BEGIN

    DROP TEMPORARY TABLE IF EXISTS TMP_ECHANTILLON_EXPORT;
    
    SET @sql = CONCAT('CREATE TEMPORARY TABLE TMP_ECHANTILLON_EXPORT (',
      'ECHANTILLON_ID int(10), 
		',
      'BANQUE varchar(300), 
		',
      'CODE varchar(50), 
		',
      IF ((is_chp_visible(58, etude_id)), 'ECHANTILLON_TYPE varchar(300), 
		', ''),
      IF ((is_chp_visible(61, etude_id)), 
          'QUANTITE decimal(12, 3), QUANTITE_INIT decimal(12, 3), QUANTITE_UNITE varchar(25), 
		', ''),
      IF ((is_chp_visible(56, etude_id)), 'DATE_STOCK datetime, 
		', ''),
      IF ((is_chp_visible(67, etude_id)), 'DELAI_CGL DECIMAL(12, 3), 
		', ''),
      IF ((is_chp_visible(53, etude_id)), 'COLLABORATEUR varchar(50), 
		', ''),
      'EMPLACEMENT varchar(100), 
		',
      'TEMP_STOCK decimal(12, 3), 
		',
      'OBJET_STATUT varchar(20), 
		',
      IF ((is_chp_visible(68, etude_id)), 'ECHAN_QUALITE varchar(200), 
		', ''),
      IF ((is_chp_visible(70, etude_id)), 'MODE_PREPA varchar(200), 
		', ''),
      IF ((is_chp_visible(72, etude_id)), 'STERILE boolean, 
		', ''),
      IF ((is_chp_visible(243, etude_id)), 'CONFORME_TRAITEMENT boolean, RAISON_NC_TRAITEMENT varchar(1000), 
		', ''),
      IF ((is_chp_visible(244, etude_id)), 'CONFORME_CESSION boolean, RAISON_NC_CESSION varchar(1000), 
		', ''),
      IF ((is_chp_visible(69, etude_id)), 'TUMORAL boolean, ', ''),
      IF ((is_chp_visible(60, etude_id)), 'LATERALITE char(1), 
		', ''),
      IF ((is_chp_visible(229, etude_id)), 'CODE_ORGANES varchar(300), 
		', ''),
      IF ((is_chp_visible(230, etude_id)), 'CODE_MORPHOS varchar(300), 
		', ''),
      'NOMBRE_DERIVES int(4),
      EVTS_STOCK_E varchar(3),
      DATE_HEURE_SAISIE datetime,
      UTILISATEUR_SAISIE varchar(100),
      PRELEVEMENT_ID int(10),
      PRIMARY KEY (ECHANTILLON_ID),
      INDEX (PRELEVEMENT_ID)
      ) ENGINE = MYISAM, default character SET = utf8');
      
    SELECT @sql;
   
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

END&&

DROP PROCEDURE IF EXISTS `fill_tmp_table_echan_gatsbi`&&
CREATE PROCEDURE `fill_tmp_table_echan_gatsbi`(IN echan_id INTEGER, IN etude_id INTEGER)
  BEGIN
    SET @sql = CONCAT('INSERT INTO TMP_ECHANTILLON_EXPORT SELECT 
			', 
    	'e.echantillon_id, 
			',
        'b.nom, 
			',
        'e.code, 
			',
        IF ((is_chp_visible(58, etude_id)), 'et.type, 
			', ''),
     	IF ((is_chp_visible(61, etude_id)), 'quantite, 
			quantite_init, 
			u.unite, 
			', ''),
        IF ((is_chp_visible(56, etude_id)), 'date_stock, 
			', ''),
        IF ((is_chp_visible(67, etude_id)), 'delai_cgl, 
			', ''),
        IF ((is_chp_visible(53, etude_id)), 'co.nom, 
			', ''),
        'get_adrl(e.emplacement_id), 
			',
        '(SELECT temp FROM CONTENEUR WHERE conteneur_id = get_conteneur(e.emplacement_id)), 
			',
        'os.statut, 
			',
        IF ((is_chp_visible(68, etude_id)), 'eq.echan_qualite, 
			', ''),
        IF ((is_chp_visible(70, etude_id)), 'mp.nom, 
			', ''),
        IF ((is_chp_visible(72, etude_id)), 'e.sterile, 
			', ''),
        IF ((is_chp_visible(243, etude_id)), 
        	'conforme_traitement,
           	LEFT((select GROUP_CONCAT(nc.nom)
            	FROM OBJET_NON_CONFORME onc
                   LEFT JOIN NON_CONFORMITE nc ON onc.non_conformite_id = nc.non_conformite_id
                   LEFT JOIN CONFORMITE_TYPE ct ON nc.conformite_type_id = ct.conformite_type_id
           		WHERE ct.conformite_type_id = 2
              	AND e.echantillon_id = onc.objet_id), 200), 
			', ''),
        IF ((is_chp_visible(244, etude_id)), 
        	'conforme_cession,
	        LEFT((select GROUP_CONCAT(nc.nom)
	        	FROM OBJET_NON_CONFORME onc
	                   LEFT JOIN NON_CONFORMITE nc ON onc.non_conformite_id = nc.non_conformite_id
	                   LEFT JOIN CONFORMITE_TYPE ct ON nc.conformite_type_id = ct.conformite_type_id
	            WHERE ct.conformite_type_id = 3
	            AND e.echantillon_id = onc.objet_id), 200), 
			', ''), 
		IF ((is_chp_visible(69, etude_id)), 'tumoral, 
			', ''),
        IF ((is_chp_visible(60, etude_id)), 'lateralite, 
			', ''),
        IF ((is_chp_visible(229, etude_id)), 
        	CONCAT('LEFT((SELECT GROUP_CONCAT(ca.code ORDER BY ca.ordre) 
				FROM CODE_ASSIGNE ca WHERE ca.IS_ORGANE = 1 AND ca.echantillon_id = ', echan_id, '), 500), 
			'), ''),
		IF ((is_chp_visible(230, etude_id)), 
           	CONCAT('LEFT((SELECT GROUP_CONCAT(ca.code ORDER BY ca.ordre) 
				FROM CODE_ASSIGNE ca WHERE ca.IS_MORPHO = 1 AND ca.echantillon_id = ', echan_id, '), 500), 
			'), ''),
        '(SELECT COUNT(tr.objet_id)
            FROM TRANSFORMATION tr
                   INNER JOIN PROD_DERIVE pd ON tr.TRANSFORMATION_ID = pd.TRANSFORMATION_ID
            WHERE tr.OBJET_ID = ', echan_id, ' and tr.entite_id = 3),
        COUNT(r.retour_id), 
        (SELECT op.date_ FROM OPERATION op WHERE op.OPERATION_TYPE_ID = 3
                                                AND op.entite_id = 3
                                                AND op.objet_id = ', echan_id, '),
        (SELECT ut.login FROM UTILISATEUR ut
                   JOIN OPERATION op ON ut.utilisateur_id = op.utilisateur_id
            WHERE op.OPERATION_TYPE_ID = 3
              AND op.entite_id = 3
              AND op.objet_id = ', echan_id, '),
           e.prelevement_id
    	FROM ECHANTILLON e
           INNER JOIN BANQUE b
           INNER JOIN ENTITE ent
           LEFT JOIN ECHANTILLON_TYPE et ON e.ECHANTILLON_TYPE_ID = et.ECHANTILLON_TYPE_ID
           LEFT JOIN UNITE u ON e.quantite_unite_id = u.unite_id
           LEFT JOIN COLLABORATEUR co ON e.collaborateur_id = co.collaborateur_id
           LEFT JOIN OBJET_STATUT os ON e.objet_statut_id = os.objet_statut_id
           LEFT JOIN ECHAN_QUALITE eq ON e.echan_qualite_id = eq.echan_qualite_id
           LEFT JOIN MODE_PREPA mp ON e.mode_prepa_id = mp.mode_prepa_id -- LEFT JOIN OBJET_NON_CONFORME onc ON e.echantillon_id = onc.objet_id
           LEFT JOIN RETOUR r on r.objet_id = e.echantillon_id AND r.entite_id = 3
    WHERE e.banque_id = b.banque_id
      AND ent.ENTITE_ID = 3
      AND e.echantillon_id = ', echan_id, ' GROUP BY e.echantillon_id');
      	
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

END&&


-- delimiter &&
DROP PROCEDURE IF EXISTS `select_cession_data_gatsbi`&&
CREATE PROCEDURE `select_cession_data_gatsbi`(IN entite_id INTEGER, IN count_annotation INTEGER, IN etude_id INTEGER)
  BEGIN

    DECLARE iter INTEGER DEFAULT 0;

    SET @annocols = get_anno_cols(count_annotation, entite_id);

    IF entite_id = 3
    THEN
      SET @sql = CONCAT('SELECT a.cession_id, a.numero,
			tee.ECHANTILLON_ID,
			tee.BANQUE,
			tee.CODE,',
			IF (is_chp_visible(58, etude_id), 'tee.ECHANTILLON_TYPE, ', ''),
			'a.quantite_demandee, ', 
			'a.quantite_unite_id, ',
			IF (is_chp_visible(61, etude_id), 'tee.QUANTITE, tee.QUANTITE_INIT, tee.QUANTITE_UNITE, ', ''),
            IF (is_chp_visible(56, etude_id), 'tee.DATE_STOCK, ', ''),
            IF (is_chp_visible(67, etude_id), 'tee.DELAI_CGL, ', ''),
			IF (is_chp_visible(53, etude_id), 'tee.COLLABORATEUR, ', ''),
			'tee.EMPLACEMENT, ',
			IF (is_chp_visible(265, etude_id), 'tee.TEMP_STOCK, ', ''),
			IF (is_chp_visible(55, etude_id), 'tee.OBJET_STATUT, ', ''),
			IF (is_chp_visible(68, etude_id), 'tee.ECHAN_QUALITE, ', ''),
			IF (is_chp_visible(70, etude_id), 'tee.MODE_PREPA, ', ''),
			IF (is_chp_visible(72, etude_id), 'tee.STERILE, ', ''),
			IF (is_chp_visible(243, etude_id), 'tee.CONFORME_TRAITEMENT, tee.RAISON_NC_TRAITEMENT, ', ''),
			IF (is_chp_visible(244, etude_id), 'tee.CONFORME_CESSION, RAISON_NC_CESSION , ', ''),
			IF (is_chp_visible(69, etude_id), 'tee.TUMORAL, ', ''),            
			IF (is_chp_visible(60, etude_id), 'tee.LATERALITE, ', ''),
			IF (is_chp_visible(229, etude_id), 'tee.CODE_ORGANES, ', ''),
			IF (is_chp_visible(230, etude_id), 'tee.CODE_MORPHOS, ', ''),
            'tee.NOMBRE_DERIVES, 
			tee.EVTS_STOCK_E, 
			tee.DATE_HEURE_SAISIE, 
			tee.UTILISATEUR_SAISIE,  
            tee.PRELEVEMENT_ID, ');

      iterwhile: WHILE iter < count_annotation DO

        SET iter = iter + 1;
        SET @sql = CONCAT(@sql, 'tee.A', iter, '_3, ');
      END WHILE iterwhile;

      SET @sql = CONCAT(@sql, 'tpe.*, tpae.* FROM TMP_ECHANTILLON_EXPORT tee
			JOIN TMP_CESSION_ADDS a on a.objet_id = tee.echantillon_id 
			LEFT JOIN TMP_PRELEVEMENT_EXPORT tpe ON tee.prelevement_id = tpe.prelevement_id 
			LEFT JOIN TMP_PATIENT_EXPORT tpae ON tpe.patient_id = tpae.patient_id 
			WHERE a.entite_id = 3');
    ELSE
      -- identique à la procédure "standard" tant que Gatsbi ne gère pas les dérivés
      SET @sql = 'SELECT a.cession_id, a.numero,
				tde.PROD_DERIVE_ID,
				tde.BANQUE,
				tde.CODE,
				tde.PROD_TYPE,
				tde.DATE_TRANSFORMATION,
				tde.QUANTITE_UTILISEE,
				tde.QUANTITE_UTILISEE_UNITE,
				tde.CODE_LABO,
				a.quantite_demandee, 
				a.quantite_unite_id, 
				tde.VOLUME,
				tde.VOLUME_INIT,
				tde.VOLUME_UNITE,
				tde.CONC,
				tde.CONC_UNITE,
				tde.QUANTITE,
				tde.QUANTITE_INIT,
				tde.QUANTITE_UNITE,
				tde.DATE_STOCK,
				tde.MODE_PREPA_DERIVE,
				tde.PROD_QUALITE,
				tde.COLLABORATEUR,
				tde.EMPLACEMENT,
				tde.TEMP_STOCK,
				tde.OBJET_STATUT,
				tde.CONFORME_TRAITEMENT,
				tde.RAISON_NC_TRAITEMENT,
				tde.CONFORME_CESSION,
				tde.RAISON_NC_CESSION,
				tde.NOMBRE_DERIVES,
				tde.EVTS_STOCK_D,
				tde.DATE_HEURE_SAISIE,
				tde.UTILISATEUR_SAISIE, 
				tde.PARENT_DERIVE_ID,
				tde.ECHANTILLON_ID, 
				tde.PRELEVEMENT_ID, ';

      iterwhile: WHILE iter < count_annotation DO

        SET iter = iter + 1;
        SET @sql = CONCAT(@sql, 'tde.A', iter, '_8, ');
      END WHILE iterwhile;

      SET @sql = CONCAT(@sql, 'tee.*, tpe.*, tpae.* FROM TMP_DERIVE_EXPORT tde
			JOIN TMP_CESSION_ADDS a on a.objet_id = tde.prod_derive_id 
			LEFT JOIN TMP_ECHANTILLON_EXPORT tee ON tde.echantillon_id = tee.echantillon_id 
			LEFT JOIN TMP_PRELEVEMENT_EXPORT tpe ON tde.prelevement_id = tpe.prelevement_id OR tee.prelevement_id = tpe.prelevement_id 
			LEFT JOIN TMP_PATIENT_EXPORT tpae ON tpe.patient_id = tpae.patient_id 
			WHERE a.entite_id = 8');
    END IF;


    
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

    DROP TEMPORARY TABLE IF EXISTS TMP_CESSION_ADDS;
    DROP TEMPORARY TABLE IF EXISTS TMP_ECHANTILLON_EXPORT;
    DROP TEMPORARY TABLE IF EXISTS TMP_PRELEVEMENT_EXPORT;
    DROP TEMPORARY TABLE IF EXISTS TMP_PATIENT_EXPORT;
    DROP TEMPORARY TABLE IF EXISTS TMP_MALADIE_EXPORT;
    DROP TEMPORARY TABLE IF EXISTS TMP_CESSION_EXPORT;
    DROP TEMPORARY TABLE IF EXISTS TMP_DERIVE_EXPORT;
    -- DROP TEMPORARY TABLE IF EXISTS TMP_ANNOTATION;
    -- DROP TEMPORARY TABLE IF EXISTS TMP_OBJET_ANNOTATION;
    DROP TEMPORARY TABLE IF EXISTS TMP_TABLE_ANNOTATION;
    DROP TEMPORARY TABLE IF EXISTS TMP_CORRESPONDANCE_ANNOTATION;
    -- DROP TEMPORARY TABLE IF EXISTS TMP_TABLE_ANNOTATION_RESTRICT;
    DROP TEMPORARY TABLE IF EXISTS TMP_ANNO_DATE_IDX;
    DROP TEMPORARY TABLE IF EXISTS TMP_ANNO_NUMS_IDX;
    DROP TEMPORARY TABLE IF EXISTS TMP_ANNO_BOOLS_IDX;
    DROP TEMPORARY TABLE IF EXISTS TMP_ANNO_TEXTES_IDX;
    DROP TEMPORARY TABLE IF EXISTS TMP_OBJET_ID;
    DROP TEMPORARY TABLE IF EXISTS TMP_BIOCAP_EXPORT;
  END&&

