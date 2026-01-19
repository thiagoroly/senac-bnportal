function validar() {
    $('textErro').className = 'textErro';
    var matricula = $('matricula');
    var senha = $('senha');
    var alias = $('alias').value;
    if ((matricula.value == '') && (senha.value == '')) {
        $('textErro').innerHTML = message.msg6;
        matricula.focus();
        return false;
    } else {
        if (matricula.value == '') {
            $('textErro').innerHTML = message.msg7;
            matricula.focus();
            return false;
        } else {
            if (senha.value == '') {
                $('textErro').innerHTML = message.msg8;
                senha.focus();
                return false;
            }
        }
    }
    return true;
}

function validarLogin() {
    if (!validar()) {
        return;
    }
    var matricula = $('matricula');
    var senha = $('senha');
    var alias = $('alias').value;
    ctygNextPag('?acao=login&alias=' + alias + '&matricula=' + matricula.value + '&senha=' + senha.value, 'login', 'Resp', false, onCarregadoLogin.bind(this, $('action_return').value));
}

function onCarregadoLogin(action_return) {
    var alias = $('alias').value;
    var erro = $('textErro').innerHTML;
    var logado = $('logado').value;
    if (action_return) {
        $('action_return').value = action_return;
    } else {
        action_return = $('action_return').value;
    }
    if (logado == 'True') {
        $('textErro').className = 'textMsg';
        if ($('saudacao')) {
            $('saudacao').innerHTML = $('make_saudacao').value;
        }
        if (action_return && action_return != '') {
            action_return = action_return.split('|');
			
            
			switch (action_return[0]) {
                case 'add':
                    ctygNextPag('?acao=solicitacao_adiciona&cod_acervo=' + action_return[1] + '&amp;volume=' + action_return[2] + '&alias=' + alias, 'solicitacao', 'Resp', true, function() {
                        onCarregadoSolicitacao();
                        initMenu();
                    });
                    break;
                case 'eeb':
                    ctygNextPag('?acao=solicitacao_emp_bib&cod_acervo=' + action_return[1] + '&amp;volume=' + action_return[2] + '&alias=' +  $('alias').value, 'solicitacaoEmpBib', 'Resp', true, function() {
                        initMenu();
                    });
                    break;
                case 'rem':
                    ctygNextPag('?acao=reserva_cancela&cod_reserva=' + action_return[1] + '&alias=' + alias, 'vbiblusu1', 'Resp', true, initMenu);
                    break;
                case 'list':
                    ctygNextPag('?acao=volumes&cod_acervo=' + action_return[1] + '&alias=' + alias, 'vbiblvol1', 'Resp', true, initMenu);
                    break;
                case 'listeeb':
                    ctygNextPag('?acao=volumes_eeb&cod_acervo=' + action_return[1] + '&alias=' +  $('alias').value, 'vbiblvol2', 'Resp', true, initMenu);
                    break;
				case 'cmt':
                    ctygNextPag('?acao=lista&view=vbiblcmt0&paginar=0&order=cod_comentario desc&codigo=' + action_return[1] + '&alias=' + alias, 'vbiblcmt0', 'Resp', true, initMenu);
                    break;
                case 'col':
                    ctygNextPag('?acao=busca_col&cod_per=' + action_return[1] + '&alias=' + alias, 'vbiblcol0', 'Resp', true, function() {
                        onCarregadoColecao();
                        initMenu();
                    });
                    break;
            }
        } else {
            ctygNextPag('?acao=dados_usuario&alias=' + alias, 'vbiblusu1', 'Resp', true, initMenu);
        }
    }
    try {
        setTimeout(function() {
            $('matricula').focus()
        }, 1);
    } catch (e) {}
}

function validarEsqueciSenha() {
    $('textErro').className = 'textErro';
    var matricula = $('matricula');
    var subject = $('subject');
    var alias = $('alias').value;
    if (matricula.value == '') {
        $('textErro').innerHTML = message.msg7;
        matricula.focus();
        return false;
    }
    ctygNextPag('?acao=esqueci_senha&alias=' + alias + '&matricula=' + matricula.value + '&subject=' + subject.value, 'esqueciSenha', 'Resp', false, onCarregadoEsqueciSenha);
}

function onCarregadoEsqueciSenha() {
    var erro = $('textErro').innerHTML;
    if (erro == 'Solicitação enviada com sucesso! Aguarde o envio do e-mail!') {
        $('textErro').className = 'textMsg';
    } else {
        $('textErro').className = 'textErro';
        setTimeout(function() {
            try {
                $('matricula').focus();
            } catch (e) {}
        }, 1);
    }
}

function onCarregadoLogout(login_requerido) {
    $('textErro').className = 'textMsg';
    if ($('saudacao')) {
        $('saudacao').innerHTML = '';
    }
    initMenu();
    onCarregadoLogin();
}

function onCarregadoLoginBusca() {
    $('login').onsubmit = function() {
        validarLogin(function() {
            initMenu();
            ctygBackPag();
        });
        return false;
    }
}