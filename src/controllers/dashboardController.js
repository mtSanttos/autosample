var dashboardModel = require("../models/dashboardModel");
var validacao = require("../validacao");

var camposPoesia = [
    ["titulo", "título", 100, true],
    ["texto", "texto", "texto longo", true]
];
var camposMusica = [
    ["titulo", "título", 100, true],
    ["artista", "artista", 100, true],
    ["link", "link", "link", false]
];

async function buscarEmocoesPoesia(req, res, next) {
    try {
        res.json(await dashboardModel.buscarEmocoesPoesia());
    } catch (erro) {
        next(erro);
    }
}

function agruparPorDia(registros) {
    var dias = [];
    var dia;
    var somaNotas = 0;
    var quantidade = 0;

    for (var i = 0; i < registros.length; i++) {
        var registro = registros[i];
        var dataCadastro = registro.dtCriacao;
        // O DATETIME do MySQL representa o horário local de cadastro.
        var data = dataCadastro.getFullYear() + "-"
            + String(dataCadastro.getMonth() + 1).padStart(2, "0") + "-"
            + String(dataCadastro.getDate()).padStart(2, "0");

        if (!dia || dia.data !== data) {
            dia = { data: data, intensidadeMedia: null };
            dias.push(dia);
            somaNotas = 0;
            quantidade = 0;
        }

        var total = Number(registro.total);
        somaNotas += Math.round(Number(registro.media) * total);
        quantidade += total;
        dia.intensidadeMedia = somaNotas / quantidade;
    }

    return dias;
}

async function buscarEmocoesAcervo(req, res, next) {
    try {
        var dados = await dashboardModel.buscarEmocoesAcervo();
        var poesias = dados.poesias;
        var musicas = dados.musicas;
        var emocoes = [];

        // As duas consultas partem do mesmo catálogo, ordenado pelo nome.
        for (var i = 0; i < poesias.emocoes.length; i++) {
            var poesia = poesias.emocoes[i];
            var musica = musicas.emocoes[i];
            var totalPoesias = Number(poesia.total);
            var totalMusicas = Number(musica.total);
            // A intensidade é inteira. Média vezes contagem recupera a soma das notas.
            var somaPoesias = Math.round(Number(poesia.media) * totalPoesias);
            var somaMusicas = Math.round(Number(musica.media) * totalMusicas);
            var total = totalPoesias + totalMusicas;

            emocoes.push({
                nome: poesia.nome,
                totalPoesias: totalPoesias,
                totalMusicas: totalMusicas,
                mediaPoesias: totalPoesias > 0 ? somaPoesias / totalPoesias : null,
                mediaMusicas: totalMusicas > 0 ? somaMusicas / totalMusicas : null,
                intensidadeMedia: total > 0 ? (somaPoesias + somaMusicas) / total : null
            });
        }

        res.json({
            totalPoesias: Number(poesias.total),
            totalMusicas: Number(musicas.total),
            escalaMaxima: 5,
            emocoes: emocoes,
            evolucao: {
                poesias: agruparPorDia(poesias.registros),
                musicas: agruparPorDia(musicas.registros)
            }
        });
    } catch (erro) {
        next(erro);
    }
}

async function listarEmocoes(req, res, next) {
    try {
        res.json(await dashboardModel.listarEmocoes());
    } catch (erro) {
        next(erro);
    }
}

async function listarPoesias(req, res, next) {
    try {
        res.json(await dashboardModel.listarObras("poesia"));
    } catch (erro) {
        next(erro);
    }
}

async function listarMusicas(req, res, next) {
    try {
        res.json(await dashboardModel.listarObras("musica"));
    } catch (erro) {
        next(erro);
    }
}

function lerEmocoes(corpo) {
    // Os cadastros antigos enviavam só uma emoção fora do vetor.
    var lista = corpo.emocoes;
    if (lista === undefined) lista = [{ nome: corpo.emocao, intensidade: corpo.intensidade }];

    var emocoes = [];
    if (Array.isArray(lista) && lista.length <= 7) {
        for (var item of lista) {
            var nome = validacao.texto(item?.nome, 45);
            var intensidade = validacao.inteiro(item?.intensidade, 1, 5);
            if (!nome || intensidade === null ||
                emocoes.some(function (emocao) { return emocao.nome === nome; })) break;

            emocoes.push({ nome: nome, intensidade: intensidade });
        }
        if (emocoes.length === lista.length) return emocoes;
    }

    var erro = new Error("Escolha emoções diferentes e informe intensidades de 1 a 5.");
    erro.status = 400;
    throw erro;
}

async function salvarObra(req, res, next, tipo, campos) {
    try {
        var novo = req.method === "POST";
        var id = novo ? null : validacao.inteiro(req.params.id, 1, 2147483647);
        if (!novo && id === null) return res.status(400).send("ID inválido.");

        var dados = validacao.lerCampos(req.body, campos);
        var emocoes = lerEmocoes(req.body);
        var resultado = await dashboardModel.salvarObra(tipo, id, dados, emocoes, req.usuario.id);
        if (!resultado) return res.status(404).send("Obra não encontrada.");

        res.status(novo ? 201 : 200).json(resultado);
    } catch (erro) {
        next(erro);
    }
}

function salvarPoesia(req, res, next) {
    return salvarObra(req, res, next, "poesia", camposPoesia);
}

function salvarMusica(req, res, next) {
    return salvarObra(req, res, next, "musica", camposMusica);
}

async function excluirObra(req, res, next, tipo) {
    try {
        var id = validacao.inteiro(req.params.id, 1, 2147483647);
        if (id === null) return res.status(400).send("ID inválido.");

        var excluida = await dashboardModel.excluirObra(tipo, id);
        if (!excluida) return res.status(404).send("Obra não encontrada.");

        res.sendStatus(204);
    } catch (erro) {
        next(erro);
    }
}

function excluirPoesia(req, res, next) {
    return excluirObra(req, res, next, "poesia");
}

function excluirMusica(req, res, next) {
    return excluirObra(req, res, next, "musica");
}

module.exports = {
    buscarEmocoesPoesia, buscarEmocoesAcervo, listarEmocoes, listarPoesias, listarMusicas,
    salvarPoesia, salvarMusica, excluirPoesia, excluirMusica
};
