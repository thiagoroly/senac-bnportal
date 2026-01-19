function onCarregadoPeriodico() {
	if ($('consultaAvancada').style.display == '') {
		setTimeout(function() {
			$('exp').focus();
		}, 1);
	} else {
		setTimeout(function() {
			$('expressao').focus();
		}, 1);
	}
	return;
}
function buscaPerAvancada() {
	$('consultaSimples').hide();
	$('consultaAvancada').show();
	$('exp').focus();
}
function buscaPerSimples() {
	$('consultaSimples').show();
	$('consultaAvancada').hide();
	$('expressao').focus();
}
function montaParamPer() {
	var resultado = '';
	if ($('consultaAvancada').style.display == '') {
		var exp = $('exp').value;
		var exp_ass_per = $('exp_ass_per').value;
		var exp_ass_fas = $('exp_ass_fas').value;
		var tipo = $('tipo').value;
		var tipo_ass_per = $('tipo_ass_per').value;
		var tipo_ass_fas = $('tipo_ass_fas').value;
		var cod_curso = $('cod_curso').value;
		var cod_unidade = $('cod_unidade').value;
		if ((exp != '') || (exp_ass_per != '') || (exp_ass_fas != '')) {
			resultado += '&exp=' + exp;
			resultado += '&exp_ass_per=' + exp_ass_per;
			resultado += '&exp_ass_fas=' + exp_ass_fas;
			resultado += '&tipo=' + tipo;
			resultado += '&tipo_ass_per=' + tipo_ass_per;
			resultado += '&tipo_ass_fas=' + tipo_ass_fas;
		}
		if (cod_curso != '') {
			resultado += '&cod_curso=' + cod_curso;
		}
		if (cod_unidade != '') {
			resultado += '&cod_unidade=' + cod_unidade;
		}
	} else {
		resultado = '&exp=' + $('expressao').value + '&invert=1';
	}
	return resultado;
}