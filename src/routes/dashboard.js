var express = require("express");
var router = express.Router();
var dashboardController = require("../controllers/dashboardController");
var sessao = require("../sessao");

var admin = [sessao.exigirSessao, sessao.exigirAdmin];

router.get("/emocoes-poesia", dashboardController.buscarEmocoesPoesia);
router.get("/emocoes-acervo", dashboardController.buscarEmocoesAcervo);
router.get("/emocoes", dashboardController.listarEmocoes);
router.get("/listar-poesias", dashboardController.listarPoesias);
router.get("/listar-musicas", dashboardController.listarMusicas);

router.post("/cadastrar-poesia", admin, dashboardController.salvarPoesia);
router.put("/poesias/:id", admin, dashboardController.salvarPoesia);
router.delete("/poesias/:id", admin, dashboardController.excluirPoesia);

router.post("/cadastrar-musica", admin, dashboardController.salvarMusica);
router.put("/musicas/:id", admin, dashboardController.salvarMusica);
router.delete("/musicas/:id", admin, dashboardController.excluirMusica);

module.exports = router;
