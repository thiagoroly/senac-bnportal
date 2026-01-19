<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
<xsl:output method="html" version="1.0" encoding="iso-8859-1" indent="yes"/>	
  <xsl:include href="erro.xsl"/>
  <xsl:include href="mobile.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>

  <xsl:template name="upper-case">
    <xsl:param name="param" />

	<xsl:variable name="vLowercaseChars_CONST">áàâãäéèêëíìîïóòôõöúùûüýçñabcdefghijklmnopqrstuvwxyz</xsl:variable>
    <xsl:variable name="vUppercaseChars_CONST">ÁÀÂÃÄÉÈÊËÍÌÎÏÓÒÔÕÖÚÙÛÜÝÇÑABCDEFGHIJKLMNOPQRSTUVWXYZ</xsl:variable>
	
	<xsl:value-of select="translate($param, $vLowercaseChars_CONST, $vUppercaseChars_CONST)"/>
  </xsl:template>

  <xsl:template name="tabela">
  	<xsl:param name="label"/>
	<xsl:param name="valor"/>
	
	<tr>
        <td class="LabelEdit" nowrap="nowrap"><xsl:value-of select="$label"/>:</td>
        <td><xsl:copy-of select="$valor"/></td>
	</tr>
	
  </xsl:template>  	
  
  <!-- Autores -->
  <xsl:template match="autores">
  	<xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
	
	<xsl:call-template name="tabela">
  		<xsl:with-param name="label">Autor(es)</xsl:with-param>
		<xsl:with-param name="valor">
			<xsl:for-each select="record">
		  		<a class="LinksLista" href="?acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/AUTOR&amp;view=vbibmtit0">
	   				<xsl:value-of select="nome"/>
				</a>
		   		<xsl:if test="qualif != '' and tipo_entrada = 2"><xsl:text> (</xsl:text><xsl:value-of select="qualif"/>)</xsl:if>
		   		<xsl:if test="nasc_morte != ''"><img src="{$dir_img}refTransparente.gif"/><xsl:text> [</xsl:text><xsl:value-of select="nasc_morte"/>]</xsl:if>
				<xsl:if test="position() != last()"><br/></xsl:if>
		    </xsl:for-each>
		</xsl:with-param>
	</xsl:call-template>
  </xsl:template>
  
  <xsl:template match="record" mode="fonte-tabela">
  	<xsl:if test="fonte != ''">
	    <xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
  		<!-- Fonte -->
		<xsl:call-template name="tabela">
	  		<xsl:with-param name="label">Fonte</xsl:with-param>
			<xsl:with-param name="valor">
				<xsl:value-of select="fonte" />
				<xsl:if test="fasc_ano != ''">, ano <xsl:value-of select="fasc_ano" />
				</xsl:if>
				<xsl:if test="fasc_volume != ''">, v. <xsl:value-of select="fasc_volume" />
				</xsl:if>
				<xsl:if test="fasc_numero != ''">, n. <xsl:value-of select="fasc_numero" />
				</xsl:if>
				<xsl:if test="fasc_data != ''">, <xsl:value-of select="fasc_data" />
				</xsl:if>.
			</xsl:with-param>
		</xsl:call-template>
	</xsl:if>
  </xsl:template>

  <xsl:template match="codigo|descricao|edicao|colacao|anexo|is_cod|is_barras|colorido|duracao|data_pub|local|notas|resumo|conteudo|notas_disp">
	  <xsl:call-template name="tabela">
	  	<xsl:with-param name="label">
	  		<xsl:if test="name() = 'descricao'">Tipo</xsl:if>
		    <xsl:if test="name() = 'codigo'">Código</xsl:if>
		    <xsl:if test="name() = 'edicao'">Edição</xsl:if>
		    <xsl:if test="name() = 'colacao'">Desc. Física</xsl:if>
		    <xsl:if test="name() = 'anexo'">Mat. Anexo</xsl:if>
			<xsl:if test="name() = 'colorido'">Cor</xsl:if>
			<xsl:if test="name() = 'duracao'">Duração</xsl:if>
			<xsl:if test="name() = 'data_pub'">Data</xsl:if>
			<xsl:if test="name() = 'local'">Local</xsl:if>
			<xsl:if test="name() = 'notas'">Notas</xsl:if>
			<xsl:if test="name() = 'resumo'">Resumo</xsl:if>
			<xsl:if test="name() = 'conteudo'">Conteúdo</xsl:if>
		    <xsl:if test="name() = 'is_cod'">ISBN</xsl:if>
		    <xsl:if test="name() = 'is_barras'">ISBN Barras</xsl:if>
			<xsl:if test="name() = 'notas_disp'">Notas de Disp.</xsl:if>
		</xsl:with-param>
		<xsl:with-param name="valor">
			<xsl:choose>
	      		<xsl:when test="name() = 'colorido'">
	      			<xsl:if test=". = '0'">Preto e Branco</xsl:if>
	      			<xsl:if test=". = '1'">Colorido</xsl:if>
	      		</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="."/>
	      		</xsl:otherwise>
      		</xsl:choose>
		</xsl:with-param>	  
	  </xsl:call-template>
  </xsl:template>
  
  <xsl:template match="colacao|notas|edicao|data_pub|fonte|fasc_data|fasc_ano|periodicidade|issn|duracao|local|grau|descricao" mode="point">
    <xsl:text> </xsl:text><xsl:value-of select="."/>
    <xsl:if test="substring(., string-length(.), 1) != '.'">
      <xsl:text>.</xsl:text>
    </xsl:if>  
  </xsl:template>

  <!-- Editores -->  
  <xsl:template match="editores">
  	<xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="varexp_default" select="./parent::record/parent::obras/parent::record/geral/record/exp_default" />
	<xsl:call-template name="tabela">
  		<xsl:with-param name="label">Editor(es)</xsl:with-param>
		<xsl:with-param name="valor">
			<xsl:for-each select="record">
			  	<a class="LinksLista" href="?acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/EDITOR&amp;view=vbibmtit0">
		   	   	  <xsl:value-of select="nome"/>
			    </a>
		   	  <xsl:if test="position() != last()"><br/></xsl:if>
	   	    </xsl:for-each>
		</xsl:with-param>
	</xsl:call-template>
  </xsl:template>  
  
  <!-- Assuntos -->
  <xsl:template match="assuntos">
    <xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="varexp_default" select="./parent::record/parent::obras/parent::record/geral/record/exp_default" />
	
	<xsl:call-template name="tabela">
  		<xsl:with-param name="label">Assunto(s)</xsl:with-param>
		<xsl:with-param name="valor">
			<xsl:for-each select="record">
			  [<a class="RefAssunto" href="?acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/ASSUNTO&amp;view=vbibmtit0"><xsl:value-of select="nome"/></a>]
			  <xsl:if test="position() != last()"> </xsl:if>
		    </xsl:for-each>
		</xsl:with-param>
	</xsl:call-template>
  </xsl:template>
  
  <!-- Anexos -->
  <xsl:template match="anexos">
	<!-- Variaveis -->
	<xsl:variable name="dir_doc" select="./parent::record/parent::obras/parent::record/geral/record/dir_doc" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
	<xsl:variable name="varlogado" select="./parent::record/parent::obras/parent::record/geral/record/logado" />
	<xsl:for-each select="record">
		<xsl:if test="id_visual = 1">
			
				<!-- Imagem -->
				<img src="{$dir_doc}{caminho_thumb}" width="100" height="120" class="RefFotos">
					<xsl:attribute name="alt"><xsl:value-of select="descricao"/></xsl:attribute>
					<xsl:attribute name="title"><xsl:value-of select="descricao"/></xsl:attribute>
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
			
		</xsl:if>
	</xsl:for-each>
  </xsl:template>
    
    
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
// -->

	<xsl:call-template name="index">
  		<xsl:with-param name="geral" select="records/record/geral/record"/>
		<xsl:with-param name="resp">

		    <xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
		    <xsl:variable name="varalias" select="records/record/geral/record/alias" />
			<xsl:variable name="varid_visual" select="records/record/geral/record/id_visual" />
			<xsl:variable name="varlogado" select="records/record/geral/record/logado" />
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
		    
		    <xsl:choose>
		      <xsl:when test="count(records/record/obras) = 0">
		        <xsl:apply-templates select="records/record/geral/record/erro"/>
		      </xsl:when>
		      <xsl:otherwise>
		        <xsl:for-each select="records/record/obras/record">
		          
		            <div class="CabecResul" align="left">
		            	<img style="width:5px;" src="{$dir_img}refTransparente.gif"/>
		            </div>
		            <div class="MioloResul" align="center">

						<xsl:if test="$varid_visual = 1">
						    <!-- Identidade Visual -->
							<div>
							  	<xsl:choose>
								  <xsl:when test="anexos/record/id_visual = 1">
									<xsl:apply-templates select="anexos"/> 
			                      </xsl:when>
								  <xsl:otherwise>
									<img src="{$dir_img}refSemIdVisual.gif" title="Sem Identidade Visual" width="100" height="120" class="RefFotos" />
								  </xsl:otherwise>
								</xsl:choose>
							</div>
						    <!-- Identidade Visual -->
						</xsl:if>
						
		                  	<table width="100%">
		                        <!-- codigo -->
		                        <xsl:apply-templates select="codigo"/>
		                        <!-- tipo -->
		                        <xsl:apply-templates select="descricao"/>
								<!-- titulo -->
								<xsl:call-template name="tabela">
  									<xsl:with-param name="label">Título</xsl:with-param>
									<xsl:with-param name="valor">
										<xsl:if test="titulo_artigo != ''">
				          					<xsl:value-of select="titulo_artigo"/><xsl:text> </xsl:text>
				              			</xsl:if> 
				              			<xsl:value-of select="titulo_inicio"/> 
				              			<xsl:if test="titulo_subtit != ''"><xsl:text>: </xsl:text><xsl:value-of select="titulo_subtit"/></xsl:if>
									</xsl:with-param>
								</xsl:call-template>
		                        <!-- edicao -->
		                        <xsl:apply-templates select="edicao"/>
		                        <!-- autores -->
								<xsl:apply-templates select="autores"/>
								<!-- editores -->
								<xsl:apply-templates select="editores"/>
								<!-- fonte -->
								<xsl:apply-templates select="." mode="fonte-tabela"/>
							    <!-- titulo original -->
							    <xsl:apply-templates select="titulo_original"/>
								<!-- local -->
								<xsl:apply-templates select="local"/>
								<!-- data -->
								<xsl:apply-templates select="data_pub"/>
								<!-- Somente para DVD, FVD e CDR -->
								<xsl:if test="tipo = 'DVD' or tipo = 'FVD' or tipo = 'CDR'">						
									<!-- duracao -->
									<xsl:apply-templates select="duracao"/>
									<!-- cor -->
									<xsl:apply-templates select="colorido"/>
								</xsl:if>
							    <!-- idiomas -->
		                        <xsl:if test="idiomas/record/nome != ''">
		                        	<xsl:call-template name="tabela">
	  									<xsl:with-param name="label">Idioma(s)</xsl:with-param>
										<xsl:with-param name="valor">
			                                <xsl:for-each select="idiomas/record">
			                                    <a class="LinksLista" href="?acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/IDIOMA&amp;view=vbibmtit0"><xsl:value-of select="nome" /></a>
												<xsl:if test="position() != last()"><br/></xsl:if>
			                                </xsl:for-each>
										</xsl:with-param>
									</xsl:call-template>
		                        </xsl:if>
		                        <!-- colacao -->
		                        <xsl:apply-templates select="colacao"/>
		                        <!-- mat anexo -->
		                        <xsl:apply-templates select="anexo"/>
		                        <!-- isbn -->
		                        <xsl:apply-templates select="is_cod"/>
		                        <!-- isbn barras -->
		                        <xsl:apply-templates select="is_barras"/>
		                        <!-- serie -->
		                        <xsl:if test="concat(serie,serie_art,volume_qta) != ''">
		                          <tr >
		                            <td class="CamposDadosCompletos">Série:</td>
		                            <td>
		                              <xsl:if test="serie_art != ''"><xsl:value-of select="serie_art"/><xsl:text> </xsl:text></xsl:if>
		                              <xsl:value-of select="serie"/>
		                              <xsl:if test="volume_qta != ''">
		                                <xsl:if test="concat(serie_art,serie) != ''">, </xsl:if> 
		                              	<xsl:value-of select="volume_qta"/>
		                              </xsl:if>
		                            </td>
		                          </tr>
		                        </xsl:if>
		                        <!-- Assuntos -->
								<xsl:apply-templates select="assuntos"/>
		                        <!-- notas -->
								<xsl:apply-templates select="notas"/>
		                        <!-- resumo -->
								<xsl:apply-templates select="resumo"/>
								<!-- conteudo -->
								<xsl:apply-templates select="conteudo"/>
								<!-- notas de disponibilidade -->
								<xsl:apply-templates select="notas_disp"/>
		                	</table>
		                
					  		
		            </div>
		            <div class="RodapeResul" align="center">
		      			<!-- Reserva -->
						<xsl:if test="tipo != 'EBK'">
							<input type="image" style="padding:2px 6px 2px 2px; vertical-align:middle" title="Reservar" border="0" src="{$dir_img}refReservar.gif" onclick="window.location.href='?acao=reserva&amp;cod_acervo={codigo}&amp;alias={$varalias}&amp;view=vbibmtit0&amp;exp[]={$varexp}'">
								<xsl:if test="$varlogado = 'False'">
									<xsl:attribute name="onclick">window.location.href='?acao=geral&amp;alias=<xsl:value-of select="$varalias"/>&amp;view=login'</xsl:attribute>
								</xsl:if>
							</input>
						</xsl:if>
						<!-- Reserva -->				
		            </div>
					
		          
		        </xsl:for-each>
		      </xsl:otherwise>
		    </xsl:choose>
		</xsl:with-param>
	</xsl:call-template>
  </xsl:template>
</xsl:stylesheet>