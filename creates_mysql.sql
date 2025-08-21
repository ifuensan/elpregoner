CREATE TABLE Multimedia (
  idMultimedia INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  descripcion VARCHAR(150) NOT NULL,
  ruta VARCHAR(300) NOT NULL,
  PRIMARY KEY(idMultimedia)
)
TYPE=InnoDB;

CREATE TABLE TipoPublicidad (
  idTipoPublicidad INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  descripcion INTEGER UNSIGNED NOT NULL,
  tamanyo INTEGER UNSIGNED NOT NULL,
  coste DECIMAL(8.2) NOT NULL,
  PRIMARY KEY(idTipoPublicidad)
);

CREATE TABLE Seccion (
  idSeccion INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  descripcion VARCHAR(255) NOT NULL,
  preciomes DECIMAL(8.2) NOT NULL DEFAULT 0,
  baja DATE NULL,
  PRIMARY KEY(idSeccion)
  CHECK (preciomes >=0)
)
TYPE=InnoDB;

CREATE TABLE Usuario (
  login VARCHAR(150) NOT NULL,
  contrasenya VARCHAR(8) NOT NULL,
  alta DATE NOT NULL,
  baja DATE NULL,
  nombre VARCHAR(30) NOT NULL,
  apellido1 VARCHAR(60) NOT NULL,
  apellido2 VARCHAR(60) NOT NULL,
  direccion VARCHAR(150) NOT NULL,
  poblacion VARCHAR(45) NOT NULL,
  provincia VARCHAR(20) NOT NULL,
  cp VARCHAR(6) NOT NULL,
  telef1 VARCHAR(15) NOT NULL,
  telef2 VARCHAR(15) NULL,
  fax VARCHAR(15) NULL,
  cif VARCHAR(10) NOT NULL,
  cuentabanco VARCHAR(20) NULL,
  pais VARCHAR(30) NOT NULL,
  PRIMARY KEY(login)
)
TYPE=InnoDB;

CREATE TABLE Frecuencia (
  idFrecuencia INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  descripcion VARCHAR(30) NOT NULL,
  PRIMARY KEY(idFrecuencia)
);

CREATE TABLE tipoRedactor (
  idTipoRedactor INTEGER UNSIGNED ZEROFILL NOT NULL AUTO_INCREMENT,
  descripcion VARCHAR(255) NOT NULL,
  PRIMARY KEY(idTipoRedactor)
)
TYPE=InnoDB;

CREATE TABLE Suscriptor (
  idSuscriptor INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  Usuario_login VARCHAR(150) NOT NULL,
  fechanacimiento DATE NULL,
  PRIMARY KEY(idSuscriptor, Usuario_login),
  INDEX Suscriptor_FKIndex1(Usuario_login),
  FOREIGN KEY(Usuario_login)
    REFERENCES Usuario(login)
      ON DELETE RESTRICT
      ON UPDATE RESTRICT
)
TYPE=InnoDB;

CREATE TABLE Editor (
  idEditor INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  Usuario_login VARCHAR(150) NOT NULL,
  sueldo DECIMAL(8.2) NOT NULL,
  PRIMARY KEY(idEditor, Usuario_login),
  INDEX Editor_FKIndex1(Usuario_login),
  FOREIGN KEY(Usuario_login)
    REFERENCES Usuario(login)
      ON DELETE RESTRICT
      ON UPDATE RESTRICT
);

CREATE TABLE Publicista (
  idPublicista INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  Usuario_login VARCHAR(150) NOT NULL,
  empresa VARCHAR(150) NULL,
  PRIMARY KEY(idPublicista, Usuario_login),
  INDEX Publicista_FKIndex1(Usuario_login),
  FOREIGN KEY(Usuario_login)
    REFERENCES Usuario(login)
      ON DELETE RESTRICT
      ON UPDATE RESTRICT
)
TYPE=InnoDB;

CREATE TABLE Redactor (
  idRedactor INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  Usuario_login VARCHAR(150) NOT NULL,
  tipoRedactor_idTipoRedactor INTEGER UNSIGNED ZEROFILL NOT NULL,
  sueldo DECIMAL(8.2) NOT NULL,
  pseudonimo VARCHAR(60) NULL,
  PRIMARY KEY(idRedactor, Usuario_login, tipoRedactor_idTipoRedactor),
  INDEX Redactor_FKIndex1(Usuario_login),
  INDEX Redactor_FKIndex2(tipoRedactor_idTipoRedactor),
  FOREIGN KEY(Usuario_login)
    REFERENCES Usuario(login)
      ON DELETE RESTRICT
      ON UPDATE RESTRICT,
  FOREIGN KEY(tipoRedactor_idTipoRedactor)
    REFERENCES tipoRedactor(idTipoRedactor)
      ON DELETE RESTRICT
      ON UPDATE CASCADE
);

CREATE TABLE Suscripcion (
  idSuscripcion INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  Suscriptor_Usuario_login VARCHAR(150) NOT NULL,
  Suscriptor_idSuscriptor INTEGER UNSIGNED NOT NULL,
  Seccion_idSeccion INTEGER UNSIGNED NOT NULL,
  fecha DATE NOT NULL,
  importe DECIMAL(8.2) NOT NULL,
  periodo INTEGER UNSIGNED NOT NULL,
  PRIMARY KEY(idSuscripcion, Suscriptor_Usuario_login, 
		Suscriptor_idSuscriptor, Seccion_idSeccion),
  INDEX Suscripcion_FKIndex1(Suscriptor_idSuscriptor, Suscriptor_Usuario_login),
  INDEX Suscripcion_FKIndex2(Seccion_idSeccion),
  FOREIGN KEY(Suscriptor_idSuscriptor, Suscriptor_Usuario_login)
    REFERENCES Suscriptor(idSuscriptor, Usuario_login)
      ON DELETE NO ACTION
      ON UPDATE NO ACTION,
  FOREIGN KEY(Seccion_idSeccion)
    REFERENCES Seccion(idSeccion)
      ON DELETE NO ACTION
      ON UPDATE NO ACTION
)
TYPE=InnoDB;

CREATE TABLE Noticia (
  idNoticia INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  Seccion_idSeccion INTEGER UNSIGNED NOT NULL,
  Editor_Usuario_login VARCHAR(150) NOT NULL,
  Editor_idEditor INTEGER UNSIGNED NOT NULL,
  Redactor_tipoRedactor_idTipoRedactor INTEGER UNSIGNED ZEROFILL NOT NULL,
  Redactor_Usuario_login VARCHAR(150) NOT NULL,
  Redactor_idRedactor INTEGER UNSIGNED NOT NULL,
  titulo VARCHAR(200) NOT NULL,
  subtitulo VARCHAR(250) NOT NULL,
  lead VARCHAR(500) NOT NULL,
  cuerpo VARCHAR(2000) NOT NULL,
  fecha TIMESTAMP NOT NULL,
  poblacion VARCHAR(45) NULL,
  PRIMARY KEY(idNoticia, Seccion_idSeccion, Editor_Usuario_login, 
		Editor_idEditor, 
		Redactor_tipoRedactor_idTipoRedactor, Redactor_Usuario_login, 
		Redactor_idRedactor),
  INDEX Noticia_FKIndex1(Seccion_idSeccion),
  INDEX Noticia_FKIndex2(Redactor_idRedactor, Redactor_Usuario_login, R
	edactor_tipoRedactor_idTipoRedactor),
  INDEX Noticia_FKIndex3(Editor_idEditor, Editor_Usuario_login),
  FOREIGN KEY(Seccion_idSeccion)
    REFERENCES Seccion(idSeccion)
      ON DELETE RESTRICT
      ON UPDATE RESTRICT,
  FOREIGN KEY(Redactor_idRedactor, Redactor_Usuario_login, 
	Redactor_tipoRedactor_idTipoRedactor)
    REFERENCES Redactor(idRedactor, Usuario_login, tipoRedactor_idTipoRedactor)
      ON DELETE NO ACTION
      ON UPDATE NO ACTION,
  FOREIGN KEY(Editor_idEditor, Editor_Usuario_login)
    REFERENCES Editor(idEditor, Usuario_login)
      ON DELETE NO ACTION
      ON UPDATE NO ACTION
)
TYPE=InnoDB;

CREATE TABLE Publicidad (
  idPublicidad INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  Publicista_Usuario_login VARCHAR(150) NOT NULL,
  Publicista_idPublicista INTEGER UNSIGNED NOT NULL,
  Seccion_idSeccion INTEGER UNSIGNED NOT NULL,
  TipoPublicidad_idTipoPublicidad INTEGER UNSIGNED NOT NULL,
  Frecuencia_idFrecuencia INTEGER UNSIGNED NOT NULL,
  precio DECIMAL(8.2) NOT NULL,
  fecha DATE NOT NULL,
  PRIMARY KEY(idPublicidad, Publicista_Usuario_login, Publicista_idPublicista, 
	Seccion_idSeccion, TipoPublicidad_idTipoPublicidad, 
	Frecuencia_idFrecuencia),
  INDEX Publicidad_FKIndex1(Publicista_idPublicista, Publicista_Usuario_login),
  INDEX Publicidad_FKIndex2(Seccion_idSeccion),
  INDEX Publicidad_FKIndex3(TipoPublicidad_idTipoPublicidad),
  INDEX Publicidad_FKIndex4(Frecuencia_idFrecuencia),
  FOREIGN KEY(Publicista_idPublicista, Publicista_Usuario_login)
    REFERENCES Publicista(idPublicista, Usuario_login)
      ON DELETE RESTRICT
      ON UPDATE RESTRICT,
  FOREIGN KEY(Seccion_idSeccion)
    REFERENCES Seccion(idSeccion)
      ON DELETE RESTRICT
      ON UPDATE RESTRICT,
  FOREIGN KEY(TipoPublicidad_idTipoPublicidad)
    REFERENCES TipoPublicidad(idTipoPublicidad)
      ON DELETE SET NULL
      ON UPDATE SET NULL,
  FOREIGN KEY(Frecuencia_idFrecuencia)
    REFERENCES Frecuencia(idFrecuencia)
      ON DELETE SET NULL
      ON UPDATE SET NULL
);

CREATE TABLE Galeria (
  Noticia_Seccion_idSeccion INTEGER UNSIGNED NOT NULL,
  Noticia_idNoticia INTEGER UNSIGNED NOT NULL,
  Multimedia_idMultimedia INTEGER UNSIGNED NOT NULL,
  Noticia_Editor_idEditor INTEGER UNSIGNED NOT NULL,
  Noticia_Editor_Usuario_login VARCHAR(150) NOT NULL,
  Noticia_Redactor_idRedactor INTEGER UNSIGNED NOT NULL,
  Noticia_Redactor_Usuario_login VARCHAR(150) NOT NULL,
  Noticia_Redactor_tipoRedactor_idTipoRedactor INTEGER UNSIGNED ZEROFILL 
	NOT NULL,
  PRIMARY KEY(Noticia_Seccion_idSeccion, Noticia_idNoticia, 
		Multimedia_idMultimedia, 
	Noticia_Editor_idEditor, Noticia_Editor_Usuario_login, 
		Noticia_Redactor_idRedactor, 
	Noticia_Redactor_Usuario_login, 
		Noticia_Redactor_tipoRedactor_idTipoRedactor),
  INDEX Noticia_has_Multimedia_FKIndex1(Noticia_idNoticia, 
		Noticia_Seccion_idSeccion, 
	Noticia_Editor_Usuario_login, Noticia_Editor_idEditor, 
	Noticia_Redactor_tipoRedactor_idTipoRedactor, 
		Noticia_Redactor_Usuario_login, 
	Noticia_Redactor_idRedactor),
  INDEX Noticia_has_Multimedia_FKIndex2(Multimedia_idMultimedia),
  FOREIGN KEY(Noticia_idNoticia, Noticia_Seccion_idSeccion, 
		Noticia_Editor_Usuario_login, 
	Noticia_Editor_idEditor, Noticia_Redactor_tipoRedactor_idTipoRedactor, 
	Noticia_Redactor_Usuario_login, Noticia_Redactor_idRedactor)
    REFERENCES Noticia(idNoticia, Seccion_idSeccion, Editor_Usuario_login, 
	Editor_idEditor, Redactor_tipoRedactor_idTipoRedactor, 
	Redactor_Usuario_login, 
	Redactor_idRedactor)
      ON DELETE NO ACTION
      ON UPDATE NO ACTION,
  FOREIGN KEY(Multimedia_idMultimedia)
    REFERENCES Multimedia(idMultimedia)
      ON DELETE NO ACTION
      ON UPDATE NO ACTION
)
TYPE=InnoDB;


