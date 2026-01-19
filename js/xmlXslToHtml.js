function carregando(divResp) {
    carregaTitulo('carregando');
    myLightbox.loading();
}

function carregado(funcCarregado, removeLoading) {
    carregaTitulo(aBackView[qtdBack], getURLParam('acao', aBackXml[qtdBack]));
    if (funcCarregado) {
        funcCarregado();
    }
    if (removeLoading) {
        myLightbox.end();
    }
}

function carregaErro(id, erro) {
    carregaTitulo('erro');
    $(id).innerHTML = '<div class="Expressao" ><table class="CabecResul" cellspacing="2" cellpadding="3" align="center" width="80%">' + '<tr><td>' + message.mensagem + ':</td></tr><tr class="TrResul"><td><table align="center" width="100%" cellspacing="0" cellpadding="3" >' + '<tr class="ResulPar"><td align="center"><font class="Expressao">' + erro + '</font></td>' + '</tr></table></td></tr></table></div><br />';
    myLightbox.end();
}

function carregaDivResp(divResp, html) {
    if ($(divResp)) {
        if (html instanceof Object) {
            $(divResp).innerHTML = '';
            $(divResp).appendChild(html);
        } else {
            $(divResp).innerHTML = html.replace('<?xml version="1.0" encoding="iso-8859-1"?>', '');
        }
    }
}

function appendParamLaguage(pxml) {
    var paramSeparator = '?';
    if (pxml.indexOf(paramSeparator) > -1) {
        paramSeparator = '&';
    }
    return pxml + paramSeparator + 'language=' + $('language').value;
}

function xmlXslToHtml(pxml, pxsl, divResp, removeLoading, funcCarregado) {
    if (removeLoading + '' == 'undefined') {
        removeLoading = true
    }
	
	if ((typeof pxml) == 'string') {
		if (pxml == '') {
			pxml = 'acao=geral&alias='+$('alias').value;
		}
		pxml = pxml.toQueryParams('&');
	}
	
	for (nome in pxml) {
		 if (pxml[nome] instanceof Array) {
			for (var i=0; i < pxml[nome].length; i++) {
				pxml[nome][i] = pxml[nome][i].fixEscape();
			}
		} else {
			pxml[nome] = pxml[nome].fixEscape();
		}	
	}
	
	if ($('language') && $('language').value.trim() !== '') {
		pxml['language'] = $('language').value;
	}	
	
    var processor = new XMLProcessor({
        renderTo: divResp, xml: {
            base: getUrl(), url: '?'+Object.toQueryString(pxml), onBeforeLoad: function (url) {
                monitorCty.addItem('GET', url, '');
            }, onLoad: function () {
                monitorCty.itemComplete();
            }, onFailure: function (url) {
                monitorCty.itemFailure();
                carregaErro('Resp', message.msg27 + '.<br /><br />' + '- <a class="Destaque" href="' + url + '" target="_blank">' +
                    message.linkXML + '</a><br/>');
            }
        }, xslt: {
            base: $('dir_xsl').value, url: pxsl + '.xsl?vrs=' + $('versao').value, onBeforeLoad: function (url) {
                monitorCty.addItem('GET', url, '');
            }, onLoad: function () {
                monitorCty.itemComplete();
            }, onFailure: function (url) {
                monitorCty.itemFailure();
                carregaErro('Resp', message.msg28 + '<br /><br />' + '- <a class="Destaque" href="' + url + '" target="_blank">' +
                    message.linkXSL + '</a><br/>');
            }
        }, onSuccess: function () {
            carregado(funcCarregado, removeLoading);
            if (redirectTimeOut) {
                redirectTimeOut.restart();
            }
        }, onTransformError: function (urlXml, urlXslt, erro) {
            monitorCty.itemFailure();
            carregaErro('Resp', message.msg29 + '.<br /><br />' + '- <a class="Destaque" href="' + urlXslt + '" target="_blank">' +
                message.linkXSL + '</a><br/>' + '- <a class="Destaque" href="' + urlXml + '" target="_blank">' +
                message.linkXML + '</a><br/><br/>' + '<b>' + message.erro + ':</b> ' + erro + '');
        }
    });
}