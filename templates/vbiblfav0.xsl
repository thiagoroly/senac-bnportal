<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
<xsl:include href="erro.xsl"/>
<xsl:decimal-format decimal-separator="," grouping-separator="."/>

  <xsl:template match="avaliacao">
  	<xsl:choose>
		<xsl:when test=". = 1">Ruim</xsl:when>
		<xsl:when test=". = 2">Regular</xsl:when>
		<xsl:when test=". = 3">Bom</xsl:when>
		<xsl:when test=". = 4">Ótimo</xsl:when>
		<xsl:when test=". = 5">Excelente</xsl:when>
	</xsl:choose>
  </xsl:template>

<xsl:template match="/">

	<xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
	<xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl" />
	<xsl:variable name="varalias" select="records/record/geral/record/alias" />
	
	<div id="comentarios" class="ResulPar" style="border:1px solid #EEEEEE; padding:5px; margin:10px 10px 0px 10px;">
	  <form method="GET" name="favorito" id="favorito" onSubmit="cty.vbiblfav0.postar(); return false;">
	  	<xsl:for-each select="records/record/obras/record">
		  	<input type="hidden" name="codigo" value="{codigo}"/>
			<font class="tdTabin">Título: </font><xsl:value-of select="tipo"/><xsl:text> - </xsl:text> 
			<xsl:choose>
				<xsl:when test="tipo = 'LEG'">
	    	    	  <xsl:value-of select="especie"/><xsl:text> </xsl:text>	
		        	  <xsl:value-of select="numero"/><xsl:text> </xsl:text>
					  <xsl:value-of select="data_documento"/><xsl:text> </xsl:text>
				</xsl:when>						
				<xsl:otherwise>
	    	    	<xsl:if test="titulo_artigo != ''">
		        	  <xsl:value-of select="titulo_artigo"/><xsl:text> </xsl:text>
		  	        </xsl:if> 
		  	        <xsl:value-of select="titulo_inicio"/>
				</xsl:otherwise>
			</xsl:choose>
			<xsl:if test="titulo_subtit != ''"><xsl:text>: </xsl:text><xsl:value-of select="titulo_subtit"/></xsl:if>
		</xsl:for-each>
		<br/>
		<textarea name="comentario" class="TextArea" rows="5" style="margin-top:4px;width:410px;"></textarea>
		<br/>
		<table cellpadding="3" cellspacing="0" border="0" widht="100%" align="center">
		  <tr><td>
		  	  <div class="bordaButton">
	          	<input type="reset" value="Limpar" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" onclick="document.forms.favorito.comentario.focus()" />
	          </div>
	  	  </td><td>
	      	  <div class="bordaButton">
	          	<input type="submit" value="Salvar" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" />
	          </div>
		  </td></tr>
	  	</table>
	  </form>		
	</div>
	
</xsl:template>
</xsl:stylesheet>

