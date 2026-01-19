<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  
  <xsl:template match="faixa">
  	<xsl:choose>
  	  <xsl:when test=". = 0">0-9</xsl:when>
	  <xsl:when test=". = 1">10-19</xsl:when>
	  <xsl:when test=". = 2">20-29</xsl:when>
	  <xsl:when test=". = 3">30-39</xsl:when>
	  <xsl:when test=". = 4">40-49</xsl:when>
	  <xsl:when test=". = 5">50-59</xsl:when>
	  <xsl:when test=". = 6">60-69</xsl:when>
	  <xsl:when test=". = 7">70-79</xsl:when>
	  <xsl:when test=". = 8">80-oo</xsl:when>
	  <xsl:otherwise>Sem idade</xsl:otherwise>
  	</xsl:choose>	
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
      	<div style="height:110px"><xsl:text> </xsl:text></div>
      	<table cellspacing="5" cellpadding="0" border="0" align="center" width="70%">
      	  <tr valign="top">
			<td class="Label" width="25%" style="text-align:left;"><xsl:text>Faixa Etária</xsl:text></td>
			<td class="Label" width="25%"><xsl:text>Feminino</xsl:text></td>
			<td class="Label" width="25%"><xsl:text>Masculino</xsl:text></td>
			<td class="Label" width="25%"><xsl:text>Total</xsl:text></td>
		  </tr>
		  <tr>
		  	<td colspan="4" class="Linha3Pontos"><xsl:text> </xsl:text></td>
		  </tr>
          <xsl:for-each select="records/record/obras/record">
        	<tr valign="top">
			  <td class="Value" style="text-align:left;"><xsl:apply-templates select="faixa"/></td>
			  <td class="Value"><xsl:value-of select="format-number(feminino, '#.###')"/></td>
			  <td class="Value"><xsl:value-of select="format-number(masculino, '#.###')"/></td>
			  <td class="Value"><xsl:value-of select="format-number(total, '#.###')"/></td>
			</tr>  
	      </xsl:for-each>
		  <tr>
		  	<td colspan="4" class="Linha3Pontos"><xsl:text> </xsl:text></td>
		  </tr>
		  <tr>
		  	<td class="Label"><xsl:text>Total:</xsl:text></td>
		  	<td class="Value"><xsl:value-of select="format-number(sum(records/record/obras/record/feminino), '#.###')"/></td>
			<td class="Value"><xsl:value-of select="format-number(sum(records/record/obras/record/masculino), '#.###')"/></td>
			<td class="Value"><xsl:value-of select="format-number(sum(records/record/obras/record/total), '#.###')"/></td>
		  </tr>
		</table>
		<div style="height:110px"><xsl:text> </xsl:text></div>
      </xsl:otherwise>
    </xsl:choose>
    <!-- =============MIOLO fim========================================== -->
	
  </xsl:template>
</xsl:stylesheet>
