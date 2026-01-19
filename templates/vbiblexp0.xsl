<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  <xsl:template match="/">

      <!-- Se ocorrer erro faça -->
      <xsl:if test="not(records/record/geral/record/erro)">
		<!-- Conteudo da pagina -->
		
		<ul>
			<!--<li align="center">
				<span style="display:block;text-align:center;"><b>AutoComplete:</b> EM DESENVOLVIMENTO!!!</span>
			</li>-->
		<xsl:for-each select="records/record/obras/record">
			<li>
				<div style="display:table;width:100%">
				<span class="label"><xsl:value-of select="termo"/></span> <span class="end"><xsl:value-of select="qta"/> resultados</span>
				<span class="value" style="display:none"><xsl:value-of select="termo"/></span>
				</div>
			</li>
		</xsl:for-each>
		</ul>		
		<!-- Conteudo da pagina -->
   			
  	  </xsl:if>

       
  </xsl:template>
</xsl:stylesheet>
