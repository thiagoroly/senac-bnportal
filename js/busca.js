
function onCarregadoBusca(){
    myLightbox.end();
    myLightbox.updateImageList();
    carregaHintsBusca()
    var alias = $('alias').value;
    var exp = escape($('varexp').value).replaceAll('+', '%2B');
	
	//**********************************
	// Colocar aqui o replace do "/"   *
	//**********************************
    
	var exp_default = escape($('varexp_default').value).replaceAll('+', '%2B');
    if ($('RespConsulta')) {
        if (($('varbusca_no_resultado').value == 1) && ($('RespConsulta').style.display == 'none')) {
            xmlXslToHtml('?acao=geral&uv=vbibltip1:tipos:descricao;vbiblsenacuni0:unidades:nome_unidade;vbiblidi0:idiomas:nome;vbiblaco0:areas:nome&alias=' + alias + '&exp=' + exp, 'consulta', 'RespConsulta', false, function(){
                initConsulta();
                onCarregadoBuscaNoResultado();
            });
        }
    }
    var dt = new Date();
    var time = dt.getMinutes() + "" + dt.getSeconds() + "" + dt.getMilliseconds();
    if (($('varrefinar_busca').value == 1) && $('RespRefinarBusca')) {
        var cod_consult = $('varcod_consult').value;
        var expList = $('varexpList').value.replaceAll('+', '%2B');
        $('RespRefinarBusca').setAttribute('id', 'RespRefinarBusca' + time);
        createRefinarBusca('consultas1', time);
        xmlXslToHtml('?acao=refinar_busca&cod_consult=' + cod_consult + expList + '&exp_default=' + exp_default + '&rv=vbiblexptip0:' + message.tipoDePublicacao + '&alias=' + alias, 'vbiblref0', 'consultas1' + time, false, function(){
            onCarregadoRefinarBusca('consultas1' + time);
            createRefinarBusca('consultas2', time, '6px');
            xmlXslToHtml('?acao=refinar_busca&cod_consult=' + cod_consult + expList + '&exp_default=' + exp_default + '&rv=vbiblexpuni0:' + message.unidades + '&alias=' + alias, 'vbiblref0', 'consultas2' + time, false, function(){
                onCarregadoRefinarBusca('consultas2' + time);
                createRefinarBusca('consultas3', time, '6px');
                xmlXslToHtml('?acao=refinar_busca&cod_consult=' + cod_consult + expList + '&exp_default=' + exp_default + '&rv=vbiblexpidi0:' + message.idiomas + '&alias=' + alias, 'vbiblref0', 'consultas3' + time, false, function(){
                    onCarregadoRefinarBusca('consultas3' + time);
                    createRefinarBusca('consultas4', time, '6px');
                    xmlXslToHtml('?acao=refinar_busca&cod_consult=' + cod_consult + expList + '&exp_default=' + exp_default + '&rv=vbiblexpaco0:' + message.tematico + '&alias=' + alias, 'vbiblref0', 'consultas4' + time, false, function(){
                        onCarregadoRefinarBusca('consultas4' + time);
                    });
                });
            });
        });
    }
}

function createRefinarBusca(partDiv, time, paddingTop){
    if (!paddingTop) {
        paddingTop = '0px';
    }
    divAux = document.createElement('div');
    divAux.setAttribute('id', partDiv + time);
    divAux.style.paddingTop = paddingTop;
    divAux.innerHTML = '<img src="' + $('dir_img').value + 'loading2.gif"/>';
    if ($('RespRefinarBusca' + time)) {
        $('RespRefinarBusca' + time).appendChild(divAux);
    }
}

function onCarregadoRefinarBusca(RespDiv){
    if (is_ie55) {
        return;
    }
    if ($(RespDiv) && !$(RespDiv).down('div')) {
        $(RespDiv).hide();
    }
}

function openMaisConsultas(obj){
    $$('div.consultas').each(function(el){
        if ($(obj).up('table') == el.up('table')) {
            if (el.style.display == 'none') {
                if (is_ie55) {
                    el.show();
                }
                else {
                    Effect.SlideDown(el, {
                        duration: 0.5
                    });
                }
                obj.innerHTML = '« ' + message.menos;
            }
            else {
                if (is_ie55) {
                    el.hide();
                }
                else {
                    Effect.SlideUp(el, {
                        duration: 0.5
                    });
                }
                obj.innerHTML = message.mais + ' »';
            }
        }
    });
}

function buscaAvancada(){
    $('buscaAvancada').show();
    $('campoBusca6').value = $('expressao').value.trim();
    $('expressao').value = '';
    $('buscaSimples').hide();
    closeLinkConsulta();
    $('campoBusca6').focus();
}

function buscaSimples(){
    $('buscaAvancada').hide();
    exp = camposToExpressao();
    $('consulta').reset();
    limparCamposBusca();
    $('expressao').value = exp;
    $('buscaSimples').show();
    closeLinkConsulta();
    $('expressao').focus();
}

function getParamsConsulta(){
	if (!$('cod_acervo')) {
		var indextabset = getCookie('indextabset');
		var capas = getCookie('bnp_capas');
		var alias = $('alias').value;
		var language = $('language').value;
		var expList = $('varexpList').value.replaceAll('+', '%2B');
		var exp_default = escape($('varexp_default').value).replaceAll('+', '%2B');
		var pagina = $('pagina').value;
		return '?metodo=busca&alias=' + alias + expList + '&exp_default=' + acertaExp(exp_default) + '&indextabset=' + indextabset + '&capas=' + capas + '&pagina=' + pagina + '&language=' + language;
	} else {
	    var alias = $('alias').value;
		var cod_acervo = $('cod_acervo').value;
		return '?metodo=dados_completos&alias=' + alias + '&cod_acervo=' + cod_acervo;
	}
}

function makeLinkConsulta(){
    if ($('divLinkConsulta').style.display != 'none') {
        closeLinkConsulta();
        return;
    }
    if (document.selection) {
        $('linkConsultaButton').value = 'Copiar';
    }
    $('linkLinkConsulta').style.backgroundColor = '#EEEEEE';
    $('divLinkConsulta').style.backgroundColor = '#EEEEEE';
    $('linkConsulta').value = getUrl() + getParamsConsulta();
    $('linkConsulta').readOnly = true;
    $('divLinkConsulta').show();
    $('linkConsulta').focus();
}

function closeLinkConsulta(){
    if (!$('linkLinkConsulta')) {
        return;
    }
    if (document.selection) {
        Copied = $('linkConsulta').createTextRange();
        Copied.select();
        Copied.execCommand('copy');
    }
    $('linkLinkConsulta').style.backgroundColor = '';
    $('linkLinkConsulta').style.padding = '0px'
    $('divLinkConsulta').hide();
    $('linkConsulta').value = '';
}

function onCarregadoBuscaNoResultado(){
    $('RespConsulta').down('img').style.display = 'none';
    function afterFinishBusca(){
        if ($('varexp_default').value.trim() != '') {
            carregaTabSetNav('tabsetnav');
        }
		if ($('capas'))
        $('capas').checked = getCookie('bnp_capas') == '1';
        $('RespConsulta').up('div').style.height = '';
        var exp = $('varexp').value;
        if ($('varbusca_no_resultado').value == 1) {
            if ($('expressao')) {
                setTimeout(function(){
                    $('expressao').value = exp;
                    $('expressao').focus();
                }, 1);
            }
        }
        else {
            if ($('campoBusca6')) {
                setTimeout(function(){
                    $('campoBusca6').value = exp;
                    $('campoBusca6').focus();
                }, 1);
            }
        }
    }
    $('RespConsulta').up('div').down('img').hide();
    if (is_ie55) {
        $('RespConsulta').show();
        afterFinishBusca();
    }
    else {
        Effect.SlideDown('RespConsulta', {
            duration: 0.5,
            afterFinish: afterFinishBusca
        });
    }
}

function abrirFecharCamposComentario(){
    if ($('linkPostar').style.display == 'none') {
        $('linkPostar').show();
        $('camposComentario').hide();
    }
    else {
        $('linkPostar').hide();
        $('camposComentario').show();
        $('assunto').focus();
    }
}

function validaComentario(assunto, avaliacao, texto){
    if (assunto.trim() == '') {
        alert(message.msg20);
        $('assunto').focus();
        return false;
    }
    if (avaliacao.trim() == '') {
        alert(message.msg21);
        $('avaliacao').focus();
        return false;
    }
    if (texto.trim() == '') {
        alert(message.msg22);
        $('texto').focus();
        return false;
    }
    return true;
}

function postarComentario(emailOnly){
    if (!emailOnly) {
        emailOnly = 0;
    }
    var codigo = $('codigo').value
    var assunto = $('assunto').value
    var avaliacao = $('avaliacao').value
    var texto = $('texto').value
    if (!validaComentario(assunto, avaliacao, texto)) {
        return;
    }
    var alias = $('alias').value
    $$('form#comentar input', 'form#comentar textarea', 'form#comentar select').each(function(el){
        el.disabled = true;
    });
    var view = 'popup';
    if (!$('refStar' + $('codigo').value)) {
        view = 'Resp';
    }
    xmlXslToHtml('?acao=adiciona_comentario&codigo=' + codigo + '&assunto=' + assunto + '&texto=' + texto + '&avaliacao=' + avaliacao + '&email_only=' + emailOnly + '&alias=' + alias, 'vbiblcmt0', view, false, updateStars);
    if (emailOnly != 0) {
        alert(message.msg23);
    }
    return;
}

function removeComentario(cod_comentario, botao){
    var codigo = $('codigo').value
    var alias = $('alias').value
    $(botao).onclick = function(){
    };
    $(botao).style.backgroundImage = 'url(' + $('dir_img').value + 'refExcluirGray.gif)';
    var view = 'popup';
    if (!$('refStar' + $('codigo').value)) {
        view = 'Resp';
    }
    xmlXslToHtml('?acao=remove_comentario&cod_comentario=' + cod_comentario + '&codigo=' + codigo + '&alias=' + alias, 'vbiblcmt0', view, false, updateStars)
    return;
}

function updateStars(){
    if ($('refStar' + $('codigo').value)) {
        $('refStar' + $('codigo').value).up('div').next('div').innerHTML = $('estComentario').innerHTML;
        if ($('varcount').value + 0 != 0) {
            var total = ($('varsum').value + 0) / ($('varcount').value + 0) * 14.8
            $('refStar' + $('codigo').value).style.width = total + 'px';
        }
        else {
            $('refStar' + $('codigo').value).style.width = '0px';
        }
    }
}

function windowOpen(url, name, width, height){
    if (!width) {
        width = 800;
    }
    if (!height) {
        height = 600;
    }
    window.open(url, name, 'status=no, width=' + width + ', height=' + height);
}
