<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:include href="paginacao.xsl"/>
  <xsl:include href="replace.xsl"/>
  <xsl:include href="campos.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  
  <!-- Rastro dos Clusters -->
  <xsl:template name="rastro">
  	<xsl:param name="geral" />
	
	<xsl:variable name="dir_img" select="$geral/dir_img" />
	<xsl:variable name="varalias" select="$geral/alias" />
  	<xsl:variable name="varexp_default" select="$geral/exp_default" />
	
  	<div class="CabecResul" style="margin:2px;padding:3px;border-bottom: 1px dashed #ccc;">
		<!-- consulta -->
		<a class="LinksLista" href="#acao=geral&amp;uv=vbibltip1:tipos:descricao;vbibluni0:unidades:nome_unidade;vbiblidi0:idiomas:nome;vbiblaco0:areas:nome&amp;alias={$varalias}&amp;xsl=consulta"><label message="consulta"></label></a>
		<!-- rastro -->
		<xsl:choose>
			<xsl:when test="count($geral/exp/record) != 0">
				<xsl:for-each select="$geral/exp/record">
					<xsl:text> </xsl:text><label message="seta"></label><xsl:text> </xsl:text>
					<xsl:variable name="varposition" select="position()"/>
					<xsl:variable name="paramsExp">
						<xsl:for-each select="./parent::exp/record">
							<xsl:if test="position() &lt;= $varposition">
								<xsl:text>&amp;exp[]=</xsl:text><xsl:value-of select="valor"/>
							</xsl:if>
						</xsl:for-each>
					</xsl:variable>
					<a class="LinksLista" style="whitespace:nowrap" href="#acao=busca&amp;alias={$varalias}{$paramsExp}&amp;exp_default={$varexp_default}&amp;xsl=vbibltit0">
						<xsl:if test="position() = last()">
							<xsl:attribute name="style">whitespace:nowrap; font-weight:bold;</xsl:attribute>
						</xsl:if>
						<xsl:choose>
						<xsl:when test="(contains(valor,'&quot;') = 'true') and (position() > 1)">
							<xsl:value-of select="substring-before(substring-after(valor,'&quot;'),'&quot;')"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="valor"/>
						</xsl:otherwise>
						</xsl:choose>
					</a>
				</xsl:for-each>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text> </xsl:text><label message="seta"></label><xsl:text> </xsl:text>
				<a class="LinksLista" style="whitespace:nowrap; font-weight:bold;" href="#acao=busca&amp;alias={$varalias}&amp;exp[]={$geral/exp}&amp;exp_default={$varexp_default}&amp;xsl=vbibltit0">
					<xsl:value-of select="$geral/exp"/>
				</a>				
			</xsl:otherwise>			
		</xsl:choose>
	</div>
  </xsl:template>

  <!-- Resultado da Busca -->
  <xsl:template match="obras">
  	<!-- Variaveis -->
	<xsl:variable name="dir_doc" select="./parent::record/geral/record/dir_doc" />
	<xsl:variable name="dir_img" select="./parent::record/geral/record/dir_img" />
	<xsl:variable name="varalias" select="./parent::record/geral/record/alias" />
	<xsl:variable name="varlogado" select="./parent::record/geral/record/logado" />
	<xsl:variable name="varcod_consult" select="./parent::record/geral/record/cod_consult" />
	<xsl:variable name="varid_visual" select="./parent::record/geral/record/id_visual" />
	<xsl:variable name="varmodelo_resultado" select="./parent::record/geral/record/modelo_resultado" />
	<xsl:variable name="varreserva" select="./parent::record/geral/record/reserva" />
	<xsl:variable name="xsl" select="./parent::record/geral/record/xsl" />
	
	<input type="hidden" id="pagina" value="{./parent::record/geral/record/pagina_atual}"/>
	
	<!-- Novo modelo de paginacao.xsl //-->
	<xsl:variable name="paginacao">
		<xsl:call-template name="paginacao">
		    <xsl:with-param name="geral" select="./parent::record/geral/record"/>
			<xsl:with-param name="label"><xsl:if test="./parent::record/geral/record/acao = 'NOVA_AQUISICAO'"><label message="novasAquisicoes"></label></xsl:if><xsl:if test="./parent::record/geral/record/acao = 'FAVORITOS'"><label message="favorito_s"></label></xsl:if></xsl:with-param>
		</xsl:call-template>
	</xsl:variable>
	<!-- Novo modelo de paginacao.xsl //-->
	
				<table cellpadding="3" cellspacing="2" border="0" align="center" width="100%">
		          <tr class="CabecResul">
		            <td>
		              	<!-- Novo modelo de paginacao.xsl //-->
						<xsl:copy-of select="$paginacao" />
		              	<!-- Novo modelo de paginacao.xsl //-->
		            </td>
		          </tr>
				  <tr class="CabecResul marcacoes">
					<td>
		          	  <!--INICIAO DA PAGINACAO//-->
		              <table cellpadding="0" cellspacing="0" border="0" width="100%">
		                <tr class="CabecResul">
							<td width="40%" align="left" nowrap="nowrap">
								<label message="selecionar"></label>:
							  <a href="javascript:void(0)" onclick="cty.impressao.marcarTodos()" class="LinksLista" style="font-weight: normal"><label message="todos"></label></a><xsl:text>, </xsl:text>
							  <a href="javascript:void(0)" onclick="cty.impressao.limparTodos()" class="LinksLista" style="font-weight: normal"><label message="nenhum"></label></a><xsl:text>, </xsl:text>
							  <a href="javascript:void(0)" onclick="cty.impressao.inverterTodos()" class="LinksLista" style="font-weight: normal"><label message="inverterSelecao"></label></a> 
							  
							</td>
						    <td width="60%" align="right">
								<input message="imprimirSelecionados" onclick="cty.impressao.imprimirReferencias()" src="{$dir_img}refImpressoraPequena.gif" type="image" style="vertical-align:middle" id="imprimir"/>
								<label for="imprimir"><xsl:text> </xsl:text><span id="labelMarcados">0</span> Marcado(s) </label>
							</td>
		                </tr>
		              </table>
		              <!--FINAL DA PAGINACAO//-->
		            </td>
		          </tr>		  
		          <tr class="MioloResul">
		            <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
		                <tr class="TrResul">
		                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
		                      <!--     Cortar aqui     //-->
		                      <xsl:for-each select="record">
		                        <tr class="ResulImpar" id="Ref{position()}">
		                          <xsl:if test="position() mod 2 = 0">
		                            <xsl:attribute name="class">ResulPar</xsl:attribute>
		                          </xsl:if>
								  <xsl:if test="$varid_visual = 1">
			                          <td width="35" valign="top">
										  <!-- Identidade Visual -->
										  <xsl:apply-templates select="." mode="id_visual"/> 
										  <!-- Identidade Visual -->
									  </td>
								  </xsl:if>
		                          <td width="35" valign="top" class="controles">
									<!-- Links Imagens -->
								    <table cellpadding="3" cellspacing="0" border="0">
								      <!-- Check para imprimir referencia -->
									  <tr align="center">
			                            <td><input type="checkbox" id="imprimirRef{codigo}" class="imprimirRef" style="cursor:pointer;" message="marcarReferencias" /></td>
			                          </tr>
									  <!-- Check para imprimir referencia -->
									  <!-- Dados Completos -->
		                              <tr align="center">
		                                <td><input type="image" hspace="3" message="dadosCompletos" border="0" src="{$dir_img}refDadosCompletos.gif" onclick="cty.history.load('#alias={$varalias}&amp;view=vbibltit1&amp;acao=dados_completos&amp;cod_acervo={codigo}&amp;xsl=vbibltit1')"/>
		                                </td>
		                              </tr>
									  <!-- Dados Completos -->
									  <!-- Reserva -->
		                       		  <!--<xsl:if test="count(unidades/record) > 0">-->
										<xsl:if test="$varreserva != 0 and tipo != 'EBK' and tipo != 'DEL'">
			                              <tr align="center">
			                                <td class="reserva" id="rsv{codigo}">
			                                  <span message="carregandoReserva" style="display:none"><img src="{$dir_img}loading2.gif" class="caregandoReserva"/></span>
											  <input type="image" hspace="3" message="verificarReserva" border="0" src="{$dir_img}refReservar.gif" onclick="cty.vbiblvol0.verificaReserva({codigo})" />
			                                </td>
			                              </tr>
			                            </xsl:if>
		  							  <!--</xsl:if>-->
									  <!-- Reserva -->
									  <!-- Localização -->
		                              <tr align="center">
		                                <td id="loc{codigo}">
		                                  <span message="carregandoVolume" style="display:none"><img src="{$dir_img}loading2.gif" class="caregandoReserva"/></span>
										  <input type="image" hspace="3" message="imprimeBoleto" border="0" src="{$dir_img}refImpressora.gif" onclick="cty.vbiblvol0.verificaLocalizacao({codigo})" />
		                                </td>
		                                <!-- 
		                                <td><a style="cursor:pointer;" onClick="javascript:myLightbox.popup('?acao=imprimir_localizacao&amp;alias={$varalias}&amp;view=vbiblloc0&amp;cod_acervo={codigo}&amp;order=codigo', 'vbiblloc0', 'popup', 250, 270, cty.popup.onLoad);" > <span message="imprimeBoleto"><img src="{$dir_img}refImpressora.gif" border="0"/></span> </a> </td>
		                                -->
		                              </tr>
									  <!-- Situação dos registros da obra -->
									  <xsl:if test="count(situacao_registros/record) > 0">
									  	<tr align="center">
		                                  <td>
		                                  	<input id="btnSitReg_{position()}" type="image" hspace="3" src="{$dir_img}refSituacaoObra.gif" border="0" message="situacaoDosRegistros" onClick="cty.hint.showHide(this);" />
											<!-- Lista de Registros -->
											<div id="idSitReg_{position()}" style="display:none;" class="listRegistros" >
											  <table cellpadding="4" cellspacing="0" border="0" width="100%">
						                  	  <tr class="CabecResul" id="Ref{position()}" style="margin-bottom:2px">
						                  	  	<td><label message="status"></label></td>
						                  	  	<td><label message="registro"></label></td>
												<td><label message="nome"></label></td>
												<td nowrap="nowrap"><label message="dtDevolucao"></label></td>
						                      </tr>
											  <tr style="height:4px"></tr>
						                      <!--     Cortar aqui     //-->
						                      <xsl:for-each select="situacao_registros/record">
						                        <tr class="ResulImpar" id="Ref{position()}">
						                          <xsl:if test="position() mod 2 = 0">
						                            <xsl:attribute name="class">ResulPar</xsl:attribute>
						                          </xsl:if>
												  <td nowrap="nowrap"><xsl:value-of select="status" /></td>
												  <td><xsl:value-of select="cod_item" /></td>
												  <td nowrap="nowrap"><xsl:value-of select="nome" /></td>
												  <td><xsl:value-of select="dt_previsao" /></td>
												</tr>
											  </xsl:for-each>
											  </table>
											</div>
										  </td>
		                              	</tr>	
									  </xsl:if>
		                            </table>
									<!-- Imagens -->
								  </td>
								  
		                          <td valign="top" align="left">
		                          	
									<!-- comentarios -->
									<xsl:call-template name="comentarios">
										<xsl:with-param name="comentarios" select="comentarios"/>
									    <xsl:with-param name="geral" select="./parent::obras/parent::record/geral/record"/>
										<xsl:with-param name="codigo" select="codigo"/>
										<xsl:with-param name="position" select="position()"/>
									</xsl:call-template>
									
									<!-- favoritos -->
									<xsl:call-template name="favoritos">
										<xsl:with-param name="favoritos" select="favoritos"/>
									    <xsl:with-param name="geral" select="./parent::obras/parent::record/geral/record"/>
										<xsl:with-param name="codigo" select="codigo"/>
										<xsl:with-param name="position" select="position()"/>
									</xsl:call-template>
									
									<!-- chamada -->
		                            <h5 class="Destaque"> 	
										<xsl:value-of select="sequencial"/>)<xsl:text> </xsl:text><label class="mk mk-tipo"><xsl:value-of select="descricao"/><xsl:text> </xsl:text></label>
										<label class="mk mk-class">
											<xsl:choose>
												<xsl:when test="count(classificacoes/record) > 0">
													<xsl:for-each select="classificacoes/record[sequencial=1]">
														<xsl:text> - </xsl:text><xsl:value-of select="classificacao" />
														<xsl:if test="cutter != ''"><xsl:if test="classificacao!=''"><xsl:text> </xsl:text></xsl:if><xsl:value-of select="cutter" /></xsl:if>
												        <xsl:if test="complemento != ''"><xsl:if test="concat(classificacao,cutter) != ''"><xsl:text> </xsl:text></xsl:if><xsl:value-of select="complemento" /></xsl:if>
												    </xsl:for-each>
												</xsl:when>
												<xsl:otherwise>
													<xsl:if test="concat(classificacao,cutter,complemento) != ''">
														<xsl:text> - </xsl:text><xsl:value-of select="classificacao" />
														<xsl:if test="cutter != ''"><xsl:if test="classificacao!=''"><xsl:text> </xsl:text></xsl:if><xsl:value-of select="cutter" /></xsl:if>
												        <xsl:if test="complemento != ''"><xsl:if test="concat(classificacao,cutter) != ''"><xsl:text> </xsl:text></xsl:if><xsl:value-of select="complemento" /></xsl:if>
												    </xsl:if>
												</xsl:otherwise>
											</xsl:choose>
											<xsl:text> </xsl:text>
										</label>										
										<br/>
		                            </h5>
		                            <!-- chamada -->
									
		                          	<!-- Modelo: Referencia Bibliografica -->
									<xsl:if test="$varmodelo_resultado = 1">
			                            <!-- Referencia -->
			                            <h6 style="clear:both; width:100%;">
				                          
										  <xsl:choose>
				                            <xsl:when test="(tipo = 'LIV') or (tipo = 'LIT') or (tipo = 'PLV') or (tipo = 'HEM') or (tipo = 'PTD')">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
											  <!-- fonte --><xsl:apply-templates select="." mode="fonte"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- editores, local e data --><xsl:apply-templates select="." mode="imprenta"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>	                              
				                            </xsl:when>
						
				                            <xsl:when test="(tipo = 'HEM')">
				                           	  <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- fonte --><font class="Destaque"><xsl:apply-templates select="fonte" mode="point"/></font>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- volume --><xsl:apply-templates select="fasc_volume"/>
				                              <!-- numero --><xsl:apply-templates select="fasc_numero"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>	                              
				                            </xsl:when>

				                            <xsl:when test="(tipo = 'ART')">
				                           	  <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- fonte --><font class="Destaque"><xsl:apply-templates select="fonte" mode="point"/></font>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- volume --><xsl:apply-templates select="fasc_volume"/>
				                              <!-- numero --><xsl:apply-templates select="fasc_numero"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="fasc_data" mode="point"/>	                              
				                            </xsl:when>

				                            <xsl:when test="(tipo = 'FAS')">
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- volume --><xsl:apply-templates select="fasc_volume"/>
				                              <!-- numero --><xsl:apply-templates select="fasc_numero"/>
				                              <!-- data --><xsl:apply-templates select="fasc_data" mode="point"/> 	                              
				                              <!-- ano --><xsl:apply-templates select="fasc_ano" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- periodicidade --><xsl:apply-templates select="periodicidade" mode="point"/>	                              
				                              <!-- links --><xsl:apply-templates select="links"/>
				                            </xsl:when>
				                            
											<xsl:when test="(tipo = 'PER')">
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- editores --><xsl:apply-templates select="editores"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- periodicidade --><xsl:apply-templates select="periodicidade" mode="point"/>	                              
				                              <!-- issn --><xsl:apply-templates select="issn" mode="point"/>
				                            </xsl:when>
				                            
				                            <xsl:when test="tipo = 'FVD'">
					                          <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- distribuidores --><xsl:apply-templates select="distribuidores"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:when>	  
				                            
				                            <xsl:when test="(tipo = 'DVD') or (tipo = 'VDL')">
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- distribuidores --><xsl:apply-templates select="distribuidores"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- duracao --><xsl:apply-templates select="duracao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:when>
				                            
				                            <xsl:when test="tipo = 'DEL'">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- editores, local e data --><xsl:apply-templates select="." mode="imprenta"/>
				                              <!-- links --><xsl:apply-templates select="links" mode="disponivel"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:when>
				                            
				                            <xsl:when test="tipo = 'FTS'">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:when>
				                            
				                            <xsl:when test="tipo = 'NTC'">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- local e data --><xsl:apply-templates select="." mode="local_data"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:when>
				                            
				                            <xsl:when test="(tipo = 'CDR') or (tipo = 'DQT') or (tipo = 'SOF')">
											  <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- distribuidores --><xsl:apply-templates select="distribuidores"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:when>
				                            
				                            <xsl:when test="tipo = 'APO'">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- instituicoes --><xsl:apply-templates select="instituicoes"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:when>
				                            
				                            <xsl:when test="(tipo = 'MAN') or (tipo = 'CAT') or (tipo = 'OBJ') or (tipo = 'FOL')">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- editores, local e data --><xsl:apply-templates select="." mode="imprenta"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:when>
				                            
				                            <xsl:when test="(tipo = 'EQP') or (tipo = 'MGA')">
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- fabricantes --><xsl:apply-templates select="fabricantes"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                            </xsl:when>
				                            
				                            <xsl:when test="tipo = 'RPA'">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                            </xsl:when>
				                            
				                            <xsl:when test="(tipo = 'TRA') or (tipo = 'MON') or (tipo = 'DIS')">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:when>
				                            
				                            <xsl:when test="tipo = 'TES'">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- data --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- grau - instituicao --><xsl:apply-templates select="." mode="grau_instituicao"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:when>
			                            
				                            <xsl:when test="tipo = 'RFR'">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- editores, local e data --><xsl:apply-templates select="." mode="imprenta"/>
				                            </xsl:when>
				                            
				                            <xsl:when test="(tipo = 'CDS') or (tipo = 'FTA')">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- distribuidores --><xsl:apply-templates select="distribuidores"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- duracao --><xsl:apply-templates select="duracao" mode="point"/>
				                            </xsl:when>
				                            
				                            <xsl:when test="tipo = 'SDE'">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                            </xsl:when>
				                            <!-- Não há visualização desenvolvida para este tipo -->
				                            <xsl:otherwise>
											  <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
											  <!-- fonte --><xsl:apply-templates select="." mode="fonte"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- editores, local e data --><xsl:apply-templates select="." mode="imprenta"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>	 
				                            </xsl:otherwise>
				                          </xsl:choose>
			                            </h6>
			                            <!-- Referencia -->
									</xsl:if>
									
									<!-- Modelo: Campo Conteudo -->
									<xsl:if test="$varmodelo_resultado = 2">
									  <h6 style="clear:both; width:100%;">
										  <table width="100%">
											<xsl:choose>
												<xsl:when test="tipo = 'FAS'">
												    <!-- Ano da Coleção --><xsl:apply-templates select="ano" mode="tabela"/>
													<!-- edicao --><xsl:apply-templates select="edicao" mode="tabela"/>
													<!-- ano_fasciculo --><xsl:apply-templates select="fasc_ano" mode="tabela"/>
                                                    <!-- Volume --><xsl:apply-templates select="fasc_volume" mode="tabela"/>
													<!-- Número --><xsl:apply-templates select="fasc_numero" mode="tabela"/>
													<!-- data_fasciculo --><xsl:apply-templates select="fasc_data" mode="tabela"/>
													<!-- colação --><xsl:apply-templates select="colacao" mode="tabela"/>
													<!-- Matéria de Capa -->
													<xsl:call-template name="tabela">
														<xsl:with-param name="invert">titulo</xsl:with-param>
														<xsl:with-param name="label"><label message="materia_capa"></label></xsl:with-param>
														<xsl:with-param name="text">
															<xsl:apply-templates select="." mode="titulo"/>
														</xsl:with-param>
													</xsl:call-template>
													<!-- suplemento --><xsl:apply-templates select="suplemento" mode="tabela"/>
													<!-- tituloDoPeriodico --><xsl:apply-templates select="fonte" mode="tabela"/>
				                                </xsl:when>
												<xsl:when test="tipo = 'PER'">
													<!-- titulo -->
													<xsl:call-template name="tabela">
														<xsl:with-param name="invert">titulo</xsl:with-param>
														<xsl:with-param name="label"><label message="titulo"></label></xsl:with-param>
														<xsl:with-param name="text">
															<xsl:apply-templates select="." mode="titulo"/>
														</xsl:with-param>
													</xsl:call-template>
													<!-- idiomas --><xsl:apply-templates select="idiomas" mode="tabela"/>
													<!-- periodicidade --><xsl:apply-templates select="periodicidade" mode="tabela"/>
												</xsl:when>
											    <xsl:otherwise>
													<!-- Autores --><xsl:apply-templates select="autores" mode="tabela"/>
													<!-- congresso --><xsl:apply-templates select="congresso" mode="tabela"/>
													<xsl:choose>
														<xsl:when test="tipo = 'PRO'">
															<!-- numero do processo --><xsl:apply-templates select="numero" mode="tabela"/>
															<!-- data do processo --><xsl:apply-templates select="data_processo" mode="tabela"/>
															<!-- numero externo --><xsl:apply-templates select="numero_externo" mode="tabela"/>
															<!-- ultima carga --><xsl:apply-templates select="ultima_carga" mode="tabela"/>
															<!-- orgao --><xsl:apply-templates select="orgao" mode="tabela"/>
															<!-- comarca --><xsl:apply-templates select="comarca" mode="tabela"/>
															<!-- interessados --><xsl:apply-templates select="interessados" mode="tabela"/>
														</xsl:when>
														<xsl:otherwise>
															<!-- Origem / Orgão --><xsl:apply-templates select="orgao" mode="tabela"/>
															<!-- Título -->
															<xsl:call-template name="tabela">
																<xsl:with-param name="invert">titulo</xsl:with-param>
																<xsl:with-param name="label"><label message="titulo"></label></xsl:with-param>
																<xsl:with-param name="text">
																	<xsl:apply-templates select="." mode="titulo"/>
																</xsl:with-param>
															</xsl:call-template>
														</xsl:otherwise>
													</xsl:choose>													
													<!-- ementa --><xsl:apply-templates select="ementa" mode="tabela"/>
													<!-- fonte da Legislação --><xsl:apply-templates select="fontes" mode="tabela"/>
													<!-- fonte -->
													<xsl:call-template name="tabela">
														<xsl:with-param name="label"><label message="fonte"></label></xsl:with-param>
														<xsl:with-param name="text">
															<xsl:apply-templates select="." mode="fonte-tabela"/>
														</xsl:with-param>
													</xsl:call-template>
													<!-- orientador -->
													<xsl:if test="tipo = 'DIS'">
														<xsl:apply-templates select="orientador" mode="tabela"/>
													</xsl:if>
													<!-- local --><xsl:apply-templates select="local" mode="tabela"/>
													<!-- entidades --><xsl:apply-templates select="instituicoes" mode="tabela"/>
													<!-- editores --><xsl:apply-templates select="editores" mode="tabela"/>
													<!-- edicao --><xsl:apply-templates select="edicao" mode="tabela"/>
													<!-- data --><xsl:apply-templates select="data_pub" mode="tabela"/>
													<!-- colacao --> <xsl:apply-templates select="colacao" mode="tabela"/>
													<!-- Altera / Revoga da Legislação--><xsl:apply-templates select="altrevoga" mode="tabela"/>
													

													<!--
													<xsl:call-template name="tabela">
														<xsl:with-param name="label"><label message="resumo"></label></xsl:with-param>
														<xsl:with-param name="text">
															<xsl:apply-templates select="resumo" mode="truncate"/>
														</xsl:with-param>
													</xsl:call-template>
													-->

													
													
												</xsl:otherwise>
											</xsl:choose>	
											<!-- assuntos --><xsl:apply-templates select="assuntos" mode="tabela"/>
			                      		  </table>
									  </h6>
									</xsl:if>
									
									<xsl:if test="anexos or documentos or links or partes or cod_fonte &gt; 0">
										<h6 style="clear:both; width:100%;">
											<!-- Anexos de Imagens -->
											<xsl:apply-templates select="anexos" mode="link"/>
											<!-- Anexos de Imagens -->										
											
											<!-- Anexos de Documentos -->
											<xsl:apply-templates select="documentos" mode="link"/>
											<!-- Anexos de Documentos -->
											
											<!-- Links -->
				                            <xsl:if test="count(links/record) != 0">
				                              <input type="image" style="margin-right:15px" message="visualizarLinks" align="absmiddle" border="0" src="{$dir_img}refLink.gif" onClick="myLightbox.popup('?acao=links&amp;cod_acervo={codigo}&amp;alias={$varalias}', 'vbibllnk0', 'popup', 320, 270, cty.popup.onLoad)" />
				                            </xsl:if>
											<!-- Links -->
											
											<!-- Partes -->
				                            <xsl:if test="count(partes/record) != 0">
											   	<a class="LinksLista" style="margin-right:15px" href="#acao=busca&amp;alias={$varalias}&amp;exp[]={codigo}/CODFONTE&amp;xsl=vbibltit0">
											      <span message="verPartesDaObra"><img src="{$dir_img}refParte.gif" align="absmiddle" class="LinksLista" style="border:0px" /></span> <xsl:text> </xsl:text><label message="parte_s"></label> 
											   	</a><xsl:text> </xsl:text>
				                            </xsl:if>
				                            <!-- Partes -->
											
											<!-- Todo -->
				                            <xsl:if test="cod_fonte &gt; 0">
											   	<a class="LinksLista" style="margin-right:15px" href="#acao=busca&amp;alias={$varalias}&amp;exp[]={cod_fonte}/CODIGO&amp;xsl=vbibltit0">
											   	  <xsl:if test="tipo = 'ART'">
											   	  	<xsl:attribute name="href">#acao=dados_completos&amp;view=vbibltit1&amp;alias=<xsl:value-of select="$varalias"/>&amp;cod_acervo=<xsl:value-of select="cod_fonte"/>&amp;xsl=vbibltit1</xsl:attribute> 
											   	  </xsl:if>
											      <span message="verFonteDaParte"><img src="{$dir_img}refTodo.gif" align="absmiddle" class="LinksLista" style="border:0px" /></span> <xsl:text> </xsl:text><label message="fonte"></label> 
											   	</a><xsl:text> </xsl:text>
				                            </xsl:if>
				                            <!--  Todo -->
										</h6>
									</xsl:if>									
									
									<!-- Disponibilidade -->
									<xsl:if test="tipo != 'EBK' and tipo != 'DEL'">
										<h6 style="clear:both; width:100%;">
											<a class="LinksLista" href="javascript:void(0)" onclick="cty.vbibltit0.verificaDisponibilidade({codigo}, '{$varalias}', 'popup{sequencial}')">
											  <span message="verifiqueDisponibilidade"><img src="{$dir_img}refDisponibilidade.gif" align="absmiddle" class="LinksLista" style="border:0px" /></span> <xsl:text> </xsl:text><label message="verifiqueDisponibilidade"></label>
											</a>
											<div id="popup{sequencial}" style="display:none;margin-top:7px;margin-left:15px;"></div>
											<br/>                              
										</h6>
									</xsl:if>
		                            <!-- Disponibilidade -->
									
		                            <!-- Assuntos -->
									<xsl:if test="$varmodelo_resultado = 1">
  									  <xsl:apply-templates select="assuntos" mode="h6"/>
									</xsl:if>
		                            <!-- Assuntos -->
		                          </td>
		                        </tr>
		                      </xsl:for-each>
		                      <!--     Cortar aqui     //-->
		                    </table></td>
		                </tr>
		              </table></td>
		          </tr>
		          <tr class="RodapeResul">
		            <td>
			          	<!-- Novo modelo de paginacao.xsl //-->
						<xsl:copy-of select="$paginacao" />
		              	<!-- Novo modelo de paginacao.xsl //-->
		            </td>
		          </tr>
		        </table>	
  </xsl:template>
  <!-- Resultado da Busca -->

  <xsl:template match="/">
<!--
=====================================================
  Contempory Informática Ltda
  Automação de Bibliotecas e Centros de Documentação

  Rua República do Líbano, 61/705
  Centro - Rio de Janeiro
  Cep: 20061-030

  Tel/Fax: (21) 2221-8227
  email: info@contempory.com
  home-page: www.contempory.com

=====================================================
//-->
 	<xsl:variable name="geral" select="records/record/geral/record" />

	<xsl:variable name="dir_doc" select="$geral/dir_doc" />
    <xsl:variable name="dir_img" select="$geral/dir_img" />
    <xsl:variable name="dir_xsl" select="$geral/dir_xsl" />
    <xsl:variable name="dir_js"  select="$geral/dir_js"  />
    <xsl:variable name="dir_css" select="$geral/dir_css" />

    <xsl:variable name="varalias" select="$geral/alias" />
	<!-- Expressao -->
	<xsl:variable name="varexp">
		<xsl:choose>
			<xsl:when test="count($geral/exp/record) > 0">
				<xsl:value-of select="$geral/exp/record/valor"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$geral/exp"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<!-- Expressao -->
	<!-- Lista de parametros de expressoes -->
	<xsl:variable name="varexpList">
		<xsl:if test="count($geral/exp/record) = 0">
			 <xsl:text>&amp;exp[]=</xsl:text>
			 <xsl:call-template name="string-replace-all">
				<xsl:with-param name="text" select="$geral/exp" />
				<xsl:with-param name="replace" select="'&amp;'" />
				<xsl:with-param name="by" select="'%26'" />
			 </xsl:call-template>
		</xsl:if>
		<xsl:for-each select="$geral/exp/record">
			 <xsl:text>&amp;exp[]=</xsl:text>
			 <xsl:call-template name="string-replace-all">
				<xsl:with-param name="text" select="valor" />
				<xsl:with-param name="replace" select="'&amp;'" />
				<xsl:with-param name="by" select="'%26'" />
			 </xsl:call-template>
		</xsl:for-each>
	</xsl:variable>
	<!-- Lista de parametros de marcacoes -->
	<xsl:variable name="varMarkList">{<xsl:for-each select="$geral/mark/record"><xsl:text>"</xsl:text><xsl:value-of select="field"/><xsl:text>":{"value":"</xsl:text><xsl:value-of select="value"/><xsl:text>",</xsl:text>"ignore":[<xsl:for-each select="ignore/record"><xsl:text>"</xsl:text><xsl:value-of select="."/><xsl:text>"</xsl:text><xsl:if test="position()!=last()"><xsl:text>,</xsl:text></xsl:if></xsl:for-each>]}<xsl:if test="position()!=last()"><xsl:text>,</xsl:text></xsl:if></xsl:for-each>}</xsl:variable>
	<!-- Lista de parametros de expressoes -->
	<xsl:variable name="varexp_default" select="$geral/exp_default" />
	<xsl:variable name="varrefinar_busca" select="$geral/refinar_busca" />
	<xsl:variable name="varbusca_no_resultado" select="$geral/busca_no_resultado" />
	<xsl:variable name="varcod_consult" select="$geral/cod_consult" />
	<xsl:variable name="varbusca_avancada" select="$geral/busca_avancada" />
	<xsl:variable name="vartipo" select="$geral/tipo" />
	<xsl:variable name="varacao" select="$geral/acao" />
	<xsl:variable name="varfilters_range" select="$geral/filters_range" />
		
	<input type="hidden" id="varMarkList" value="{$varMarkList}"/>

	<input type="hidden" id="varrefinar_busca" value="{$varrefinar_busca}"/>
	<input type="hidden" id="varbusca_no_resultado" value="{$varbusca_no_resultado}"/>
	<input type="hidden" id="varexp" value="{$varexp}"/>
	<input type="hidden" id="varexp_default" value="{$varexp_default}"/>
	<input type="hidden" id="varexpList" value="{$varexpList}"/>
	<input type="hidden" id="varcod_consult" value="{$varcod_consult}"/>	
	<input type="hidden" id="vartipo" value="{$vartipo}"/>	
	<input type="hidden" id="varacao" value="{$varacao}"/>
	<input type="hidden" id="varfilters_range" value="{$varfilters_range}"/>
	
	<!-- Filtro Unidade Novas Aquisicoes -->
	<xsl:if test="count(records/record/listas/record/unidades/record) > 1 and $geral/acao = 'NOVA_AQUISICAO'">
		<xsl:variable name="cod_unidade" select="records/record/geral/record/unidade"/>
		
		<table align="center">
	      <tr><td class="td_tabin">
	    	<label message="unidade"></label>:<xsl:text> </xsl:text>
	      </td>
	      <td>
	    	<div id="optionUnidades">
	    	 	<xsl:element name="select">
			  	  <xsl:attribute name="class">Select</xsl:attribute>
			  	  <xsl:attribute name="name">cbunidade</xsl:attribute>  	  
			  	  <xsl:attribute name="id">cbunidade</xsl:attribute>
			  	  <xsl:attribute name="OnChange">cty.vbibltit0.onChangeUnidade( '<xsl:value-of select="$geral/tipo" />', '<xsl:value-of select="$geral/view" />' )</xsl:attribute>
			  	  <xsl:element name="option">
			   	    <xsl:attribute name="value">-1</xsl:attribute>
					<xsl:attribute name="message">todas</xsl:attribute>
			   	  </xsl:element>
				  <!-- Lista das categorias dos usuarios na combobox -->
			   	  <xsl:for-each select="records/record/listas/record/unidades/record">
			   	  	<xsl:element name="option">
			   	  	  <xsl:attribute name="value"><xsl:value-of select="cod_unidade" /></xsl:attribute>
					  <xsl:if test="$cod_unidade = cod_unidade">
					  	<xsl:attribute name="selected">selected</xsl:attribute>
					  </xsl:if>
			   	  	  <xsl:value-of select="nome_unidade" />
			   	  	</xsl:element>
			   	  </xsl:for-each>    	  
				</xsl:element> 
	    	</div>
	      </td></tr>
	    </table>	
	    <br />
	</xsl:if>	
	<!-- Filtro Unidade Novas Aquisicoes -->
	
    <xsl:choose>
      <!-- mensagem ou erro -->
      <xsl:when test="count(records/record/obras) = 0">
          <xsl:apply-templates select="$geral/erro" mode="consulta"/>
      </xsl:when>
	  <!-- mensagem ou erro -->
      <xsl:otherwise>
      	
		<!-- Expressao consultada -->
	    <xsl:if test="$varexp != ''">
	      	<xsl:if test="$varbusca_no_resultado = 0">
	      		<div class="Expressao" > <label message="resultadoDaBuscaPor"></label><xsl:text> </xsl:text> <b> <xsl:value-of select="$varexp"/> </b> </div>
				<br />
	      	</xsl:if>
	    </xsl:if>
		<!-- Expressao consultada -->
		
		<!-- Consulta no resultado de busca -->
		<xsl:if test="$geral/acao != 'NOVA_AQUISICAO' and $geral/acao != 'FAVORITOS' and $varbusca_no_resultado = 1">
			<div style="">
				<xsl:choose>
					<xsl:when test="$varbusca_avancada = 0"><xsl:attribute name="style">height:98px;!height:99px;</xsl:attribute></xsl:when>
					<xsl:otherwise><xsl:attribute name="style">height:205px;!height:207px;</xsl:attribute></xsl:otherwise>
				</xsl:choose>
				<img src="{$dir_img}loadingBarra.gif" style="margin-top:30px"/>
				<div id="RespConsulta" style="display:none;margin-bottom:2px;"><xsl:text></xsl:text></div>
			</div>
		</xsl:if>
		<!-- Consulta no resultado de busca -->
			
		<table cellpadding="0" cellspacing="0" border="0" align="center" width="100%">
		  <!-- Rastro dos clusters -->
		  <xsl:if test="$varrefinar_busca = 1">
			<tr>
			  <td valign="top" colspan="2">
			  	<xsl:call-template name="rastro">
				  <xsl:with-param name="geral" select="$geral"/>
				</xsl:call-template>
			  </td>
			</tr>
		  </xsl:if>
		  <!-- Rastro dos clusters -->
		
		  <tr>
		  	<!-- Refinar busca (Clusters) -->
			<td valign="top">
			  <xsl:if test="$varrefinar_busca = 1">
				<xsl:attribute name="style">width:210px;</xsl:attribute>
				<table cellpadding="3" cellspacing="2" border="0" align="center" width="100%">
		          <tr class="CabecResul">
		            <td><label message="refinarPesquisa"></label></td>
		          </tr>
		          <tr class="MioloResul">
		            <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
		                <tr class="TrResul">
		                  <td id="RespRefinarBusca"></td>
		                </tr>
		              </table>
					</td>
		          </tr>
		        </table>			    
			  </xsl:if>
			</td>
			<!-- Refinar busca (Clusters) -->
			
			<!-- Resultado das busca -->
			<td id="RespResultado" valign="top">
			  <xsl:apply-templates select="records/record/obras"/>
			</td>
			<!-- Resultado das busca -->
		  </tr>
		</table>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
</xsl:stylesheet>