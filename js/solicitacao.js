function SolicitaEnviaReserva() {
    var nome = $('nome');
    var unidade = $('unidade');
    var profissao = $('profissao');
    var email = $('email');
    var telef = $('telefone');
    var logado = $('logado');
    var alias = $('alias').value;
    if (logado.value == 'False') {
        if (nome.value == '') {
            $('textErro').innerHTML = message.msg9 + '<br /><br />';
            nome.focus();
            return;
        }
        if (email.value == '') {
            $('textErro').innerHTML = message.msg11 + '<br /><br />';
            email.focus();
            return;
        } else {
            if (!validaMail(email.value)) {
                $('textErro').innerHTML = message.msg12 + '<br /><br />';
                email.focus();
                return;
            }
        }
        if (telef.value == '') {
            $('textErro').innerHTML = message.msg37 + '<br /><br />';
            telef.focus();
            return;
        } else {
            if (isNaN(telef.value)) {
                $('textErro').innerHTML = message.msg38 + '<br /><br />';
                telef.focus();
                return;
            }
        }
    } else {
        if (email.value == '') {
            $('textErro').innerHTML = message.msg39 + '<br /><br />';
            email.focus();
            return;
        } else {
            if (!validaMail(email.value)) {
                $('textErro').innerHTML = message.msg12 + '<br /><br />';
                email.focus();
                return;
            }
        }
    }
    ctygNextPag('?acao=reserva_solicitacao&alias=' + alias + '&nome=' + nome.value + '&unidade=' + unidade.value + '&profissao=' + profissao.value + '&email=' + email.value + '&telef=' + telef.value, 'solicitacao', 'Resp', false);
    return;
}

function onCarregadoSolicitacao() {
    try {
        $('nome').focus();
    } catch (e) {}
    return;
}

function onExcluiSolicitacao() {
    var alias = $('alias').value;
    ctygNextPag('?acao=solicitacao_lista&alias=' + alias, 'solicitacao', 'Resp', false, onCarregadoSolicitacao);
    return;
}