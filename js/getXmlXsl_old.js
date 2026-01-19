var aBackXml = new Array();
var aBackView = new Array();
var aBackCarredado = new Array();
var aBackCarredando = new Array();
var aBackDivResp = new Array();
var qtdBack = -1;
function pegaData() {
	dt = new Date();
	t = dt.getMinutes() + "" + dt.getSeconds() + "" + dt.getMilliseconds();
	return t;
}
function acertaExp(Exp) {
	var totChar = Exp.length;
	var result = "";
	for ( var i = 1; i <= totChar; i++) {
		char = Exp.substring(i - 1, i);
		switch (char) {
		case '/':
			result += "%2F";
			break;
		case '"':
			result += "%22";
			break;
		case '+':
			result += "%2B";
			break;
		default:
			result += char;
		}
	}
	return result;
}
function carregaPagina(xml, view, divResp, funcCarregado, funcCarregando) {
	carregando(divResp);
	if (funcCarregando) {
		funcCarregando();
	} else {
		try {
			destruir_interesses();
		} catch (e) {
		}
	}
	xmlXslToHtml(xml, view, divResp, true, funcCarregado);
}
function ctygNextPag(xml, view, divResp, voltar, funcCarregado, funcCarregando) {
	

	if (document.documentElement.scrollTop) {
		document.documentElement.scrollTop = 0
	} else if (document.body.scrollTop) {
		document.body.scrollTop = 0
	}
	var alias = $('alias').value;
	if (voltar + '' == 'undefined') {
		voltar = true
	}
	;
	if (xml != '') {
		auxXML = acertaExp(xml) + '&time=' + pegaData()
	} else {
		auxXML = '?acao=geral&alias=' + alias + '&time=' + pegaData()
	}
	if (voltar) {
		if ((aBackView[qtdBack] == 'vbibltit2') && (view != 'vbibltit2')) {
			aBackView[qtdBack] = 'vbibltit0';
			aBackDivResp[qtdBack] = 'Resp';
		}
		if ((aBackView[qtdBack] == 'vbiblcap1') && (view != 'vbiblcap1')) {
			aBackView[qtdBack] = 'vbiblcap0';
			aBackDivResp[qtdBack] = 'Resp';
		}
		
        qtdBack++;
		
		aBackXml[qtdBack] = auxXML;
		aBackView[qtdBack] = view;
		aBackCarredado[qtdBack] = funcCarregado;
		aBackCarredando[qtdBack] = funcCarregando;
		aBackDivResp[qtdBack] = divResp;
		if (isIE && (isIE55 || isIE6 || isIE7 || document.documentMode < 8)) {
	        window.location.href = "javascript:$('ajaxnav').setAttribute('src', '"
					+ $('dir_xsl').value
					+ "IEnavigator.html?hash="
					+ qtdBack
					+ "')";
	    } 
		else {
			window.location.href = '#' + qtdBack;
		}
	}
	carregaPagina(auxXML, view, divResp, funcCarregado, funcCarregando);
}
function ctygBackPag(voltar_duas_vezes) {
	var _voltar_duas_vezes = voltar_duas_vezes;
	
	if (_voltar_duas_vezes + '' == 'undefined') {
		_voltar_duas_vezes = '0';
	}
	
	
	if (qtdBack > 0) {
		if (isIE8 || isIE9 || isIE10 || document.documentMode >= 8 ) {
			qtdBack--;
			if (_voltar_duas_vezes)
				qtdBack--; 
				
			var xml = aBackXml[qtdBack];
			var view = aBackView[qtdBack];
			var funcCarregado = aBackCarredado[qtdBack];
			var funcCarregando = aBackCarredando[qtdBack];
			var divResp = aBackDivResp[qtdBack];
			if (isIE && (isIE55 || isIE6 || isIE7 || document.documentMode < 8)) {
	        window.location.href = "javascript:$('ajaxnav').setAttribute('src', '"
						+ $('dir_xsl').value
						+ "IEnavigator.html?hash="
						+ qtdBack
						+ "')";
			} 
			else {
				window.location.href = '#' + qtdBack;
			}
			carregaPagina(xml, view, divResp, funcCarregado, funcCarregando);
		} else {
			   history.back(-2);	
		}
	}
}


























