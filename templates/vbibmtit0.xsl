<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
<xsl:output method="html" version="1.0" encoding="iso-8859-1" indent="yes"/>
  <xsl:include href="erro.xsl"/>
  <xsl:include href="paginacao.xsl"/>
  <xsl:include href="mobile.xsl"/>
  
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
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

			<xsl:variable name="dir_doc" select="records/record/geral/record/dir_doc" />
		    <xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
		    <xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl" />
		    <xsl:variable name="dir_js"  select="records/record/geral/record/dir_js"  />
		    <xsl:variable name="dir_css" select="records/record/geral/record/dir_css" />
		
		    <xsl:variable name="varalias" select="records/record/geral/record/alias" />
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
			<xsl:variable name="varlogado" select="records/record/geral/record/logado" />
			
			<!-- Novo modelo de paginacao.xsl //-->
			<xsl:variable name="paginacao">
				<xsl:call-template name="paginacao">
				    <xsl:with-param name="geral" select="records/record/geral/record"/>
				</xsl:call-template>
			</xsl:variable>
			<!-- Novo modelo de paginacao.xsl //-->
			
		    <form method="get" name="consulta">
		    	<input type="hidden" name="acao" value="busca"/>
				<input type="hidden" name="alias" value="{$varalias}"/>
				<input type="hidden" name="view" value="vbibmtit0"/>
		    	
				<div style="text-align:center"><input type="text" class="Edit" name="exp" id="exp" value="{$varexp}" />
				<img src="{$dir_img}refTransparente.gif"/><input type="submit" value="Consultar" class="button"/><img src="{$dir_img}refTransparente.gif"/><input type="button" value="Limpar" class="button" onclick="$('exp').value=''"/>
				</div>
		    </form>
		
		    <xsl:choose>
		      <xsl:when test="count(records/record/obras) = 0">
		        <xsl:apply-templates select="records/record/geral/record/erro"/>
		      </xsl:when>
		      <xsl:otherwise>
		        
		          <div class="CabecResul" >
		            
		            	<!-- Novo modelo de paginacao.xsl //-->
						<xsl:copy-of select="$paginacao" />
		              	<!-- Novo modelo de paginacao.xsl //-->
		            
		          </div>
		          <div class="MioloResul">
		            	
						<div class="DivResul">
							<xsl:for-each select="records/record/obras/record">
								<div class="ResulImpar">
									<xsl:if test="position() mod 2 = 0">
		                            	<xsl:attribute name="class">ResulPar</xsl:attribute>
		                            </xsl:if>
									
									<div style="float:left;width:30px;margin-top:4px;"><xsl:value-of select="sequencial"/>)</div>
									
									<xsl:if test="tipo != 'EBK'">
										<input type="image" style="padding:2px 6px 2px 2px; vertical-align:middle" title="Reservar" border="0" src="{$dir_img}refReservar.gif" onclick="window.location.href='?acao=reserva&amp;cod_acervo={codigo}&amp;alias={$varalias}&amp;view=vbibmtit0&amp;exp[]={$varexp}'">
											<xsl:if test="$varlogado = 'False'">
												<xsl:attribute name="onclick">window.location.href='?acao=geral&amp;alias=<xsl:value-of select="$varalias"/>&amp;view=login'</xsl:attribute>
											</xsl:if>
										</input>
									</xsl:if>									
									
									<span><a class="LinksLista" href="?alias={$varalias}&amp;view=vbibmtit1&amp;acao=dados_completos&amp;sv=vbibltitaut0:autores:dt_inc;vbibltitedi0:editores:dt_inc desc;vbibltitass0:assuntos:posicao;vbibltitidi0:idiomas:dt_inc desc;vbibltitane0:anexos:id_visual desc,dt_inc&amp;cod_acervo={codigo}"><xsl:value-of select="substring(titulo,1,30)"/><xsl:if test="string-length(titulo)>30">...</xsl:if></a></span>
									
									<div style="clear:both"></div>
								</div>
							</xsl:for-each>														
						</div>
						
		          </div>
		          <div class="RodapeResul">
		            
						<!-- Novo modelo de paginacao.xsl //-->
						<xsl:copy-of select="$paginacao" />
		              	<!-- Novo modelo de paginacao.xsl //-->
		            
		          </div>
		        
		      </xsl:otherwise>
		    </xsl:choose>
			<br/>
						
		</xsl:with-param>		
	</xsl:call-template>

  </xsl:template>
</xsl:stylesheet>
