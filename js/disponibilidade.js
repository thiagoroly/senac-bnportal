
function onCarregadoDisponibilidade(divResp){Element.hide(divResp);abreFechaPasta(divResp.replace('sub',''));}
function verificaDisponibilidade(codigo,alias,divResp){if($(divResp).style.display=='none'){Element.show(divResp);if($(divResp).innerHTML.trim()==''){$(divResp).innerHTML='<img src="'+$('dir_img').value+'loading2.gif" border="0"/>';xmlXslToHtml('?acao=disp_volume&alias='+alias+'&view=vbibldisp3&order=cod_unidade,vol_ord&cod_acervo='+codigo+'&group_by_tag=nome_unidade','vbibldisp3',divResp,false,function(){carregarHint('label.Label');});}}else{Element.hide(divResp);}}
function carregaDisponibilidade(codigo,unidade,alias,divResp){$('img'+divResp.replace('sub','')).disabled=true;if($(divResp).style.display=='none'){Element.show(divResp);if($(divResp).innerHTML.trim()==''){$(divResp).innerHTML='<img src="'+$('dir_img').value+'loading2.gif" border="0"/>';xmlXslToHtml('?acao=disp_volume&alias='+alias+'&cod_acervo='+codigo+'&cod_unidade='+unidade,'vbibldisp0',divResp,false,function(){onCarregadoDisponibilidade(divResp)});}else{onCarregadoDisponibilidade(divResp)}}else{abreFechaPasta(divResp.replace('sub',''));}}


function verificaDisponibilidadeFasc(codigo, alias, divResp) {
    if ($(divResp).style.display == 'none') {
        Element.show(divResp);
        $(divResp).innerHTML = '<img src="' + $('dir_img').value + 'loading2.gif" border="0"/>';
		
		if (!$('cod_unidade') || $('cod_unidade').value.trim() == '') {
			xmlXslToHtml('?acao=lista&alias=' + alias + '&view=vbibldispfas0&order=tit1_unidade,tit1_setor&group_by_tag=nome_unidade&codigo=' + codigo, 'vbibldispfas0', divResp, false);
		} else {
			xmlXslToHtml('?acao=lista&alias=' + alias + '&view=vbibldispfas0&order=tit1_unidade,tit1_setor&group_by_tag=cod_unidade&codigo=' + codigo + '&cod_unidade=' + $('cod_unidade').value, 'vbibldispfas0', divResp, false);
		}
		
        
    } else {
        Element.hide(divResp);
    }
}