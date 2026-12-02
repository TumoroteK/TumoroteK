-- NB : issu du soin est positionné en 4e position avant Protocoles : cette position n'est pas utilisée avant mise
-- en oeuvre donc pas de modification ç faire sur les ordres des champs positionnés après (cf TK-520-serologie-02-majTableChamp.sql)
insert into CHAMP_ENTITE 
(CHAMP_ENTITE_ID, NOM, DATA_TYPE_ID, IS_NULL, IS_UNIQUE, ENTITE_ID, CAN_IMPORT, GROUPE_CODE, ORDRE, PARAMETRABLE, OBLIGATOIRE_TK, OBLIGATOIRE_GATSBI)
values (277, 'IssuSoin', 2, 1, 0, 2, 1, 'REFERENCEMENT', 4, 1, 0, 0);
