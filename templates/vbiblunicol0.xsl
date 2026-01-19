<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  <xsl:template match="/">
	
	<xsl:element name="select">
  	  <xsl:attribute name="class">Select</xsl:attribute>
  	  <xsl:attribute name="name">cbunidade</xsl:attribute>  	  
  	  <xsl:attribute name="id">cbunidade</xsl:attribute>
  	  <xsl:attribute name="OnChange">onChangeUnidadeColecao()</xsl:attribute>
  	  <xsl:element name="option">
   	    <xsl:attribute name="value"></xsl:attribute>Todas
   	  </xsl:element>
	  <!-- Lista das categorias dos usuarios na combobox -->
   	  <xsl:for-each select="records/record/obras/record">
   	  	<xsl:element name="option">
   	  	  <xsl:attribute name="value"><xsl:value-of select="cod_unidade" /></xsl:attribute>
   	  	  <xsl:attribute name="id"><xsl:value-of select="cod_unidade" /></xsl:attribute>
   	  	  <xsl:value-of select="sigla_unidade" />
   	  	</xsl:element>
   	  </xsl:for-each>    	  
	</xsl:element>    		

  </xsl:template>
</xsl:stylesheet>