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
	<xsl:variable name="dir_doc"  select="records/record/geral/record/dir_doc" />
    <xsl:variable name="dir_img"  select="records/record/geral/record/dir_img" />
    <xsl:variable name="dir_xsl"  select="records/record/geral/record/dir_xsl" />
    <xsl:variable name="dir_js"   select="records/record/geral/record/dir_js"  />
    <xsl:variable name="dir_css"  select="records/record/geral/record/dir_css" />
    <xsl:variable name="varalias" select="records/record/geral/record/alias" />

    <xsl:choose>
      <xsl:when test="count(records/record/obras) = 0">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>
      	<table cellspacing="0" cellpadding="15" border="0" width="100%">
      	  <tr valign="top">
        	<xsl:for-each select="records/record/obras/record[sequencial&lt;=3]">
          	  <td width="14%">	
    	   		<img src="{$dir_doc}{url}" style="height:400px;width:333px;border:1px solid #aabfdf;">
    	   		  <xsl:if test="string-length(url) = 0">
    	   		  	<xsl:attribute name="src"><xsl:value-of select="$dir_img"/>refSemImagemGrande.gif</xsl:attribute>
				  </xsl:if>
    	   		</img>
    	   		<br/>
		  	  </td>
			  <td width="14%">
			  	<span class="Destaque">
			  	  <xsl:variable name="titulo">
			  		<xsl:if test="string-length(titulo) != 0"><xsl:value-of select="titulo"/><xsl:text> - </xsl:text></xsl:if>
					<xsl:if test="string-length(editor) != 0"><xsl:value-of select="editor"/><xsl:text> - </xsl:text></xsl:if>
					<xsl:if test="string-length(edicao) != 0"><xsl:value-of select="edicao"/><xsl:text> - </xsl:text></xsl:if>
					<xsl:if test="string-length(data_pub) != 0"><xsl:value-of select="data_pub"/><xsl:text> - </xsl:text></xsl:if>
				  </xsl:variable>
				  <xsl:value-of select="substring ($titulo, 1, string-length($titulo)-3)"/>
				</span>
			  </td>  
	    	</xsl:for-each>
		  </tr>
		  <tr>
		  	<td colspan="6" class="Linha3Pontos"><xsl:text> </xsl:text></td>
		  </tr>
      	  <tr valign="top">
        	<xsl:for-each select="records/record/obras/record[sequencial&gt;3]">
          	  <td width="14%">
    	   		<img src="{$dir_doc}{url}" style="height:400px;width:333px;border:1px solid #aabfdf;">
    	   		  <xsl:if test="string-length(url) = 0">
    	   		  	<xsl:attribute name="src"><xsl:value-of select="$dir_img"/>refSemImagemGrande.gif</xsl:attribute>
				  </xsl:if>
    	   		</img>
				<br/>
		  	  </td>
			  <td width="14%">
			  	<span class="Destaque">
			  	  <xsl:variable name="titulo">
			  		<xsl:if test="string-length(titulo) != 0"><xsl:value-of select="titulo"/><xsl:text> - </xsl:text></xsl:if>
					<xsl:if test="string-length(editor) != 0"><xsl:value-of select="editor"/><xsl:text> - </xsl:text></xsl:if>
					<xsl:if test="string-length(edicao) != 0"><xsl:value-of select="edicao"/><xsl:text> - </xsl:text></xsl:if>
					<xsl:if test="string-length(data_pub) != 0"><xsl:value-of select="data_pub"/><xsl:text> - </xsl:text></xsl:if>
				  </xsl:variable>
				  <xsl:value-of select="substring ($titulo, 1, string-length($titulo)-3)"/>
				</span>
			  </td>  
	    	</xsl:for-each>
		  </tr>
		</table>
      </xsl:otherwise>
    </xsl:choose>
    <!-- =============MIOLO fim========================================== -->
	
  </xsl:template>
</xsl:stylesheet>
