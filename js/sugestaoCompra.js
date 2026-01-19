
function onCarregadoSugestaoCompra(){$('autor').focus();var alias=$('alias').value;}
function validarSugestaoCompra(){var alias=$('alias').value;var subject=$('subject');var autor=$('autor');var titulo=$('titulo');var editora=$('editora');var comentario=$('comentario');if($('tipoUsuSelect')!=null){var nome=$('nome');var tipoUsu=$('tipoUsu');var telefone=$('telefone');var email=$('email');var cod_unidade=$('cod_unidade');}else{var nome='';var tipoUsu='';var telefone='';var email='';var cod_unidade='';}
if(autor.value==""){alert(message.msg30);autor.focus();return;}
if(titulo.value==""){alert(message.msg31);titulo.focus();return;}
if(editora.value==""){alert(message.msg32);editora.focus();return;}
if(comentario.value==""){alert(message.msg33);comentario.focus();return;}
if($('tipoUsuSelect')!=null){if(nome.value==""){alert(message.msg34);nome.focus();return;}
if(tipoUsu.value==""){alert(message.msg35);tipoUsu.focus();return;}
if(cod_unidade.value==""){alert(message.msg36);cod_unidade.focus();return;}
if(telefone.value==""){alert(message.msg37);telefone.focus();return;}
if(email.value==""){alert(message.msg11);email.focus();return;}
if(!validaMail(email.value)){alert(message.msg12);email.focus();return;}}
ctygNextPag('?acao=sugestao_compra&view=sugestaoCompra'+'&alias='+alias+'&subject='+subject.value+'&autor='+autor.value+'&titulo='+titulo.value+'&editora='+editora.value+'&comentario='+comentario.value+'&nome='+nome.value+'&tipoUsu='+tipoUsu.value+'&telefone='+telefone.value+'&email='+email.value+'&cod_unidade='+cod_unidade.value,'sugestaoCompra','Resp',false);}