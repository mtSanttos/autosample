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
