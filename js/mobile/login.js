/*Valida campos do login*/
function validar(){

	$('textErro').className = 'textErro';
	
	/*Matricula e Senha*/
	var matricula = $('matricula');
	var senha = $('senha');
	/*Alias de conexao*/
	var alias = $('alias').value;

	if((matricula.value == '') && (senha.value == '')){
		$('textErro').innerHTML = 'Matrícula e Senha inválidas!';
		matricula.focus();
		return false;	
	}else{
		if(matricula.value == ''){
			$('textErro').innerHTML = 'Matrícula inválida!';
			matricula.focus();
			return false;	
		}else{
			if(senha.value == ''){
				$('textErro').innerHTML = 'Senha inválida!';
				senha.focus();
				return false;	
			}
		}
	}
	
	return true;	
}

function validarLogin(){
	
	if(!validar()){
		return false;
	}

	/*Matricula e Senha*/
	//var matricula = $('matricula');
	//var senha = $('senha');
	/*Alias de conexao*/
	//var alias = $('alias').value;
	
//	ctygNextPag('?acao=login&alias='+alias+'&matricula='+matricula.value+'&senha='+senha.value, 'login', 'Resp', false, function(){
//		onCarregadoLogin(funcLogin);
//	});
	
}

function onCarregadoLogin(){
	if ($('textErro').innerHTML == 'Usuário logado!') {
		$('textErro').className = 'textMsg';
		window.location.href = '?acao=geral&uv=vbibltip1:tipos:descricao;vbiblsenacuni0:unidades:nome_unidade;vbiblidi0:idiomas:nome;vbiblaco0:areas:nome&alias='+$('alias').value+'&view=consulta';
	}
	if ($('textErro').innerHTML == 'Usuário deslogado!'){
		$('textErro').className = 'textMsg';
	}
}
