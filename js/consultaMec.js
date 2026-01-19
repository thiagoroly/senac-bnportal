
function selecionaTodosTipos(){$$('div#optionTiposMateriais input').each(function(el){el.checked=$('selecionaTipos').checked;});return;}
function limpaTodosTipos(){$('cod_curso').options[0].selected=true;$('cod_unidade').options[0].selected=true;$('periodo').options[0].selected=true;$('selecionaTipos').checked=false;selecionaTodosTipos()
return;}
function montaExpressaoMec(){var alias=$('alias').value;var cod_curso=$('cod_curso').value;var cod_unidade=$('cod_unidade').value;var periodo=$('periodo').value;var tipos='';$$('div#optionTiposMateriais input').each(function(el){if(el.checked){tipos+=el.value+',';}});if(tipos==''){alert(message.msg24);return;}
ctygNextPag('?acao=busca_mec'+'&order=periodo,nome_disciplina,titulo'+'&group_by_tag=nome_disciplina'+'&alias='+alias+'&tipo='+tipos+'&cod_curso='+cod_curso+'&cod_unidade='+cod_unidade+'&periodo='+periodo,'vbiblmec0','Resp');return;}