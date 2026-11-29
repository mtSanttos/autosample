var express = require("express");
var router = express.Router();
var acervoController = require("../controllers/acervoController");
var sessao = require("../sessao");

var admin = [sessao.exigirSessao, sessao.exigirAdmin];

function registrarColecao(colecao) {
    var rota = "/" + colecao;

    function escolherColecao(req, res, next) {
        req.colecaoAcervo = colecao;
        next();
    }

    router.get(rota, escolherColecao, acervoController.listar);
    router.post(rota, admin, escolherColecao, acervoController.salvar);
    router.put(rota + "/:id", admin, escolherColecao, acervoController.salvar);
    router.delete(rota + "/:id", admin, escolherColecao, acervoController.excluir);
}

registrarColecao("referencias");
registrarColecao("albuns");
registrarColecao("old-school");

module.exports = router;
