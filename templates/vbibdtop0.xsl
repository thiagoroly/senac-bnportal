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
      	<div style="height:100px"><xsl:text> </xsl:text></div>
      	<table cellspacing="5" cellpadding="0" border="0" align="center" width="90%">
      	  <tr valign="top">
			<td class="Label" width="10%" style="text-align:left;"><xsl:text>Posição</xsl:text></td>
			<td class="Label" width="80%" style="text-align:left;"><xsl:text>Título</xsl:text></td>
			<td class="Label" width="10%"><xsl:text>Empréstimos</xsl:text></td>
		  </tr>
		  <tr>
		  	<td colspan="4" class="Linha3Pontos"><xsl:text> </xsl:text></td>
		  </tr>
          <xsl:for-each select="records/record/obras/record">
        	<tr valign="top">
			  <td class="Value" style="text-align:left;"><xsl:value-of select="position()"/>º</td>
			  <td class="Value" style="text-align:left;">
			  	<xsl:variable name="chamada"><xsl:value-of select="tipo"/><xsl:text> - </xsl:text><xsl:value-of select="cod_acervo"/><xsl:text> </xsl:text><xsl:value-of select="titulo"/></xsl:variable>
				<div class="Value" style=""><xsl:value-of select="$chamada"/></div>
			  </td>
			  <td class="Value"><xsl:value-of select="format-number(qta, '#.###')"/></td>
			</tr>  
	      </xsl:for-each>
		  <tr>
		  	<td colspan="4" class="Linha3Pontos"><xsl:text> </xsl:text></td>
		  </tr>
		  <tr>
		  	<td class="Label" colspan="2"><xsl:text>Total:</xsl:text></td>
			<td class="Value"><xsl:value-of select="format-number(sum(records/record/obras/record/qta), '#.###')"/></td>
		  </tr>
		</table>
		<div style="height:100px"><xsl:text> </xsl:text></div>
      </xsl:otherwise>
    </xsl:choose>
    <!-- =============MIOLO fim========================================== -->
	
  </xsl:template>
</xsl:stylesheet>
