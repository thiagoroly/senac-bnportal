<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  <xsl:template match="/">
  	
		<xsl:variable name="varalias" select="records/record/geral/record/alias" />
		<xsl:variable name="varlogin_instituicao" select="records/record/geral/record/login_instituicao" />
		<xsl:variable name="varacao_altera_senha" select="records/record/geral/record/direitos/record/acao_altera_senha" />

		<!-- Conteudo da pagina -->
		<ul id="menu" style="visibility:hidden; display:block;">
		  <xsl:if test="records/record/geral/record/verifica_permissao = '1'">
			<xsl:choose>
			<xsl:when test="records/record/geral/record/logado = 'True'">
			    <xsl:if test="records/record/geral/record/tem_ebook = '1'">
				   <!--<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbiblebk0&amp;order=cod_disciplina, titulo&amp;sv=vbibltitane0:anexos:cod_anexo&amp;alias={$varalias}&amp;group_by_tag=nome_curso', 'vbiblebk0', 'Resp', true, onCarregadoEbook)">eBooks/EAD</a></li>-->
				   <li><a href="javascript:ctygNextPag('?acao=lista_ebk&amp;alias={$varalias}', 'vbiblebk0', 'Resp', true, onCarregadoEbook)">eBooks/EAD</a></li>
				</xsl:if>   
				<li><a href="javascript:void(0)"><label message="usuario"></label></a>
					<ul>
						<!--<xsl:choose>
						  <xsl:when test="records/record/geral/record/usunaocadastrado != 1">
							<li><a href="javascript:ctygNextPag('?acao=dados_usuario&amp;alias={$varalias}', 'vbiblusu1', 'Resp')"><label message="dadosDoUsuario"></label></a></li>
						  </xsl:when>
						  <xsl:otherwise>
							<li><a href="javascript:ctygNextPag('?acao=dados_usuario&amp;alias={$varalias}&amp;uv=vbibluni0:unidades:nome_unidade;vbibldsi0:dsi:codigo;vbiblusutpl0:tipologradouros:cod_tplogradouro;vbiblusu_uf0:unidadesfederativas:cod_uf', 'vbiblalt0', 'Resp', true, onCarregadoAlteraUsuario)"><label message="dadosDoUsuario"></label></a></li>
						  </xsl:otherwise>
						</xsl:choose>
						<xsl:if test="$varacao_altera_senha = 1"><li><a href="javascript:ctygNextPag('', 'vbiblalt1', 'Resp', true, onCarregadoAlteraSenha)"><label message="alterarSenha"></label></a></li></xsl:if>-->
						<li><a href="javascript:ctygNextPag('?acao=dados_usuario&amp;view=vbiblusu2&amp;alias={$varalias}', 'vbiblusu2', 'Resp')"><label message="situacaoUsuario"></label></a></li>																																				
						<li><a href="javascript:ctygNextPag('?acao=historico_emp_lista&amp;alias={$varalias}&amp;order=dt_inicio_order desc', 'vbiblemp1', 'Resp')"><label message="historicoEmprestimos"></label></a></li>													
						<!-- <li><a href="javascript:ctygNextPag('', 'interesse', 'Resp', true, onCarregadoInteresse)">Área de Interesse</a></li> -->
						<li><a href="javascript:ctygNextPag('?acao=solicitacao_lista&amp;alias={$varalias}', 'solicitacao', 'Resp', true, onCarregadoSolicitacao)"><label message="solicitacaoReserva"></label></a></li>
						<xsl:if test="(string-length($varlogin_instituicao) = 0)">												
							<li><a href="javascript:ctygNextPag('?acao=logout&amp;alias={$varalias}', 'login', 'Resp', false, onCarregadoLogout)"><label message="logout"></label></a></li>
						</xsl:if>
					</ul>
				</li>
			</xsl:when>
			<xsl:otherwise>
				<li><a href="javascript:void(0)"><label message="usuario"></label></a>
					<ul>
						<!--<xsl:choose>
						  <xsl:when test="records/record/geral/record/usunaocadastrado != 1">
							<li>
								<a href="">
									<xsl:attribute name="href">javascript:parent.location.href = '<xsl:value-of select ="$varlogin_instituicao"/>&amp;page='+Base64.encode('?action_return=usu1')</xsl:attribute>
									<label message="dadosDoUsuario"></label>
								</a>
							</li>
						  </xsl:when>
						  <xsl:otherwise>
							<li>
								<a href="">
									<xsl:attribute name="href">javascript:parent.location.href = '<xsl:value-of select ="$varlogin_instituicao"/>&amp;page='+Base64.encode('?action_return=alt0')</xsl:attribute>
									<label message="dadosDoUsuario"></label>
								</a>
							</li>
						  </xsl:otherwise>
						</xsl:choose>
						<xsl:if test="$varacao_altera_senha = 1">
							<li>
								<a href="">
									<xsl:attribute name="href">javascript:parent.location.href = '<xsl:value-of select ="$varlogin_instituicao"/>&amp;page='+Base64.encode('?action_return=alt1')</xsl:attribute>
									<label message="alterarSenha"></label>
								</a>
							</li>
						</xsl:if>-->
						
						<li><a href="">
							<xsl:attribute name="href">javascript:parent.location.href = '<xsl:value-of select ="$varlogin_instituicao"/>&amp;page='+Base64.encode('?action_return=usu2')</xsl:attribute>
							<label message="situacaoUsuario"></label></a>
						</li>																																				
						<li>
							<a href="">
								<xsl:attribute name="href">javascript:parent.location.href = '<xsl:value-of select ="$varlogin_instituicao"/>&amp;page='+Base64.encode('?action_return=emp1')</xsl:attribute>
								<label message="historicoEmprestimos"></label>
							</a>
						</li>													
						<li>
							<a href="">
								<xsl:attribute name="href">javascript:parent.location.href = '<xsl:value-of select ="$varlogin_instituicao"/>&amp;page='+Base64.encode('?action_return=solic')</xsl:attribute>
								<label message="solicitacaoReserva"></label>
							</a>
						</li>
					</ul>
				</li>
			</xsl:otherwise>
			</xsl:choose>
	   
			<li><a href="javascript:ctygNextPag('?acao=geral&amp;uv=vbibltip1:tipos:descricao;vbiblsenacuni0:unidades:nome_unidade;vbiblidi0:idiomas:nome;vbiblaco0:areas:nome&amp;alias={$varalias}', 'consulta', 'Resp', true, onCarregadoConsulta)"><label message="consulta"></label></a>
			</li>
	   
	   		<li><a href="javascript:void(0)"><label message="listas"></label></a>
		 		<ul>
					<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbiblass0&amp;order=tit1&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;alias={$varalias}', 'vbiblass0', 'Resp', true, onCarregadoLista)"><label message="assuntos"></label></a></li>
					<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbiblaut0&amp;order=tit1&amp;sv=vbiblaut01:remissivas:cod_rel&amp;alias={$varalias}', 'vbiblaut0', 'Resp', true, onCarregadoLista)"><label message="autores"></label></a></li>
					<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbibledi0&amp;order=tit1&amp;alias={$varalias}', 'vbibledi0', 'Resp', true, onCarregadoLista)"><label message="editores"></label></a></li>
		 		</ul>
	   		</li>
							
	   		<li><a href="javascript:void(0)"><label message="estatisticas"></label></a>
	   			<ul>
	   				<li><a href="javascript:ctygNextPag('?acao=perfil_acervo&amp;unidade=9999&amp;alias={$varalias}', 'vbiblqta1', 'Resp')"><label message="perfilAcervo"></label></a></li>
	   				<li><a href="javascript:ctygNextPag('?acao=lista&amp;view=vbiblemc0&amp;pagina_qta=15&amp;order=tot_consult desc&amp;alias={$varalias}', 'vbiblemc0', 'Resp')"><label message="expMaisConsultados"></label></a></li> 								   				
	   				<li><a href="javascript:ctygNextPag('?acao=mais_emprestados&amp;tipo=ACE&amp;alias={$varalias}', 'vbiblome0', 'Resp')"><label message="obrasMaisEmprestadas"></label></a></li>
	   				<li><a href="javascript:ctygNextPag('?acao=mais_emprestados&amp;tipo=FAS&amp;alias={$varalias}', 'vbiblfme0', 'Resp')"><label message="fascMaisEmprestados"></label></a></li>
	   			</ul>
	  		 </li>
	
	   		<li><a href="javascript:ctygNextPag('?acao=busca_per&amp;alias={$varalias}', 'vbiblper0', 'Resp', true, onCarregadoPeriodico)"><label message="periodicos"></label></a>
	   		</li>	
	
	  		<li><a href="javascript:void(0)"><label message="novasAquisicoes"></label></a>
	  			<ul>
				    <li><a href="javascript:ctygNextPag('?acao=nova_aquisicao&amp;tipo=ART,HEM,PLV,PTA,PTC,PTD,PTF&amp;view=vbibltit0&amp;order=codigo desc&amp;alias={$varalias}', 'vbibltit0', 'Resp', true, onCarregadoBusca)"><label message="analiticos"></label></a></li>
	  		 		<li><a href="javascript:ctygNextPag('?acao=nova_aquisicao&amp;tipo=APO,AUT,BUR,CAR,CAT,DEL,DIN,DIS,DOC,EQP,FOL,IOR,JOG,LIT,LIV,LRA,LTE,MAN,MFL,MON,NTC,OFI,PRO,PRT,RFR,TES,TFG,TGI,TRA&amp;view=vbibltit0&amp;order=codigo desc&amp;alias={$varalias}', 'vbibltit0', 'Resp', true, onCarregadoBusca)"><label message="livros"></label></a></li>
	  		 		<li><a href="javascript:ctygNextPag('?acao=nova_aquisicao&amp;tipo=DVD,FVD,VDL,CDG,CDR,DQT,SIT,SOF,FTS,RPA,SDE,CDS,DSN,FTA&amp;view=vbibltit0&amp;order=codigo desc&amp;alias={$varalias}', 'vbibltit0', 'Resp', true, onCarregadoBusca)"><label message="multimidias"></label></a></li>
	  		 		<li><a href="javascript:ctygNextPag('?acao=nova_aquisicao&amp;tipo=FAS&amp;view=vbiblnaqp0&amp;order=codigo desc&amp;alias={$varalias}', 'vbiblnaqp0', 'Resp', true, onCarregadoListaNAQP)"><label message="periodicos"></label></a></li>
	  			</ul>
	   		</li>	
			
			<li><a href="javascript:ctygNextPag('', 'ajuda', 'Resp')"><label message="ajuda"></label></a>
			</li>
			
		  </xsl:if>
	   	</ul>
		<!-- Conteudo da pagina -->
       
  </xsl:template>
</xsl:stylesheet>