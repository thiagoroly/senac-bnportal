<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  <xsl:template match="/">
  	
		<xsl:variable name="varalias" select="records/record/geral/record/alias" />
		<xsl:variable name="varacao_altera_senha" select="records/record/geral/record/direitos/record/acao_altera_senha" />

		<!-- Conteudo da pagina -->
		<ul id="menu" style="visibility:hidden; display:block;">
		  <xsl:if test="records/record/geral/record/verifica_permissao = '1'">
			<!--<li><a href="javascript:ctygNextPag('', 'home', 'Resp')">Home</a>
			<ul>
				    <li><a href="javascript:ctygNextPag('', 'basedados', 'Resp')">Base de Dados on-line</a></li>
					<li><a href="javascript:ctygNextPag('', 'linksintere', 'Resp')">Links interessantes</a></li>
					<li><a href="javascript:ctygNextPag('', 'politicas', 'Resp')">Políticas</a></li>
					<li><a href="javascript:ctygNextPag('', 'regimento', 'Resp')">Regimento</a></li>
					<li><a href="javascript:ctygNextPag('', 'regulamentos', 'Resp')">Regulamentos</a></li>
					<li><a href="javascript:ctygNextPag('', 'servicos', 'Resp')">Serviços</a></li>
				    <li><a href="javascript:ctygNextPag('?acao=geral&amp;uv=vbiblcatus0:categorias:nome;vbibluni0:unidades:nome_unidade&amp;alias={$varalias}', 'sugestaoCompra', 'Resp', true, onCarregadoSugestaoCompra)">Sugestões de Compra</a></li>
					<li><a href="javascript:ctygNextPag('', 'contato', 'Resp')">Contato</a></li>
					<li><a href="javascript:ctygNextPag('', 'ajuda', 'Resp')">Ajuda</a></li> 			
			  </ul>	 
			</li>-->
			
			<xsl:choose>
			<xsl:when test="records/record/geral/record/logado = 'True'">
				<li><a href="javascript:void(0)">Usuário</a>
					<ul>
						<xsl:choose>
						  <xsl:when test="records/record/geral/record/usunaocadastrado != 1">
							<li><a href="javascript:ctygNextPag('?acao=dados_usuario&amp;alias={$varalias}', 'vbiblusu1', 'Resp')">Dados do Usuário</a></li>
						  </xsl:when>
						  <xsl:otherwise>
							<li><a href="javascript:ctygNextPag('?acao=dados_usuario&amp;alias={$varalias}', 'vbiblalt0', 'Resp', true, onCarregadoAlteraUsuario)">Dados do Usuário</a></li>
						  </xsl:otherwise>
						</xsl:choose>
						<xsl:if test="$varacao_altera_senha = 1"><li><a href="javascript:ctygNextPag('', 'vbiblalt1', 'Resp', true, onCarregadoAlteraSenha)">Alterar Senha</a></li></xsl:if>
						<li><a href="javascript:ctygNextPag('?acao=dados_usuario&amp;view=vbiblusu2&amp;alias={$varalias}', 'vbiblusu2', 'Resp')">Situação do Usuário</a></li>																																				
						<li><a href="javascript:ctygNextPag('?acao=historico_emp_lista&amp;alias={$varalias}', 'vbiblemp1', 'Resp')">Histórico de Empréstimos</a></li>													
						<!-- <li><a href="javascript:ctygNextPag('', 'interesse', 'Resp', true, onCarregadoInteresse)">Área de Interesse</a></li> -->
						<li><a href="javascript:ctygNextPag('?acao=solicitacao_lista&amp;alias={$varalias}', 'solicitacao', 'Resp', true, onCarregadoSolicitacao)">Solicitação de Reserva</a></li>												
						<li><a href="javascript:ctygNextPag('?acao=logout&amp;alias={$varalias}', 'login', 'Resp', false, onCarregadoLogout)">Logout</a></li>
					</ul>
				</li>
			</xsl:when>
			<xsl:otherwise>
				<li><a href="javascript:ctygNextPag('', 'login', 'Resp', true, onCarregadoLogin)">Login</a>
					<!-- 
					<ul>
						<li><a href="javascript:ctygNextPag('?acao=solicitacao_lista&amp;alias={$varalias}', 'solicitacao', 'Resp', true, onCarregadoSolicitacao)">Solicitação de Reserva</a></li>												
					</ul> 
					-->
				</li>
			</xsl:otherwise>
			</xsl:choose>					
	   
	   		<li><a href="javascript:void(0)">Consulta</a>
	   			<ul>
	   				<li><a href="javascript:ctygNextPag('?acao=geral&amp;uv=vbibltip0:tipos:descricao;vbibluni0:unidades:nome_unidade&amp;alias={$varalias}', 'consulta', 'Resp', true, onCarregadoConsulta)">Acervo</a></li>
	   				<li><a href="javascript:ctygNextPag('?acao=geral&amp;uv=vbiblcur0:cursos:descricao;vbibluni0:unidades:nome_unidade;vbibltip0:tipos:tipo&amp;alias={$varalias}', 'consultaMec', 'Resp')">MEC</a></li>
	   			</ul>
	   		</li>
	   
	   		<li><a href="javascript:void(0)">Listas</a>
		 		<ul>
					<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbiblass0&amp;order=tit1&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;alias={$varalias}', 'vbiblass0', 'Resp')">Assuntos</a></li>
					<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbiblaut0&amp;order=tit1&amp;alias={$varalias}', 'vbiblaut0', 'Resp')">Autores</a></li>
					<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbibledi0&amp;order=tit1&amp;alias={$varalias}', 'vbibledi0', 'Resp')">Editores</a></li>
					<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbibltit0&amp;order=tit1&amp;alias={$varalias}', 'vbibltit0', 'Resp')">Títulos</a></li>
					<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbibluni0&amp;order=tit1&amp;alias={$varalias}', 'vbibluni1', 'Resp')">Unidades</a></li>
					<!--<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbiblusu0&amp;order=tit1&amp;alias={$varalias}', 'vbiblusu0', 'Resp')">Lista de Usuarios</a></li>
					<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbiblidi0&amp;order=tit1&amp;alias={$varalias}', 'vbiblidi0', 'Resp')">Lista de Idiomas</a></li>-->						
		 		</ul>
	   		</li>
							
	   		<li><a href="javascript:void(0)">Estatísticas</a>
	   			<ul>
	   				<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbiblqta0&amp;paginar=0&amp;order=tipo&amp;alias={$varalias}', 'vbiblqta0', 'Resp')">Perfil do Acervo</a></li>
	   				<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbiblemc0&amp;pagina_qta=15&amp;order=tot_consult desc&amp;alias={$varalias}', 'vbiblemc0', 'Resp')">Expressões Mais Consultadas</a></li> 								   				
	   				<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbiblome0&amp;uv=vbibluniome0:unidades:descricao&amp;pagina_qta=10&amp;order=tot_vezes desc, chamada&amp;alias={$varalias}', 'vbiblome0', 'Resp')">Obras Mais Emprestadas</a></li>
	   				<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbiblfme0&amp;uv=vbiblunifme0:unidades:descricao&amp;pagina_qta=10&amp;order=tot_vezes desc, chamada&amp;alias={$varalias}', 'vbiblfme0', 'Resp')">Fascículos Mais Emprestados</a></li>
	   			</ul>
	  		 </li>
	
	   		<!--<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbiblper0&amp;sv=vbiblunicol0:unidades:sigla_unidade&amp;alias={$varalias}', 'vbiblper0', 'Resp')">Periódicos</a>
	   		</li>-->	
	
	  		<!--<li><a href="javascript:void(0)">Novas Aquisições</a>
	  			<ul>
					<li><a href="javascript:ctygNextPag('?acao=nova_aquisicao&amp;tipo=ART,HEM,PLV,PTA,PTC,PTD,PTF&amp;view=vbibltit0&amp;order=codigo desc&amp;alias={$varalias}', 'vbibltit0', 'Resp')">Analíticos</a></li>
	  		 		<li><a href="javascript:ctygNextPag('?acao=nova_aquisicao&amp;tipo=APO,AUT,BUR,CAR,CAT,DEL,DIN,DIS,DOC,EQP,FOL,IOR,JOG,LIT,LIV,LRA,MAN,MFL,MON,NTC,OFI,PRO,PRT,RFR,TES,TFG,TGI,TRA&amp;view=vbibltit0&amp;order=codigo desc&amp;alias={$varalias}', 'vbibltit0', 'Resp')">Livros</a></li>
	  		 		<li><a href="javascript:ctygNextPag('?acao=nova_aquisicao&amp;tipo=DVD,FVD,VDL,CDG,CDR,DQT,SIT,SOF,FTS,RPA,SDE,CDS,DSN,FTA&amp;view=vbibltit0&amp;order=codigo desc&amp;alias={$varalias}', 'vbibltit0', 'Resp')">Multimídias</a></li>
	  		 		<li><a href="javascript:ctygNextPag('?acao=nova_aquisicao&amp;tipo=FAS&amp;view=vbiblnaqp0&amp;order=codigo desc&amp;alias={$varalias}', 'vbiblnaqp0', 'Resp')">Periódicos</a></li>
	  			</ul>
	   		</li>-->	
		  </xsl:if>
	   	</ul>
		<!-- Conteudo da pagina -->
       
  </xsl:template>
</xsl:stylesheet>