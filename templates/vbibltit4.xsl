<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="vbibltit0.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  <xsl:template match="/">
  	
	<xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
	<xsl:variable name="language" select="records/record/geral/record/language" />
	
	<img src="{$dir_img}/cabecSite{$language}.gif" style="width:650px"/>
	
	<xsl:apply-templates select="records/record/obras"/>
	  
  </xsl:template>
</xsl:stylesheet>
  