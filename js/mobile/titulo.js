function pegaPagTitulo( view, acao ){
	switch(view){
		case "vbibmtit0"	 : return "Resultado de Busca"; break;
		case "vbibmtit1"	 : return "Dados Completos"; break;
		case "mobile"		 : return "Consulta"; break;
		case "login_mobile"	 : return "Login"; break;
		case "erro"			 : return "Erro!"; break;
		case "ajuda"		 : return "Ajuda"; break;
		case "carregando"	 : return "Carregando..."; break;
		default: return "Resultado de Busca"; 
	}
}

function pegaImgTitulo( view, acao ){
	switch(view){
		case "vbibmtit0"	 : return "titMobResultadoBusca.gif"; break; 
		case "vbibmtit1"	 : return "titMobDadosCompletos.gif"; break;
		case "mobile"		 : return "titMobConsulta.gif"; break;
		case "login_mobile"	 : return "titMobLogin.gif"; break;
		case "erro"			 : return "titMobErro.gif"; break;
		case "ajuda"		 : return "titMobAjuda.gif"; break;
		case "carregando"	 : return "titMobCarregando.gif"; break;
		default: return "titMobResultadoBusca.gif"; 
	}
}


function carregaTitulo( view, acao ){
	document.title = 'BNPortal - '+pegaPagTitulo( view, acao );
	try{
   		document.getElementById('imgTitulo').src = $('dir_img').value+pegaImgTitulo( view, acao );	
		document.getElementById('imgTitVoltar').src = $('dir_img').value+pegaImgTitVoltar( view, acao );	
	}catch(e){}
}
