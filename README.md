<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:b45309,100:3b1d0f&height=120&section=header" alt="" />
</p>

<h1 align="center">Autosample</h1>

<p align="center">
  <b>Sample da minha própria vida. <i>Rimas, caminhada e bastidores.</i></b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Node.js-API-b45309?style=for-the-badge&logo=nodedotjs&logoColor=fff7ed" alt="Node.js" />
  <img src="https://img.shields.io/badge/MySQL-Banco%20de%20Dados-b45309?style=for-the-badge&logo=mysql&logoColor=fff7ed" alt="MySQL" />
  <img src="https://img.shields.io/badge/HTML%20%2B%20CSS%20%2B%20JS-Site-b45309?style=for-the-badge&logo=html5&logoColor=fff7ed" alt="HTML, CSS e JS" />
</p>


<p align="center">
  <img src=".docs/.assets/capa.png" alt="Capa do Autosample" />
</p>

## 📚 Documentação do projeto

- [Documentação geral do Autosample (.docx)](.docs/documentacao-diagramas/documentacao-autosample.docx)
- [Diário de prompts do Autosample (.docx)](.docs/documentacao-diagramas/diario-de-prompts-autosample.docx)

## 🎤 Sobre o projeto

Escrevo rap desde os 17 anos. O Autosample é o meu caderno aberto: um site pessoal que conta a minha caminhada, reúne as letras que saíram de cada fase da vida e mostra o contexto por trás delas.

O nome vem do hip hop. Sample é pegar um pedaço de algo e transformar em outra coisa. Aqui, o pedaço é a minha própria história (*auto*). O subtítulo, **My Life**, é o título do meu "livro da vida", inspirado na música de Roy Ayers, um dos artistas mais sampleados da história do rap.

Projeto individual de faculdade, que conecta três frentes: **técnica** (site com cadastro e login, API em Node.js e banco de dados), **pesquisa e inovação** (como referências culturais e o processo criativo moldam identidade e estilo) e **socioemocional** (autoconhecimento e manejo de emoções através da escrita).

O projeto nasceu com **3 objetivos**:

|   | Objetivo | Descrição |
| - | -------- | --------- |
| ✍️ | **Autoconhecimento** | Transformar vivências, fases difíceis e conquistas em letra, e enxergar a própria evolução ao longo do tempo. |
| 🕰️ | **Memória e processo** | Contar minha caminhada desde a infância e mostrar os bastidores das minhas músicas. |
| 🤝 | **Troca com a cena** | Abrir o caderno para quem quiser ler minhas poesias, ouvir as faixas e conhecer minhas referências. |

## ⚙️ Como funciona

### O que dá para fazer

- **Home** com uma linha do tempo em fotos, da infância às gravações, e o cartão **Minhas raízes**.
- **Acervo público** com poesias, músicas, Top 5 referências, Top 5 álbuns e faixas Old School.
- **Admin** para cadastrar, editar e excluir itens do acervo e marcar várias emoções por obra.
- **Meu Perfil** para editar ou excluir a própria conta e cadastrar, editar ou excluir o perfil musical.
- **Dashboard** com quatro indicadores, barras de obras por emoção, evolução da intensidade média por ano e conjuntos de emoções das poesias e músicas.

### Diagrama da solução técnica

![Solução técnica do Autosample com o navegador, o servidor Node.js e o MySQL em uma VM](.docs/documentacao-diagramas/Gemini_Generated_Image_xfaq9pxfaq9pxfaq%20%281%29.jpg)

A imagem mostra um cenário com MySQL em uma VM na porta `3307`. Na configuração local de exemplo, `DB_PORT` é `3306`.

<details>
<summary>Arquitetura da aplicação em Mermaid</summary>

```mermaid
flowchart TB
    P["Visitante ou administrador"]
    CDN["CDN do Chart.js"]

    subgraph Navegador
        UI["Páginas HTML, CSS e JavaScript"]
        Chart["Chart.js no dashboard"]
        UI --> Chart
    end

    subgraph Servidor["Servidor local · Node.js + Express"]
        App["app.js"]
        Rotas["Rotas da API"]
        Sessao["Middleware de sessão e permissões"]
        Controllers["Controllers"]
        Models["Models"]
        Conexao["mysql2 · pool de conexões"]
        App --> Rotas
        Rotas -->|Rotas públicas| Controllers
        Rotas -->|Rotas protegidas| Sessao
        Sessao --> Controllers
        Controllers --> Models
        Models --> Conexao
    end

    DB[("MySQL")]
    P --> UI
    CDN -->|Biblioteca de gráficos| Chart
    UI -->|HTTP e cookie de sessão| App
    App -->|Arquivos estáticos e respostas da API| UI
    Conexao <-->|Consultas e resultados SQL| DB
```

</details>

O Express serve os arquivos de `public/` e encaminha as chamadas da API. Os controllers validam a entrada, e os models enviam as consultas ao MySQL. O login cria uma sessão em memória que dura até oito horas ou até o servidor reiniciar. O cookie `autosample_sessao` identifica a sessão, e o servidor confere o perfil da conta nas rotas administrativas.

### Diagrama de fluxo de dados

![Fluxo de dados do Autosample com o percurso da requisição e da resposta entre o front-end e o MySQL](.docs/documentacao-diagramas/diagrama-1-fluxo-de-dados.png)

<details>
<summary>Fluxo do dashboard em Mermaid</summary>

```mermaid
sequenceDiagram
    participant Site as Dashboard
    participant API as Rota Express
    participant C as Controller
    participant M as Model
    participant DB as MySQL
    participant G as Chart.js

    Site->>API: GET /dashboard/emocoes-acervo via pedirDados
    API->>C: Chama buscarEmocoesAcervo
    C->>M: Solicita os dados de poesias e músicas
    M->>DB: Consulta totais, emoções e médias por ano
    DB-->>M: Retorna os resultados das consultas
    M-->>C: Entrega os resultados por formato
    C-->>Site: Responde com JSON consolidado
    Site->>Site: Calcula os quatro indicadores e os conjuntos
    Site->>G: Envia os dados para os gráficos de barras e de linha
```

</details>

Para cada formato, o SQL conta todas as obras, agrega as emoções do catálogo com `LEFT JOIN` e calcula as médias anuais dos registros de intensidade com `YEAR(dtCriacao)`. A média geral dá o mesmo peso a cada intensidade registrada na escala de 1 a 5. O conjunto exclusivo de poesias, a intersecção e o conjunto exclusivo de músicas usam as emoções que têm pelo menos um vínculo.

### Rotas principais

| Método e caminho | Acesso | Função |
| ---------------- | ------ | ------ |
| `POST /usuarios/cadastrar` e `POST /usuarios/autenticar` | Público | Cadastro e login |
| `GET /usuarios/sessao` e `GET/PUT/DELETE /usuarios/conta` | Usuário autenticado | Consultar sessão e gerenciar a própria conta |
| `GET/POST/PUT/DELETE /usuarios/perfil-musical` | Usuário autenticado | Consultar e gerenciar o perfil musical |
| `GET /dashboard/emocoes-acervo` | Público | Totais, catálogo de emoções e série anual do dashboard |
| `GET /dashboard/listar-poesias` e `GET /dashboard/listar-musicas` | Público | Listar as obras do acervo |
| `GET /acervo/referencias`, `GET /acervo/albuns` e `GET /acervo/old-school` | Público | Listar as coleções de referência |
| `POST /dashboard/cadastrar-poesia` e `POST /dashboard/cadastrar-musica` | Admin | Cadastrar obras e seus vínculos de emoção |

## 🛠️ Tecnologias e documentação oficial

| Camada | Tecnologia e documentação |
| ------ | ------------------------- |
| API | [Node.js](https://nodejs.org/docs/latest/api/) e [Express 4](https://expressjs.com/en/4x/api/) |
| Banco de dados | [MySQL 8.0](https://dev.mysql.com/doc/refman/8.0/en/) e [MySQL Workbench](https://dev.mysql.com/doc/workbench/en/) |
| Acesso ao banco | [MySQL2](https://sidorares.github.io/node-mysql2/docs) |
| Configuração | [dotenv](https://github.com/motdotla/dotenv) para ler as variáveis de `.env.dev` |
| Site | HTML, CSS e JavaScript, com [Fetch API](https://developer.mozilla.org/en-US/docs/Web/API/Fetch_API/Using_Fetch) no navegador |
| Gráficos | [Chart.js](https://www.chartjs.org/docs/latest/) |
| Base do projeto | [Web Data Viz da SPTech](https://github.com/BandTec/web-data-viz) |
| Diagramas do README | [Mermaid no GitHub](https://docs.github.com/en/get-started/writing-on-github/working-with-advanced-formatting/creating-diagrams) |

## 📁 Estrutura do repositório

```
autosample/
├── .docs/
│   ├── .assets/       # imagens de identidade visual
│   └── documentacao-diagramas/ # documentação, diário de prompts e diagramas
├── public/            # front-end: o que o usuário vê
│   ├── index.html     # home
│   ├── login.html
│   ├── cadastro.html
│   ├── admin.html
│   ├── acervo.html
│   ├── perfil.html
│   ├── dashboard/
│   │   └── dashboard.html
│   ├── css/           # estilo.css, dashboard.css, home.css
│   ├── js/
│   └── assets/        # imagens
├── src/               # back-end
│   ├── routes/        # caminhos da API
│   ├── controllers/   # validações e regras
│   ├── models/        # queries SQL
│   └── database/      # config.js e script das tabelas
├── app.js             # liga tudo e sobe o servidor
├── package.json       # bibliotecas do projeto
├── .env.example       # modelo das variáveis, sem valores
├── LICENSE
└── README.md
```

## 🗄️ Banco de dados

O esquema atual está em [script-tabelas.sql](src/database/script-tabelas.sql). O DER abaixo documenta o modelo do banco.

![Diagrama entidade-relacionamento do Autosample com as tabelas do acervo, usuários e emoções](.docs/documentacao-diagramas/DER-autosample.png)

| Tabela | O que guarda |
| ------ | ------------ |
| `usuario` | Conta, e-mail único, senha em texto puro, proximidade, função e perfil de acesso |
| `poesia` | Título, versos e autoria |
| `musica` | Título, artista, link e autoria |
| `emocao` | Sete emoções fixas com nomes únicos |
| `poesia_emocao` | Vínculo de cada poesia com suas emoções e a intensidade de 1 a 5 |
| `musica_emocao` | Vínculo de cada música com suas emoções e a intensidade de 1 a 5 |
| `top_referencias` | Referências pessoais com posições únicas de 1 a 5 |
| `top_albuns` | Álbuns de referência com posições únicas de 1 a 5 |
| `old_school` | Faixas Old School, artista, ano e impacto |
| `perfil_musical` | Bio, favoritos e rede social, com um perfil por conta |

Ao colocar várias emoções em uma obra, o HTML oferece os campos, o JavaScript reúne os valores em um vetor e envia um único `fetch`. O controller valida a lista. O model usa a mesma conexão para salvar a obra e seus vínculos em uma transação. Se uma etapa falhar, o MySQL desfaz a operação inteira.

## 🚀 Como rodar

1. Instale as dependências com `npm install`.
2. Copie `.env.example` para `.env.dev` e preencha os dados do MySQL local.
3. Para um banco novo, crie o schema `autosample` no MySQL Workbench e mantenha `DB_DATABASE=autosample` no `.env.dev`. Em [script-tabelas.sql](src/database/script-tabelas.sql), execute a criação das tabelas e o `INSERT INTO emocao`. A carga de exemplo posterior usa IDs fixos de autor, obra e emoção. Para importar as músicas dessa carga, preencha também as cinco datas que estão como `NULL`.
4. Se o banco já tem as dez tabelas, selecione o schema e execute [atualizar-crud.sql](src/database/atualizar-crud.sql). O script conserva os registros e avisa se houver nomes de emoção ou posições repetidas. Nessa situação, revise os registros apontados antes de rodar novamente.
5. Inicie com `npm run dev` e abra `http://localhost:3333`.

### Primeiro administrador local

Crie sua conta pela tela de cadastro. No MySQL Workbench, com o schema selecionado, promova o e-mail que acabou de cadastrar.

```sql
UPDATE usuario SET perfil = 'admin' WHERE email = 'seu-email@exemplo.com';
```

Entre pela tela de login para abrir o Admin.

## 🔗 Arquivos de referência

| Documento | Link |
| --------- | ---- |
| Diagrama do banco | [DER-autosample.png](.docs/documentacao-diagramas/DER-autosample.png) |
| Modelo editável do banco | [DER-Autosample.mwb](.docs/documentacao-diagramas/DER-Autosample.mwb) |
| Esquema implementado | [script-tabelas.sql](src/database/script-tabelas.sql) |

## 📍 Status

- [x] Ideia e nome definidos
- [x] Banco de dados modelado
- [x] API: cadastro e login
- [x] CRUD do acervo e do perfil musical
- [ ] Site
- [ ] Pesquisa e documentação
- [ ] Revisão final

## 👤 Autor

| Nome | Contato |
| ---- | ------- |
| Matheus Santos | matheus.dsantos@sptech.school |

<p align="center"><i>i s2 myLife</i></p>

<p align="center">
  <img src="https://capsule-render.vercel.app/api?type=waving&color=0:3b1d0f,100:b45309&height=110&section=footer" alt="" />
</p>
