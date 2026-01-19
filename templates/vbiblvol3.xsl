<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  <xsl:template match="/">

   	<xsl:variable name="geral" select="records/record/geral/record" />

   	<xsl:variable name="dir_doc" select="$geral/dir_doc" />
   	<xsl:variable name="dir_img" select="$geral/dir_img" />
   	<xsl:variable name="dir_xsl" select="$geral/dir_xsl" />
   	<xsl:variable name="dir_js"  select="$geral/dir_js"  />
   	<xsl:variable name="dir_css" select="$geral/dir_css" />
   
   	<xsl:variable name="varalias" select="$geral/alias" />
   
 	<xsl:choose>
      <!-- Se ocorrer erro faça -->
      <xsl:when test="$geral/erro != ''">
        <!--<xsl:apply-templates select="$geral/erro"/>-->
		<input type="image" hspace="3" message="imprimeBoleto" border="0" src="{$dir_img}refImpressora.gif" onclick="cty.popup.imprimirLocalizacao( {$geral/codigo} )" />
      </xsl:when>
      <!-- Se não ocorrer erro faça -->
      <xsl:otherwise>
		<xsl:for-each select="records/record">
			<!-- Conteudo da pagina -->
			<input type="image" hspace="3" message="imprimeBoleto" border="0" src="{$dir_img}refImpressora.gif" onclick="cty.hint.showHide(this)">
				<!-- Se tiver apenas um volume nao monta lista de volumes e cria o link de-->
				<xsl:if test="count(obras/record) = 1">
					<xsl:attribute name="onclick">cty.popup.imprimirLocalizacao( <xsl:value-of select="obras/record/codigo"/>, '<xsl:value-of select="obras/record/volume"/>' )</xsl:attribute>
				</xsl:if>
			</input>
			<!-- Lista de Volumes -->
			<xsl:if test="count(obras/record) > 1">
				<div class="listVolumes" style="display:none">
					<xsl:for-each select="obras/record">
					  <a href="javascript:void(0);" class="LinksLista" onclick="cty.popup.imprimirLocalizacao( {codigo}, '{volume}' )" >
					  	<span message="imprimeBoleto">
						  	<img src="{$dir_img}refImpressoraPequena.gif" align="absmiddle" style="border:0px; margin-right:2px;"/>
						</span>
						<xsl:value-of select="descricao" /><xsl:text> </xsl:text>
					  </a><br />
					</xsl:for-each>
				</div>
			</xsl:if>
			<!-- Lista de Volumes -->
		</xsl:for-each>		
		<!-- Conteudo da pagina -->
		
	  </xsl:otherwise>
	</xsl:choose> 
       
  </xsl:template>
</xsl:stylesheet>
