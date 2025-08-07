DROP DATABASE IF EXISTS MLR1;

CREATE DATABASE IF NOT EXISTS MLR1;
USE MLR1;
# -----------------------------------------------------------------------------
#       TABLE : INSCRIPTION
# -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS INSCRIPTION
 (
   ID_INSCRIPTION INTEGER(2) NOT NULL  ,
   DATE_INSCRIPTION DATE NULL  ,
   STATUS VARCHAR(255) NULL  ,
   MONTANT_PAYE DECIMAL(10,2) NULL  
   , PRIMARY KEY (ID_INSCRIPTION) 
 ) 
 comment = "";

# -----------------------------------------------------------------------------
#       TABLE : FORMATEUR
# -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS FORMATEUR
 (
   ID_FORMATEUR INTEGER(2) NOT NULL  ,
   NOM VARCHAR(255) NULL  ,
   PRENOM VARCHAR(255) NULL  ,
   EMAIL VARCHAR(255) NULL  ,
   TEL VARCHAR(255) NULL  ,
   SPECIALITE VARCHAR(255) NULL  
   , PRIMARY KEY (ID_FORMATEUR) 
 ) 
 comment = "";

# -----------------------------------------------------------------------------
#       TABLE : STAGIAIRE
# -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS STAGIAIRE
 (
   ID_STAGIAIRE INTEGER(2) NOT NULL  ,
   NOM VARCHAR(100) NULL  ,
   PRENOM VARCHAR(100) NULL  ,
   EMAIL VARCHAR(100) NULL  ,
   TEL VARCHAR(20) NULL  ,
   ADRESSE VARCHAR(25) NULL  
   , PRIMARY KEY (ID_STAGIAIRE) 
 ) 
 comment = "";

# -----------------------------------------------------------------------------
#       TABLE : SESSION
# -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS SESSION
 (
   ID_SESSION INTEGER(2) NOT NULL  ,
   DATE_DEB DATE NULL  ,
   DATE_FIN DATE NULL  ,
   LIEU VARCHAR(255) NULL  ,
   PLACE VARCHAR(255) NULL  
   , PRIMARY KEY (ID_SESSION) 
 ) 
 comment = "";

# -----------------------------------------------------------------------------
#       TABLE : FORMATION
# -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS FORMATION
 (
   ID_FORMATION INTEGER(2) NOT NULL  ,
   INTITULE VARCHAR(255) NULL  ,
   DUREE INTEGER(2) NULL  ,
   DESCRIPTION VARCHAR(255) NULL  ,
   PRIX DOUBLE PRECISION(13,2) NULL  
   , PRIMARY KEY (ID_FORMATION) 
 ) 
 comment = "";

# -----------------------------------------------------------------------------
#       TABLE : REL_1
# -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS REL_1
 (
   ID_STAGIAIRE INTEGER(2) NOT NULL  ,
   ID_FORMATION INTEGER(2) NOT NULL  
   , PRIMARY KEY (ID_STAGIAIRE,ID_FORMATION) 
 ) 
 comment = "";

# -----------------------------------------------------------------------------
#       INDEX DE LA TABLE REL_1
# -----------------------------------------------------------------------------


CREATE  INDEX I_FK_REL_1_STAGIAIRE
     ON REL_1 (ID_STAGIAIRE ASC);

CREATE  INDEX I_FK_REL_1_FORMATION
     ON REL_1 (ID_FORMATION ASC);

# -----------------------------------------------------------------------------
#       TABLE : REL_2
# -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS REL_2
 (
   ID_FORMATION INTEGER(2) NOT NULL  ,
   ID_FORMATEUR INTEGER(2) NOT NULL  
   , PRIMARY KEY (ID_FORMATION,ID_FORMATEUR) 
 ) 
 comment = "";

# -----------------------------------------------------------------------------
#       INDEX DE LA TABLE REL_2
# -----------------------------------------------------------------------------


CREATE  INDEX I_FK_REL_2_FORMATION
     ON REL_2 (ID_FORMATION ASC);

CREATE  INDEX I_FK_REL_2_FORMATEUR
     ON REL_2 (ID_FORMATEUR ASC);

# -----------------------------------------------------------------------------
#       TABLE : REL_3
# -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS REL_3
 (
   ID_FORMATEUR INTEGER(2) NOT NULL  ,
   ID_SESSION INTEGER(2) NOT NULL  
   , PRIMARY KEY (ID_FORMATEUR,ID_SESSION) 
 ) 
 comment = "";

# -----------------------------------------------------------------------------
#       INDEX DE LA TABLE REL_3
# -----------------------------------------------------------------------------


CREATE  INDEX I_FK_REL_3_FORMATEUR
     ON REL_3 (ID_FORMATEUR ASC);

CREATE  INDEX I_FK_REL_3_SESSION
     ON REL_3 (ID_SESSION ASC);

# -----------------------------------------------------------------------------
#       TABLE : REL_4
# -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS REL_4
 (
   ID_SESSION INTEGER(2) NOT NULL  ,
   ID_INSCRIPTION INTEGER(2) NOT NULL  
   , PRIMARY KEY (ID_SESSION,ID_INSCRIPTION) 
 ) 
 comment = "";

# -----------------------------------------------------------------------------
#       INDEX DE LA TABLE REL_4
# -----------------------------------------------------------------------------


CREATE  INDEX I_FK_REL_4_SESSION
     ON REL_4 (ID_SESSION ASC);

CREATE  INDEX I_FK_REL_4_INSCRIPTION
     ON REL_4 (ID_INSCRIPTION ASC);


# -----------------------------------------------------------------------------
#       CREATION DES REFERENCES DE TABLE
# -----------------------------------------------------------------------------


ALTER TABLE REL_1 
  ADD FOREIGN KEY FK_REL_1_STAGIAIRE (ID_STAGIAIRE)
      REFERENCES STAGIAIRE (ID_STAGIAIRE) ;


ALTER TABLE REL_1 
  ADD FOREIGN KEY FK_REL_1_FORMATION (ID_FORMATION)
      REFERENCES FORMATION (ID_FORMATION) ;


ALTER TABLE REL_2 
  ADD FOREIGN KEY FK_REL_2_FORMATION (ID_FORMATION)
      REFERENCES FORMATION (ID_FORMATION) ;


ALTER TABLE REL_2 
  ADD FOREIGN KEY FK_REL_2_FORMATEUR (ID_FORMATEUR)
      REFERENCES FORMATEUR (ID_FORMATEUR) ;


ALTER TABLE REL_3 
  ADD FOREIGN KEY FK_REL_3_FORMATEUR (ID_FORMATEUR)
      REFERENCES FORMATEUR (ID_FORMATEUR) ;


ALTER TABLE REL_3 
  ADD FOREIGN KEY FK_REL_3_SESSION (ID_SESSION)
      REFERENCES SESSION (ID_SESSION) ;


ALTER TABLE REL_4 
  ADD FOREIGN KEY FK_REL_4_SESSION (ID_SESSION)
      REFERENCES SESSION (ID_SESSION) ;


ALTER TABLE REL_4 
  ADD FOREIGN KEY FK_REL_4_INSCRIPTION (ID_INSCRIPTION)
      REFERENCES INSCRIPTION (ID_INSCRIPTION) ;

