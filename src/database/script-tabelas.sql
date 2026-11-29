-- CREATE DATABASE autosample;

USE autosample;


CREATE TABLE usuario (
id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
nome	varchar(50) NOT NULL,
email	varchar(100) NOT NULL UNIQUE,
senha	varchar(255)NOT NULL,
proximidade	varchar(30),
funcao	varchar(30),
perfil varchar(10) NOT NULL DEFAULT 'visitante',
dt_cadastro	DATETIME DEFAULT CURRENT_TIMESTAMP,
CONSTRAINT chk_perfil CHECK (perfil IN ('admin', 'visitante'))
);

CREATE TABLE emocao (
  idEmocao INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(45) NOT NULL,
  PRIMARY KEY (idEmocao),
  CONSTRAINT uk_emocao_nome UNIQUE (nome),
  CONSTRAINT chk_nome CHECK (nome IN ('amor', 'saudade', 'verdade', 'tristeza', 'alegria', 'realizacao', 'orgulho'))
);

CREATE TABLE poesia (
  idPoesia INT NOT NULL AUTO_INCREMENT,
  titulo VARCHAR(100) NOT NULL,
  texto TEXT NOT NULL,
  dtCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  fkUsuario INT NOT NULL,
  PRIMARY KEY (idPoesia),
  FOREIGN KEY (fkUsuario) REFERENCES usuario(id)
  );
  
  CREATE TABLE musica (
  idMusica INT NOT NULL AUTO_INCREMENT,
  titulo VARCHAR(100) NOT NULL,
  artista VARCHAR(100) NOT NULL,
  link VARCHAR(255),
  dtCriacao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  fkUsuario INT NOT NULL,
  PRIMARY KEY (idMusica),
  FOREIGN KEY (fkUsuario) REFERENCES usuario(id)
);

CREATE TABLE poesia_emocao (
  fkPoesia INT NOT NULL,
  fkEmocao INT NOT NULL,
  intensidade TINYINT NOT NULL,
  PRIMARY KEY (fkPoesia, fkEmocao),
  FOREIGN KEY (fkPoesia) REFERENCES poesia(idPoesia),
  FOREIGN KEY (fkEmocao) REFERENCES emocao(idEmocao),
  CHECK (intensidade BETWEEN 1 AND 5)
);

CREATE TABLE musica_emocao (
  fkMusica INT NOT NULL,
  fkEmocao INT NOT NULL,
  intensidade TINYINT NOT NULL,
  PRIMARY KEY (fkMusica, fkEmocao),
  FOREIGN KEY (fkMusica) REFERENCES musica(idMusica),
  FOREIGN KEY (fkEmocao) REFERENCES emocao(idEmocao),
  CHECK (intensidade BETWEEN 1 AND 5)
);

CREATE TABLE top_referencias (
  idReferencias INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(100) NOT NULL,
  genero VARCHAR(100) NOT NULL,
  origem VARCHAR(100),      
  impacto TEXT NOT NULL,            
  link VARCHAR(255),
  posicao TINYINT NOT NULL,          
  dtCriacao DATETIME DEFAULT CURRENT_TIMESTAMP,
  fkUsuario INT NOT NULL,
  FOREIGN KEY (fkUsuario) REFERENCES usuario(id),
  CONSTRAINT uk_referencias_posicao UNIQUE (posicao),
  CONSTRAINT chk_posicao_ref CHECK (posicao BETWEEN 1 AND 5)
);

CREATE TABLE top_albuns (
  idAlbum INT PRIMARY KEY AUTO_INCREMENT,
  titulo VARCHAR(100) NOT NULL,     
  artista VARCHAR(100) NOT NULL,   
  genero VARCHAR(100) NOT NULL,
  ano INT,                         
  faixa_destaque VARCHAR(100),      
  impacto TEXT NOT NULL,            
  link VARCHAR(255),
  posicao TINYINT NOT NULL,         
  dtCriacao DATETIME DEFAULT CURRENT_TIMESTAMP,
  fkUsuario INT NOT NULL,
  FOREIGN KEY (fkUsuario) REFERENCES usuario(id),
  CONSTRAINT uk_albuns_posicao UNIQUE (posicao),
  CONSTRAINT chk_posicao_album CHECK (posicao BETWEEN 1 AND 5)
);

CREATE TABLE old_school (
  idOldSchool INT PRIMARY KEY AUTO_INCREMENT,
  titulo VARCHAR(100) NOT NULL,     
  artista VARCHAR(100) NOT NULL,     
  ano INT,                           
  impacto TEXT,                      
  link VARCHAR(255),                
  dtCriacao DATETIME DEFAULT CURRENT_TIMESTAMP,
  fkUsuario INT NOT NULL,
  FOREIGN KEY (fkUsuario) REFERENCES usuario(id)
);

CREATE TABLE perfil_musical (
  idPerfil INT PRIMARY KEY AUTO_INCREMENT,
  bio TEXT,                           
  estilo_favorito VARCHAR(50),        
  artista_favorito VARCHAR(100),     
  link_rede_social VARCHAR(255),             
  fkUsuario INT NOT NULL UNIQUE,      
  FOREIGN KEY (fkUsuario) REFERENCES usuario(id)
);


INSERT INTO emocao (nome)
VALUES ('amor'), ('saudade'), ('verdade'), ('tristeza'), ('alegria'), ('realizacao'), ('orgulho');


INSERT INTO poesia (titulo, texto, dtCriacao, fkUsuario) VALUES
('Resistência', 'Resistente como as raízes de um Baobá\nMeu sangue tem as forças da Mãe África\nSangue forte, SANGUE, sangue escravizado\nSangue trabalhador, Preto\nSangue Derramado\nComo minhas lágrimas ao saber de histórias\nDos irmãos antigos, são negras memórias\nFico entristecido, ao mesmo tempo em fúria\nTanto sofrimento, situações injustas\nNaquele tempo, a resistência é mato\nAtualmente também é necessário\nLevantamos o país, igrejas, palácios\nFoi tudo construído com nossos próprios braços\nAlguns viraram vitimas de assassinatos\nFoi essa a recompensa\nDo duro trabalho, sem autoconsciência\nAlguns manipularam tipo massa de manobra\nSão muitos que ainda são contra lei de cotas', '2017-11-17 22:39:22', 1),
('Sem margem para erros', 'Eles se sentem ameaçados,\nAtravessam pro outro lado,\nMe querem enjaulado\n Eles vão ser contrariados,\nInvestindo no meu saldo,\nFoco no alto salário,\nflow muito extraordinário\nMano, tem que dar certo\n Eu só tenho uma chance,\n eu não tenho privilégio\n O bote certeiro\nsem margem pra erro \nSomos fortes, somos preto \nSabemos muito bem o peso\n Não é questão de se limitar... Vou buscar o meu lugar\nHerdeiros de Mãe Afrika', '2019-11-19 22:47:25', 1),
('Real MC', 'Erguendo a cabeça, me mantendo firme\n O que eu vivo alguns só vê em filme\n O verdadeiro MC cumprindo seu papel \nEu não vou deixar o meu povo ao léu \nA minha estratégia tá feita, o plano está armado \nEu não vou parar vou deixa o meu recado\n Muito para poucos, pouco para muitos\n O capitalismo que governa esse mundo \nO meu povo precisa de mais\n Ninguém mandou você tirar a nossa paz \nUm negro nunca pode descansar, temos que ficar atentos\n Fica esperto irmão a todo momento!\n Na rua é assim, a polícia é racista \nPra eles a cor preta... é uma pista \nInfelizmente se não for preso, vai pras mãos do legista \nEu não sou mais um, sou idealista\n Sou otimista, vou buscar minhas conquista', '2018-11-20 22:52:49', 1),
('Ying & Yang', 'Sem meias palavras, vou seguindo a poesia\nContrariando a estatística, esse é meu dia-a-dia\nO sistema não vai aguentar quando eu começa a rimar\nCom ele eu aprendi a contraria as estatística\nO RAP com certeza mudou a minha vida\nEle é um cano na nuca do sistema\nPlayboy que vê a gente rapidamente nos condena.\nContra o preconceito ele luta também\nContra o capitalismo que nos faz de refém\nO RAP na verdade é uma missão humanitária\nUma só força, mais que necessária\nDe verso em verso, falando verdades mais a fundo\nIdeologias e realidades em rima, a cada segundo\nUm manifesto de revolução\nToda a favela em união.\nMuitas visões de uma realidade\nVários maloqueiro pronto pro combate\nO rap é como yin e yang\nUma parte se contém, a outra quer ver sangue', '2020-11-18 22:57:11', 1);

INSERT INTO poesia_emocao (fkPoesia, fkEmocao, intensidade) VALUES
(13, 7, 3),
(14, 3, 4),
(15, 7, 5),
(16, 7, 4);

INSERT INTO musica (titulo, artista, link, dtCriacao, fkUsuario) VALUES
('Jaco The North Face', 'X', 'https://youtu.be/TuqEhjvIhM4?si=d_Pgp3l56uc6cT4E', '2026-11-29 12:12:31', 1),
('Vai Mudar', 'Desafetos do Sistema ft. X', 'https://youtu.be/HQAdmhGVdhs?si=UXq-_Q6Rzo-9GHsV', NULL, 1),
('Só Resiste Quem É', 'Desafetos do Sistema ft. X', 'https://youtu.be/rw9kfP8xZ_0?si=uUDc-hMCj_Pa4Lv8', NULL, 1),
('Vai Pra Luta ou Vai Pra Lona', 'Desafetos do Sistema ft. X', 'https://youtu.be/TgH2joHVxRA?si=JWWP47DIMMvYytyO', NULL, 1),
('Golden Era', 'X', 'https://youtu.be/8A1epM8u_u4?si=J8Wtpvs2IC8WwqUv', NULL, 1),
('Hospício', 'Neve Gucci ft. André Domingos & X', 'https://youtu.be/5POyCXrlimE?si=J2A-C9QyH81zsLWK', NULL, 1);

INSERT INTO musica_emocao (fkMusica, fkEmocao, intensidade) VALUES
(1, 5, 4),
(1, 1, 4),
(2, 6, 5),
(2, 3, 5),
(3, 3, 4),
(4, 7, 5),
(5, 5, 4),
(5, 7, 4),
(6, 5, 4),
(6, 1, 5);


SHOW TABLES;


SELECT e.nome,
       COUNT(*) AS total,
       AVG(pe.intensidade) AS media
FROM poesia_emocao AS pe
JOIN emocao AS e ON e.idEmocao = pe.fkEmocao
GROUP BY e.nome;


SELECT table_name, column_name, referenced_table_name, referenced_column_name
FROM information_schema.key_column_usage
WHERE table_schema = DATABASE() AND referenced_table_name IS NOT NULL;

select * FROM poesia;
