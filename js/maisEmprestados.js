function onChangeUnidadeMaisEmprestados(tipo) {
	tipo = tipo || 'ACE';
	var alias = $('alias').value;
	var cbunidade = $('cbunidade').value;
	var view = $('view').value;
	ctygNextPag('?acao=mais_emprestados&tipo=' + tipo + '&unidade=' + cbunidade + '&alias=' + alias, view, 'Resp');
	return;
}


//cty = {};
(function(cty){
	
	cty.vbibltit0 = {
		onChangeUnidade: function( tipo, view ) {
			
			var alias     = $('alias').value;
			var cbunidade = $('cbunidade').value;
			var exp       = '';
			
			if ($('exp')) {
				exp = $('exp').value;
			}
			 			
			//Atualiza pagina
			ctygNextPag('?acao=nova_aquisicao&tipo='+tipo+'&view='+view+'&exp='+exp.replace(/%/g, '%%')+'&unidade='+cbunidade+'&alias='+alias, view, 'Resp');
			
		}
	}		
	
	cty.vbiblqta1 = {
		onChangeUnidade: function() {
		
			var alias     = $('alias').value;
			var cbunidade = $('cbunidade').value;
			
			//Atualiza pagina
			ctygNextPag('?acao=perfil_acervo&xsl=vbiblqta1&unidade='+cbunidade+'&alias='+alias, 'vbiblqta1', 'Resp');	
						
		}
	}

}(cty));