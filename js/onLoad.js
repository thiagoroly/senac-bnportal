Event.observe(window, 'load', function(){
    if (getURLParam('alias') != '') {
        $('alias').value = getURLParam('alias');
    }
    initConsulta();
    initLightbox();
    initBackButton();
    initTeclado();
    initSubDir($('dir_img').value);
    initMonitorCty();
    initRedirectTimeOut();
    delCookie('bnp_exp');
	jaRedirecionou = false; //variavel global (ACOX)

    if (getURLParam('metodo') == 'busca') {
        setCookie('indextabset', getURLParam('indextabset'));
        var capas = getURLParam('capas');
        var view = 'vbibltit0';
        if (capas == '1') {
            view = 'vbiblcap0';
        }
        setCookie('bnp_capas', capas);
        var expList = '';
        getURLParamList('exp').each(function(el){
            expList += '&exp[]=' + el;
        });
        var pagina = getURLParam('pagina');
		var action_return = getURLParam('action_return');
		
        ctygNextPag('?acao=busca&alias=' + $('alias').value + expList + '&exp_default=' + getURLParam('exp_default') + '&view=' + view + '&pagina=' + pagina, view, 'Resp', true, function(action_return){
            initMenu();
			// Redireciona apos carregar a pagina de consulta			
			if (jaRedirecionou) {
				// Finaliza o carregamento da pagina de consulta
				onCarregadoBusca();	
			}						
			jaRedirecionou = redirecionaAcaoRetorno(action_return, jaRedirecionou);
        }.bind(this, action_return));
    }else
    if (getURLParam('metodo') == 'dados_completos') {
        var cod_acervo = getURLParam('cod_acervo');
		var action_return = getURLParam('action_return');
		
        ctygNextPag('?acao=dados_completos&alias=' + $('alias').value + '&cod_acervo=' + cod_acervo, 'vbibltit1' , 'Resp', true, function(action_return){
            initMenu();
			
			// Redireciona apos carregar a pagina de consulta			
			if (jaRedirecionou) {
				// Finaliza o carregamento da pagina de consulta
				onCarregadoDadosCompletos();	
			}
			jaRedirecionou = redirecionaAcaoRetorno(action_return, jaRedirecionou);
        }.bind(this, action_return));
    }else	
	if (getURLParam('action_return') != ''){
		
		var action_return = getURLParam('action_return');
		if (!jaRedirecionou && action_return && action_return.trim() != '') {
			action_return = action_return.split('|');
			if ($('tem_ebook').value === '0' && action_return[0] === 'ebk') {
				action_return[0] = '';
			}
			switch (action_return[0]) {
				case 'col':
					ctygNextPag('?acao=busca_col&cod_per=' + action_return[1] + '&alias=' + $('alias').value, 'vbiblcol0', 'Resp', true, function(){
						onCarregadoColecao();
						initMenu();
					});
					break;
				case 'usu1':
					ctygNextPag('?acao=dados_usuario&alias=' + $('alias').value, 'vbiblusu1', 'Resp', true, function(){
						initMenu();
					});
					break;
				case 'alt0':
					ctygNextPag('?acao=dados_usuario&alias=' + $('alias').value + '&uv=vbibluni0:unidades:nome_unidade;vbibldsi0:dsi:codigo;vbiblusutpl0:tipologradouros:cod_tplogradouro;vbiblusu_uf0:unidadesfederativas:cod_uf', 'vbiblalt0', 'Resp', true, function(){
						onCarregadoAlteraUsuario();
						initMenu();
					});
					break;
				case 'alt1':
					ctygNextPag('', 'vbiblalt1', 'Resp', true, function(){
						onCarregadoAlteraSenha();
						initMenu();
					});
					break;
				case 'usu2':
					ctygNextPag('?acao=dados_usuario&view=vbiblusu2&alias=' + $('alias').value, 'vbiblusu2', 'Resp', true, function(){
						initMenu();
					});
					break;
				case 'emp1':
					ctygNextPag('?acao=historico_emp_lista&alias=' + $('alias').value, 'vbiblemp1', 'Resp', true, function(){
						initMenu();
					});
					break;
				case 'solic':
					ctygNextPag('?acao=solicitacao_lista&alias=' + $('alias').value, 'solicitacao', 'Resp', true, function(){
						onCarregadoSolicitacao();
						initMenu();
					});
					break;
				case 'ebk':
					ctygNextPag('?acao=lista_ebk&alias=' + $('alias').value, 'vbiblebk0', 'Resp', true, function(){
						onCarregadoEbook();
						initMenu();
					});
					break;				
				default:
					ctygNextPag('?acao=geral&uv=vbibltip1:tipos:descricao;vbiblsenacuni0:unidades:nome_unidade;vbiblidi0:idiomas:nome;vbiblaco0:areas:nome&alias=' + $('alias').value, 'consulta', 'Resp', true, function(){
	                    initMenu();
	                    onCarregadoConsulta();
	                });
			}
		}
	}else 
        if (getURLParam('metodo') == 'busca_col') {
            ctygNextPag('?acao=busca_col&cod_per=' + getURLParam('cod_per') + '&alias=' + getURLParam('alias') + '&cod_unidade=' + getURLParam('cod_unidade'), 'vbiblcol0', 'Resp', true, function(){
                initMenu();
                onCarregadoColecao();
            });
        }
        else {
            if ($('verifica_permissao').value == '1') {
			
                ctygNextPag('?acao=geral&uv=vbibltip1:tipos:descricao;vbiblsenacuni0:unidades:nome_unidade;vbiblidi0:idiomas:nome;vbiblaco0:areas:nome&alias=' + $('alias').value, 'consulta', 'Resp', true, function(){
                    initMenu();
                    onCarregadoConsulta();
                });
				/*ctygNextPag('?acao=geral&alias=' + $('alias').value, 'home', 'Resp', true, function(){
                    initMenu();
                });*/
            }
            else {
                if ($('login_instituicao').value != '') {
                    parent.location.href = $('login_instituicao').value;
                }
                else {
                    ctygNextPag('', 'login', 'Resp', true, function(){
                        onCarregadoLogin();
                        cleanMenu();
                    });
                }
            }
        }
    makeMessagesIndex();
});

function redirecionaAcaoRetorno(action_return, jaRedirecionou) {

	if (!jaRedirecionou && action_return && action_return.trim() != '') {
		action_return = action_return.split('|');
	

	
     	switch (action_return[0]) {
			case 'add':
				ctygNextPag('?acao=solicitacao_adiciona&cod_acervo=' + action_return[1] + '&amp;volume=' + action_return[2] + '&alias=' + $('alias').value , 'solicitacao', 'Resp', true, function(){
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
				ctygNextPag('?acao=reserva_cancela&cod_reserva=' + action_return[1] + '&alias=' + $('alias').value, 'vbiblusu1', 'Resp', true, initMenu);
				break;
			case 'list':
				ctygNextPag('?acao=volumes&cod_acervo=' + action_return[1] + '&alias=' + $('alias').value , 'vbiblvol1', 'Resp', true, initMenu);
				break;
            case 'listeeb':
                 ctygNextPag('?acao=volumes_eeb&cod_acervo=' + action_return[1] + '&alias=' +  $('alias').value, 'vbiblvol2', 'Resp', true, initMenu);
                break;
			case 'cmt':
				ctygNextPag('?acao=lista&view=vbiblcmt0&paginar=0&order=cod_comentario desc&codigo=' + action_return[1] + '&alias=' + $('alias').value , 'vbiblcmt0', 'Resp', true, initMenu);
				break;
		}
		jaRedirecionou = true;									
	}
	return jaRedirecionou;
	
}