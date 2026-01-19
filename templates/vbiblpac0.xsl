<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
    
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

 	<xsl:variable name="geral" select="records/record/geral/record" />
 	<xsl:variable name="listas" select="records/record/listas/record" />
	<xsl:variable name="obras" select="records/record/obras/record" /> 	
 	
	<xsl:variable name="dir_doc" select="$geral/dir_doc" />
    <xsl:variable name="dir_img" select="$geral/dir_img" />
    <xsl:variable name="dir_xsl" select="$geral/dir_xsl" />
    <xsl:variable name="dir_js"  select="$geral/dir_js"  />
    <xsl:variable name="dir_css" select="$geral/dir_css" />

    <xsl:variable name="varalias" select="$geral/alias" />
    
	<div style="width:90%;">

		<div class="tdTabin">
		Se você deseja ficar atualizado com os catálogos da Biblioteca, selecione as suas áreas de interesses para receber e-mails com as novidades literárias de nosso acervo.
		</div>
		<br/><br/>
		
		<xsl:choose>
		  <xsl:when test="count($listas/areas/record) = 0">
			<xsl:apply-templates select="$geral/erro"/>
		  </xsl:when>
		  <xsl:otherwise>
			
			 <div class="interesses">
				<xsl:for-each select="$listas/areas/record">
					<xsl:variable name="codigo" select="codigo"/>
					<div>
						<img id="acon{sequencial}" src="{$dir_img}checkOff.gif" onclick="cty.history.forward('#acao=interesse_adiciona&amp;uv=vbiblaco1:areas:tit1&amp;sv=vbiblpacass0:assuntos:tit1&amp;alias={$varalias}&amp;view=vbiblpac0&amp;cod_acon={codigo}&amp;paginar=0')">
							<xsl:for-each select="$obras">
								<xsl:if test="./codigo = $codigo">
									<xsl:attribute name="src"><xsl:value-of select="$dir_img"/>checkOn.gif</xsl:attribute>
									<xsl:attribute name="onclick">cty.history.forward('#acao=interesse_cancela&amp;uv=vbiblaco1:areas:tit1&amp;sv=vbiblpacass0:assuntos:tit1&amp;alias=<xsl:value-of select="$varalias"/>&amp;view=vbiblpac0&amp;cod_acon=<xsl:value-of select="codigo"/>&amp;paginar=0')</xsl:attribute>
								</xsl:if>
							</xsl:for-each>		       			
						</img>
						<label for="acon{sequencial}" onclick="$('acon{sequencial}').onclick();"><xsl:value-of select="nome"/></label>
						<div>
							<xsl:variable name="assuntos">
								<xsl:for-each select="$obras">
									<xsl:if test="./codigo = $codigo">
										<xsl:for-each select="assuntos/record"><xsl:value-of select="nome"/>, </xsl:for-each>
									</xsl:if>
								</xsl:for-each>
							</xsl:variable>
							<xsl:value-of select="substring($assuntos, 1, string-length($assuntos)-2)"/>
						</div>
					</div>	       
				</xsl:for-each>
			 </div>
			
		  </xsl:otherwise>
		</xsl:choose>
		
	</div>
    
    <!-- =============MIOLO fim========================================== -->
    <br />
	
  </xsl:template>
</xsl:stylesheet>
