function pegaPagTitulo(view, acao) {
    switch (view) {
        case "vbiblqta0":
        case "vbiblqta1":
            return message.estatisticaGeral;
            break;
        case "vbiblass0":
            return message.listaDeAssuntos;
            break;
        case "vbiblaut0":
            return message.listaDeAutores;
            break;
        case "vbibledi0":
            return message.listaDeEditores;
            break;
        case "vbiblemc0":
            return message.expMaisConsultados;
            break;
        case "vbibltit0":
            switch (acao.toUpperCase()) {
                case "LISTA":
                    return message.listaDeTitulos;
                    break;
                case "BUSCA":
                    return message.resultadoDeBusca;
                    break;
                case "NOVA_AQUISICAO":
                    return message.novasAquisicoes;
                    break;
            }
            break;
        case "vbibltit3":
            return message.listaDeTitulos;
            break;
        case "vbiblusu0":
            return message.listaDeUsuarios;
            break;
        case "vbiblusu1":
            return message.dadosDoUsuario;
            break;
        case "vbiblalt0":
            return message.dadosDoUsuario;
            break;
        case "vbiblalt1":
            return message.alterarSenha;
            break;
        case "vbiblusu2":
            return message.situacaoUsuario;
            break;
        case "vbiblper0":
            return message.listaDePeriodicos;
            break;
        case "vbiblcol0":
            return message.listaDeColecao;
            break;
        case "vbiblidi0":
            return message.listaDeIdiomas;
            break;
        case "vbiblome0":
            return message.obrasMaisEmprestadas;
            break;
        case "vbiblfme0":
            return message.fascMaisEmprestados;
            break;
        case "vbiblnaqp0":
            return message.novasAquisicoes;
            break;
        case "vbibltit1":
            return message.sumario;
            break;
        case "vbibluni1":
            return message.listaDeUnidades;
            break;
        case "servicos":
            return message.servicos;
            break;
        case "regulamentos":
            return message.regulamentos;
            break;
        case "politicas":
            return message.politicas;
            break;
        case "contato":
            return message.contato;
            break;
        case "sugestaoCompra":
            return message.sugestoesCompra;
            break;
        case "linksintere":
            return message.linksInteressantes;
            break;
        case "basedados":
            return message.baseDeDadosOnLine;
            break;
        case "regimento":
            return message.regimento;
            break;
        case "consulta":
            return message.consulta;
            break;
        case "consultaMec":
            return message.consultaAoMEC;
            break;
        case "interesse":
            return message.areaDeInteresse;
            break;
        case "sumario":
            return message.sumario;
            break;
        case "login":
            return message.login;
            break;
        case "erro":
            return message.erro + "!";
            break;
        case "ajuda":
            return message.ajuda;
            break;
        case "solicitacao":
            return message.solicitacaoReserva;
            break;
        case "esqueciSenha":
            return message.esqueciSenha;
            break;
        case "carregando":
            return message.carregando;
            break;
        case "vbiblsum0":
            return message.sumario;
            break;
        case "vbiblemp0":
            return message.renovacoes;
            break;
        case "vbiblemp1":
            return message.historicoEmprestimos;
            break;
        case "vbiblane0":
            return message.visualizarImagens;
            break;
        case "vbiblvol1":
            return message.volumesDisponiveis;
            break;
        case "vbiblcmt0":
            return message.comentariosSobreObra;
            break;
        case "solicitacaoEmpBib":
            return message.solicitacaoEmpBib;
            break;
        default:
			switch (acao.toUpperCase()) {
                case "LISTA_EBK":
                    return '<b>eBooks/EAD</b>';
                    break;
				default:
					return message.resultadoDeBusca;
					break;
            }
    }
}

function pegaImgTitVoltar(view, acao) {
    if ((view == "home") || (qtdBack == 0)) {
        $('imgTitVoltar').onclick = null;
        return "titLinha.gif";
    } else {
        $('imgTitVoltar').onclick = ctygBackPag;
        $('imgTitVoltar').className = 'Voltar';
        return "titVoltar" + $('language').value + ".gif";
    }
}

function pegaImgTitulo(view, acao) {
    var lang = $('language').value;
    switch (view) {
        case "vbiblqta0":
        case "vbiblqta1":
            return "titEstatisticaGeral" + lang + ".gif";
            break;
        case "vbiblass0":
            return "titAssuntos" + lang + ".gif";
            break;
        case "vbiblaut0":
            return "titAutores" + lang + ".gif";
            break;
        case "vbibledi0":
            return "titEditores" + lang + ".gif";
            break;
        case "vbiblemc0":
            return "titExpMaisConsultadas" + lang + ".gif";
            break;
        case "vbibltit0":
            switch (acao.toUpperCase()) {
                case "LISTA":
                    return "titTitulos" + lang + ".gif";
                    break;
                case "BUSCA":
                    return "titResultadoBusca" + lang + ".gif";
                    break;
                case "NOVA_AQUISICAO":
                    return "titNovasAquisicoes" + lang + ".gif";
                    break;
            }
            break;
        case "vbibltit3":
            return "titTitulos" + lang + ".gif";
            break;
        case "vbiblusu0":
            return "titUsuarios" + lang + ".gif";
            break;
        case "vbiblusu1":
            return "titDadosUsuario" + lang + ".gif";
            break;
        case "vbiblalt0":
            return "titDadosUsuario" + lang + ".gif";
            break;
        case "vbiblalt1":
            return "titMudaSenha" + lang + ".gif";
            break;
        case "vbiblusu2":
            return "titSituacao" + lang + ".gif";
            break;
        case "vbiblper0":
            return "titPeriodicos" + lang + ".gif";
            break;
        case "vbiblcol0":
            return "titColecao" + lang + ".gif";
            break;
        case "vbiblidi0":
            return "titIdiomas" + lang + ".gif";
            break;
        case "vbiblome0":
            return "titObrasMaisEmprestadas" + lang + ".gif";
            break;
        case "vbiblfme0":
            return "titFascMaisEmprestados" + lang + ".gif";
            break;
        case "vbiblnaqp0":
            return "titNovasAquisicoes" + lang + ".gif";
            break;
        case "vbibltit1":
            return "titDadosCompletos" + lang + ".gif";
            break;
        case "vbibluni1":
            return "titUnidades" + lang + ".gif";
            break;
        case "home":
            return "titHome" + lang + ".gif";
            break;
        case "servicos":
            return "titServicos" + lang + ".gif";
            break;
        case "regulamentos":
            return "titRegulamentos" + lang + ".gif";
            break;
        case "politicas":
            return "titPoliticas" + lang + ".gif";
            break;
        case "contato":
            return "titContato" + lang + ".gif";
            break;
        case "sugestaoCompra":
            return "titSugesComp" + lang + ".gif";
            break;
        case "linksintere":
            return "titLinksIntere" + lang + ".gif";
            break;
        case "basedados":
            return "titBaseDados" + lang + ".gif";
            break;
        case "regimento":
            return "titRegimento" + lang + ".gif";
            break;
        case "consulta":
            return "titConsulta" + lang + ".gif";
            break;
        case "consultaMec":
            return "titConsultaMec" + lang + ".gif";
            break;
        case "interesse":
            return "titInteresses" + lang + ".gif";
            break;
        case "sumario":
            return "titConsulta" + lang + ".gif";
            break;
        case "login":
            return "titLogin" + lang + ".gif";
            break;
        case "erro":
            return "titErro" + lang + ".gif";
            break;
        case "ajuda":
            return "titAjuda" + lang + ".gif";
            break;
        case "solicitacao":
            return "titReserva" + lang + ".gif";
            break;
        case "esqueciSenha":
            return "titEsqueciSenha" + lang + ".gif";
            break;
        case "carregando":
            return "titCarregando" + lang + ".gif";
            break;
        case "vbiblsum0":
            return "titResultadoBusca" + lang + ".gif";
            break;
        case "vbiblemp0":
            return "titRenovacao" + lang + ".gif";
            break;
        case "vbiblemp1":
            return "titHistoricoEmp" + lang + ".gif";
            break;
        case "vbiblane0":
            return "titImagem" + lang + ".gif";
            break;
        default:
            return "titResultadoBusca" + lang + ".gif";
    }
}

function carregaTitulo(view, acao) {
    document.title = 'BNPortal - ' + pegaPagTitulo(view, acao);
    try {
        if ($('imgTitulo')) {
            if ($('imgTitulo').nodeName == 'IMG') {
                $('imgTitulo').src = $('dir_img').value + pegaImgTitulo(view, acao);
            } else {
                $('imgTitulo').innerHTML = pegaPagTitulo(view, acao);
            }
        }
        if ($('imgTitVoltar')) {
            $('imgTitVoltar').src = $('dir_img').value + pegaImgTitVoltar(view, acao);
        }
    } catch (e) {}
}

