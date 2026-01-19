<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:include href="paginacao.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>

  <xsl:template name="upper-case">
    <xsl:param name="param" />

	<xsl:variable name="vLowercaseChars_CONST">áàâãäéèêëíìîïóòôõöúùûüýçñabcdefghijklmnopqrstuvwxyz</xsl:variable>
    <xsl:variable name="vUppercaseChars_CONST">ÁÀÂÃÄÉÈÊËÍÌÎÏÓÒÔÕÖÚÙÛÜÝÇÑABCDEFGHIJKLMNOPQRSTUVWXYZ</xsl:variable>
	
	<xsl:value-of select="translate($param, $vLowercaseChars_CONST, $vUppercaseChars_CONST)"/>
  </xsl:template>
 
  <!-- Titulo -->
  <xsl:template match="record" mode="titulo">
	<xsl:variable name="varmodelo_resultado" select="./parent::record/parent::obras/parent::record/geral/record/modelo_resultado" />
    <xsl:text> </xsl:text>
    <xsl:for-each select=".">
	  <span class="td_tabin"><b>
	  	<xsl:if test="titulo_artigo != ''">
	  	  <xsl:value-of select="titulo_artigo"/><xsl:text> </xsl:text>
	  	</xsl:if> 
	  	<xsl:value-of select="titulo_inicio"/></b>
	  <xsl:if test="titulo_subtit != ''"><xsl:text>: </xsl:text><xsl:value-of select="titulo_subtit"/></xsl:if>
	  <xsl:if test="concat(titulo_artigo, titulo_inicio, titulo_subtit) != ''">.</xsl:if>
	  </span>    
    </xsl:for-each>
  </xsl:template> 
  
  <!-- Identidade Visual -->
  <xsl:template match="record" mode="id_visual">
	<!-- Variaveis -->
	<xsl:variable name="dir_doc" select="./parent::obras/parent::record/geral/record/dir_doc" />
	<xsl:variable name="dir_img" select="./parent::obras/parent::record/geral/record/dir_img" />
	<xsl:variable name="varlogado" select="./parent::obras/parent::record/geral/record/logado" />
	
	<!-- Imagem -->
	<img src="{$dir_doc}{caminho_thumb}" width="100" height="120" class="RefFotos">
		<xsl:attribute name="alt"><xsl:value-of select="descricao_capa"/></xsl:attribute>
		<xsl:attribute name="title"><xsl:value-of select="descricao_capa"/></xsl:attribute>
		<xsl:choose>
			<!-- Se for acesso restrito e que esteja deslogado --> 
			<xsl:when test="(forma_acesso = 1) and ($varlogado = 'False')">
				<xsl:attribute name="src">
					<xsl:value-of select="$dir_img"/>
					<xsl:choose>
						<!-- Documento Restrito -->
						<xsl:when test="extensao = 'PDF'">
							<xsl:text>refDocRestrita.gif</xsl:text>
						</xsl:when>
						<!-- Imagem Restrita -->
						<xsl:otherwise>
							<xsl:text>refImagemRestrita.gif</xsl:text>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:attribute>							
			</xsl:when>
			<xsl:otherwise>
				<xsl:variable name="caminho_thumb_upper">
					<xsl:call-template name="upper-case">
		          		<xsl:with-param name="param" select="caminho_thumb"/>
		        	</xsl:call-template>
				</xsl:variable>
				<xsl:choose>
					<!-- Se a extensão da imagem for que o browser interpreta --> 
					<xsl:when test="contains($caminho_thumb_upper, '.JPG') or contains($caminho_thumb_upper, '.JPEG') or contains($caminho_thumb_upper, '.JPE') or contains($caminho_thumb_upper, '.GIF') or contains($caminho_thumb_upper, '.PNG') or contains($caminho_thumb_upper, '.BMP')">
						<xsl:if test="string-length(caminho_thumb) = 0">
		  					<xsl:attribute name="src"><xsl:value-of select="$dir_img"/><xsl:text>refSemThumb.gif</xsl:text></xsl:attribute>
						</xsl:if>
					</xsl:when>
					<!-- Se for PDF -->
					<xsl:when test="extensao = 'PDF'">
						<xsl:attribute name="src"><xsl:value-of select="$dir_img"/><xsl:text>refPdf.gif</xsl:text></xsl:attribute>  	
					</xsl:when>
					<!-- Se a extensão da imagem não for que o browser interpreta -->
					<xsl:otherwise>
						<xsl:attribute name="src"><xsl:value-of select="$dir_img"/><xsl:text>refImagem.gif</xsl:text></xsl:attribute>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:otherwise>
		</xsl:choose>
	</img>
	<!-- Extensões de imagens que não são interpretadas pelo browser -->
	<xsl:if test="(extensao != 'JPG')and(extensao != 'JPEG')and(extensao != 'JPE')and(extensao != 'GIF')and(extensao != 'PNG')and(extensao != 'PDF')and(extensao != 'BMP')">
		<xsl:if test="string-length(caminho_thumb) = 0">		
			<div class="extensao"><xsl:value-of select="extensao"/></div>
		</xsl:if>
	</xsl:if>		
	
  </xsl:template>
  
  <!-- Rastro dos Clusters -->
  <xsl:template name="rastro">
  	<xsl:param name="geral" />
	
	<xsl:variable name="dir_img" select="$geral/dir_img" />
	<xsl:variable name="varalias" select="$geral/alias" />
  	<xsl:variable name="varexp_default" select="$geral/exp_default" />
	
  	<div class="CabecResul" style="margin:2px;padding:3px;">
		<!-- consulta -->
		<a class="LinksLista" href="javascript:ctygNextPag('?acao=geral&amp;uv=vbibltip1:tipos:descricao;vbiblsenacuni0:unidades:nome_unidade;vbiblidi0:idiomas:nome;vbiblaco0:areas:nome&amp;alias={$varalias}', 'consulta', 'Resp', true, onCarregadoConsulta)">Consulta</a>
		<!-- rastro -->
		<xsl:choose>
			<xsl:when test="count($geral/exp/record) != 0">
				<xsl:for-each select="$geral/exp/record">
					<xsl:text> » </xsl:text>
					<xsl:variable name="varposition" select="position()"/>
					<xsl:variable name="paramsExp">
						<xsl:for-each select="./parent::exp/record">
							<xsl:if test="position() &lt;= $varposition">
								<xsl:text>&amp;exp[]=</xsl:text><xsl:value-of select="valor"/>
							</xsl:if>
						</xsl:for-each>
					</xsl:variable>
					<a class="LinksLista" style="whitespace:nowrap" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}{$paramsExp}&amp;exp_default={$varexp_default}', 'vbibltit0', 'Resp', true, onCarregadoBusca)">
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
				<xsl:text> » </xsl:text>
				<a class="LinksLista" style="whitespace:nowrap; font-weight:bold;" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]={$geral/exp}&amp;exp_default={$varexp_default}', 'vbibltit0', 'Resp', true, onCarregadoBusca)">
					<xsl:value-of select="$geral/exp"/>
				</a>				
			</xsl:otherwise>			
		</xsl:choose>
	</div>
  </xsl:template>
  
  <!-- Capas dos livros -->
  <xsl:template name="capas">
  	<xsl:param name="posicao">0</xsl:param>
	<xsl:param name="capas"/>
	
	<xsl:variable name="qta_linha">4</xsl:variable>	
	<xsl:variable name="dir_img" select="$capas/parent::record/geral/record/dir_img" />
	<xsl:variable name="varalias" select="$capas/parent::record/geral/record/alias" />
	
	<xsl:if test="$posicao &lt;= 20">  	
		<div>
	      <xsl:for-each select="$capas/record[(position() &gt; $posicao) and (position() &lt;= $posicao+4)]">
	      	
	      	<!-- Capas -->			
			<div class="capas">
			  <!-- Identidade Visual -->
			  <a style="position:relative" href="javascript:void(0)" onclick="ctygNextPag( '?alias={$varalias}&amp;view=vbibltit1&amp;acao=dados_completos&amp;cod_acervo={codigo}', 'vbibltit1', 'Resp', true, onCarregadoDadosCompletos)">
			    <xsl:choose>
			  	  <xsl:when test="string-length(caminho) &gt; 0">
				    <xsl:apply-templates select="." mode="id_visual"/> 
		          </xsl:when>
			  	  <xsl:otherwise>
				    <img src="{$dir_img}refSemIdVisual.gif" message="semIdentidadeVisual" width="100" height="120" class="RefFotos" />
			  	  </xsl:otherwise>
			    </xsl:choose>
			  </a>
			  <!-- Identidade Visual --><br/>
			  <xsl:apply-templates select="." mode="titulo"/>
			  <xsl:if test="concat(classificacao,cutter,complemento) != ''">
			  	<div style="clear:both;text-align:center">
					<xsl:text>[</xsl:text><xsl:value-of select="classificacao" />
					<xsl:if test="cutter != ''"><xsl:if test="classificacao!=''"><xsl:text> </xsl:text></xsl:if><xsl:value-of select="cutter" /></xsl:if>
			        <xsl:if test="complemento != ''"><xsl:if test="concat(classificacao,cutter) != ''"><xsl:text> </xsl:text></xsl:if><xsl:value-of select="complemento" /></xsl:if><xsl:text>]</xsl:text>
				</div>
			  </xsl:if>			                          
		    </div>			
			<!-- Capas -->
			
	      </xsl:for-each>
		  <div style="clear:both;"></div>
	    </div>
		<!-- Chamada recursiva -->
		<xsl:call-template name="capas">
		  <xsl:with-param name="posicao" select="$posicao + 4"/>
          <xsl:with-param name="capas" select="$capas"/>
        </xsl:call-template>
	</xsl:if>	  	
		  	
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
	
	<!-- Novo modelo de paginacao.xsl //-->
	<xsl:variable name="params">'vbiblcap1', 'RespResultado', true, onCarregadoBusca</xsl:variable>
	<xsl:variable name="paginacao">
		<xsl:call-template name="paginacao">
		    <xsl:with-param name="geral" select="./parent::record/geral/record"/>
			<xsl:with-param name="params" select="$params"/>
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
		          <tr class="MioloResul">
		            <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
		                <tr class="TrResul">
		                  <td>
		                  	
							<xsl:call-template name="capas">
					          <xsl:with-param name="capas" select="."/>
					        </xsl:call-template>
							
		                  </td>							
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

	<xsl:variable name="dir_doc" select="records/record/geral/record/dir_doc" />
    <xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
    <xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl" />
    <xsl:variable name="dir_js"  select="records/record/geral/record/dir_js"  />
    <xsl:variable name="dir_css" select="records/record/geral/record/dir_css" />

    <xsl:variable name="varalias" select="records/record/geral/record/alias" />
	<!-- Expressao -->
	<xsl:variable name="varexp">
		<xsl:choose>
			<xsl:when test="count(records/record/geral/record/exp/record) > 0">
				<xsl:value-of select="records/record/geral/record/exp/record/valor"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="records/record/geral/record/exp"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<!-- Expressao -->
	<!-- Lista de parametros de expressoes -->
	<xsl:variable name="varexpList">
		<xsl:if test="count(records/record/geral/record/exp/record) = 0">
			<xsl:text>&amp;exp[]=</xsl:text><xsl:value-of select="records/record/geral/record/exp"/>
		</xsl:if>
		<xsl:for-each select="records/record/geral/record/exp/record">
			<xsl:text>&amp;exp[]=</xsl:text><xsl:value-of select="valor"/>
		</xsl:for-each>		
	</xsl:variable>
	<!-- Lista de parametros de expressoes -->
	<xsl:variable name="varexp_default" select="records/record/geral/record/exp_default" />
	<xsl:variable name="varrefinar_busca" select="records/record/geral/record/refinar_busca" />
	<xsl:variable name="varbusca_no_resultado" select="records/record/geral/record/busca_no_resultado" />
	<xsl:variable name="varcod_consult" select="records/record/geral/record/cod_consult" />
	
	<input type="hidden" id="varrefinar_busca" value="{$varrefinar_busca}"/>
	<input type="hidden" id="varbusca_no_resultado" value="{$varbusca_no_resultado}"/>
	<input type="hidden" id="varexp" value="{$varexp}"/>
	<input type="hidden" id="varexp_default" value="{$varexp_default}"/>
	<input type="hidden" id="varexpList" value="{$varexpList}"/>
	<input type="hidden" id="varcod_consult" value="{$varcod_consult}"/>	
	
    <xsl:choose>
      <!-- mensagem ou erro -->
      <xsl:when test="count(records/record/obras) = 0">
          <xsl:apply-templates select="records/record/geral/record/erro" mode="consulta"/>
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
		<xsl:if test="records/record/geral/record/acao != 'NOVA_AQUISICAO'">
			<div id="RespConsulta" style="display:none;margin-bottom:2px;"></div>
		</xsl:if>
		<!-- Consulta no resultado de busca -->
		
		<table cellpadding="0" cellspacing="0" border="0" align="center" width="100%">
		  <!-- Rastro dos clusters -->
		  <xsl:if test="$varrefinar_busca = 1">
			<tr>
			  <td valign="top" colspan="2">
			  	<xsl:call-template name="rastro">
				  <xsl:with-param name="geral" select="records/record/geral/record"/>
				</xsl:call-template>
			  </td>
			</tr>
		  </xsl:if>
		  <!-- Rastro dos clusters -->
		
		  <tr>
		  	<!-- Refinar busca (Clusters) -->
			<td valign="top">
			  <xsl:if test="$varrefinar_busca = 1">
				<xsl:attribute name="style">width:175px;</xsl:attribute>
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