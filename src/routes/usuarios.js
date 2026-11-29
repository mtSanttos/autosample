var express = require("express");
var router = express.Router();
var usuarioController = require("../controllers/usuarioController");
var sessao = require("../sessao");

router.post("/cadastrar", usuarioController.cadastrar);
router.post("/autenticar", usuarioController.autenticar);
router.get("/por-funcao", usuarioController.contarPorFuncao);
router.get("/por-proximidade", usuarioController.contarPorProximidade);

router.get("/sessao", sessao.exigirSessao, usuarioController.consultarConta);
router.delete("/sessao", usuarioController.encerrarSessao);

router.get("/conta", sessao.exigirSessao, usuarioController.consultarConta);
router.put("/conta", sessao.exigirSessao, usuarioController.atualizarConta);
router.delete("/conta", sessao.exigirSessao, usuarioController.excluirConta);

router.get("/perfil-musical", sessao.exigirSessao, usuarioController.consultarPerfil);
router.post("/perfil-musical", sessao.exigirSessao, usuarioController.salvarPerfil);
router.put("/perfil-musical", sessao.exigirSessao, usuarioController.salvarPerfil);
router.delete("/perfil-musical", sessao.exigirSessao, usuarioController.excluirPerfil);

module.exports = router;
