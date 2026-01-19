
function validaMail(mail){var er=new RegExp(/^[A-Za-z0-9_\-\.]+@[A-Za-z0-9_\-\.]{2,}\.[A-Za-z0-9]{2,}(\.[A-Za-z0-9])?/);if(typeof(mail)=="string"){if(er.test(mail)){return true;}}else if(typeof(mail)=="object"){if(er.test(mail.value)){return true;}}else{return false;}}
function verificaBrowser(){var nome=navigator.appName;var versao=parseFloat(navigator.appVersion.substr(21))||parseFloat(navigator.appVersion);if(nome=='Netscape'){if(versao>=5){return true;}}else{if(nome=='Microsoft Internet Explorer'){if(versao>=5.5){return true;}}}
return false;}

function montaParam(form) {
	var node;
	if(form) {
		node = $(form);
	} else {
		node = $(document.getElementsByTagName('body')[0]);
	}
	var exp = node.down('#exp').value;
	var tipo = '';
	var unidade = '';
	if(node.down('#tipo')) {
		tipo = '&tipo=' + node.down('#tipo').value;
	} else {
		if(node.down('#tp_filtro')) {
			tipo = '&tp_filtro=' + node.down('#tp_filtro').value;
		}
	}
	if($('cbunidade')) {
		unidade = '&unidade='+$('cbunidade').value;
	}
	var resultado = '';
	if(exp != '') {
		resultado += '&exp=' + exp;
		resultado += tipo;
	}
	resultado += unidade;
	return resultado;
}

var is_ie55 = navigator.appVersion.indexOf('MSIE 5.5') >= 0;
var is_ff35 = navigator.userAgent.indexOf('CLR 3.5') >= 0 && navigator.userAgent.indexOf('Mozilla/5.0') >= 0; 
