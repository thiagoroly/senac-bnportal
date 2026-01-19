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

	<xsl:variable name="dir_doc" select="records/record/geral/record/dir_doc" />
    <xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
    <xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl" />
    <xsl:variable name="dir_js"  select="records/record/geral/record/dir_js"  />
    <xsl:variable name="dir_css" select="records/record/geral/record/dir_css" />

    <xsl:variable name="varalias" select="records/record/geral/record/alias"/>
    <xsl:variable name="varurl_pag_ant" select="records/record/geral/record/url_pag_ant" />
    <xsl:variable name="varurl_pag_pro" select="records/record/geral/record/url_pag_pro" />
    <xsl:variable name="varurl_pag_pri" select="records/record/geral/record/url_pag_pri" />
    <xsl:variable name="varurl_pag_ult" select="records/record/geral/record/url_pag_ult" />
	<xsl:variable name="varlogado" select="records/record/geral/record/logado" />
  
  	<!-- Novo modelo de paginacao.xsl //-->
	<xsl:variable name="params">'vbiblane0', 'Resp', true, onCarregadoImagens</xsl:variable>
		
	<xsl:variable name="paginacao">
		<xsl:call-template name="paginacao">
		    <xsl:with-param name="geral" select="records/record/geral/record"/>
			<xsl:with-param name="params" select="$params"/>
		</xsl:call-template>
	</xsl:variable>
	<!-- Novo modelo de paginacao.xsl //-->
  
    <xsl:choose>
      <xsl:when test="count(records/record/obras) = 0">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>
        <table cellspacing="2" cellpadding="3" align="center" width="100%">
          <tr class="CabecResul">
            <td >
            	<!-- Novo modelo de paginacao.xsl //-->
				<xsl:copy-of select="$paginacao" />
              	<!-- Novo modelo de paginacao.xsl //-->
            </td>
          </tr>
          <tr class="MioloResul">
            <td>
				<table cellpadding="3" cellspacing="0" border="0" width="100%">
                <tr class="CabecResul" height="20" align="left">
                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                      <tr style="font-weight:normal;" class="CabecResul">
                        <td width="100%"><b>Título: </b><xsl:value-of select="records/record/obras/record/titulo"/></td>
                      </tr>
                    </table></td>
                </tr>
                <tr class="TrResul">
                  <td>
                      <xsl:for-each select="records/record/obras/record">
						<div style="width:354px;float:left;">
						<table cellpadding="4" cellspacing="0" border="0" width="100%">
                        <tr class="ResulPar">
                          <xsl:if test="(position() = 1) or (position() mod 4 = 0) or ((position()-1) mod 4 = 0)">
                            <xsl:attribute name="class">ResulImpar</xsl:attribute>
                          </xsl:if>
                        <td valign="top" align="left" class="LinksLista" width="100">
							<!-- Anexos -->
							<a style="position:relative" href="{$dir_doc}{caminho}">
								<!-- Se for acesso restrito e que esteja deslogado -->
								<xsl:choose>
									<xsl:when test="(forma_acesso = 1) and ($varlogado = 'False')">
										<xsl:attribute name="href"><xsl:text>javascript: alert('Este é um arquivo restrito! \n\nPara poder visualizá-lo é necessário se logar no BNPortal!\n ')</xsl:text></xsl:attribute>
									</xsl:when>
									<xsl:otherwise>
										<!-- Verifica se é imagem compativel para usar o LightBox -->
										<xsl:if test="(extensao = 'JPG')or(extensao = 'JPEG')or(extensao = 'JPE')or(extensao = 'GIF')or(extensao = 'PNG')or(extensao = 'PDF')or(extensao = 'BMP')">
											<xsl:attribute name="rel"><xsl:text>lightbox[lista]</xsl:text></xsl:attribute>
										</xsl:if>
									</xsl:otherwise>
								</xsl:choose>
								<!-- Imagem -->
								<div class="contRefFotos">
								  <img src="{$dir_doc}{caminho_thumb}" class="RefFotos">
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
								</div>
								<!-- Extensões de imagens que não são interpretadas pelo browser -->
								<xsl:if test="(extensao != 'JPG')and(extensao != 'JPEG')and(extensao != 'JPE')and(extensao != 'GIF')and(extensao != 'PNG')and(extensao != 'PDF')and(extensao != 'BMP')">
									<xsl:if test="string-length(caminho_thumb) = 0">		
										<div class="extensao"><xsl:value-of select="extensao"/></div>
									</xsl:if>
								</xsl:if>					
							</a>							
						</td>
						<td class="LinksLista">
							<table align="left">
							<!-- Se existi comentário faça -->
							<xsl:if test="descricao != ''">
	                        <tr >
	                          <td width="105" class="CamposDadosCompletos">Descrição:</td>
	                          <td valign="top"><xsl:value-of select="descricao"/></td>
	                        </tr>
							</xsl:if>
							<!-- Se existi caminho faça -->
							<xsl:if test="caminho != ''">
	                        <tr >
								<td width="105" class="CamposDadosCompletos">Imagem:</td>
                          		<td valign="top"><xsl:value-of select="arquivo"/></td>
	                        </tr>
							</xsl:if>
							<!-- Se existi tamanho faça -->
							<xsl:if test="tamanho != ''">
	                        <tr >
								<td width="105" class="CamposDadosCompletos">Tamanho:</td>
                          		<td valign="top"><xsl:value-of select="format-number(tamanho div 1024, '#.###')"/> KB</td>
	                        </tr>
							</xsl:if>
							<!-- Se existi data de inclusão faça -->
							<xsl:if test="dt_inc != ''">
	                        <tr >
	                          <td width="105" class="CamposDadosCompletos">Data de Inclusão:</td>
	                          <td valign="top"><xsl:value-of select="dt_inc"/></td>
	                        </tr>
							</xsl:if>

							</table>
						</td>
                        </tr>
                    </table>
						</div>
                      </xsl:for-each>
</td>
                </tr>
              </table>
			</td>
          </tr>
          <tr class="RodapeResul">
            <td>
            	<!-- Novo modelo de paginacao.xsl //-->
				<xsl:copy-of select="$paginacao" />
              	<!-- Novo modelo de paginacao.xsl //-->
            </td>
          </tr>
        </table>
      </xsl:otherwise>
    </xsl:choose>
    <br />

  </xsl:template>
</xsl:stylesheet>
