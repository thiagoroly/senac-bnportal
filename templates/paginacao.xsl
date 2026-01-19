<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

<xsl:template name="paginacao">
  <xsl:param name="geral" />
  <xsl:param name="params" />
  <xsl:param name="label" />
	
  <table cellpadding="0" cellspacing="0" border="0" width="100%">
    <tr class="CabecResul">
      <xsl:for-each select="$geral">
        <td width="20%" align="left" nowrap="nowrap"><xsl:value-of select="total_respostas"/><xsl:text> </xsl:text> 
			<xsl:choose>
				<xsl:when test="string-length($label) = 0">
					<label message="encontrados">Encontrado(s)</label>
				</xsl:when>
				<xsl:otherwise>
					<xsl:text> </xsl:text><xsl:copy-of select="$label"/>					
				</xsl:otherwise>
			</xsl:choose>
		</td>
		<xsl:if test="pagina_atual &gt; 1 or pagina_ultima &gt; 1">
	        <td width="60%" align="center" nowrap="nowrap"> 
				<label message="pagina"><xsl:text>Página</xsl:text></label>: <xsl:value-of select="format-number(pagina_atual, '#.###')"/><xsl:text> </xsl:text> <label message="paginaDe"><xsl:text> de </xsl:text></label> <xsl:text> </xsl:text> <xsl:value-of select="format-number(pagina_ultima, '#.###')"/>
			</td>
		</xsl:if>
        <td align="right" width="25%">
          <xsl:if test="pagina_atual &gt; 1">
            <a class="LinksLista" href="javascript:ctygNextPag('?{url_pag_pri}', {$params})"><span message="primeira" title="Primeria"><img src="{dir_img}SetaPrim.gif" border="0"/></span></a>
          </xsl:if>
        </td>
        <td align="right" width="25%">
          <xsl:if test="pagina_atual &gt; 1">
            <a class="LinksLista" href="javascript:ctygNextPag('?{url_pag_ant}', {$params})"><span message="anterior" title="Anterior"><img src="{dir_img}SetaAnt.gif" border="0"/></span></a>
          </xsl:if>
        </td>
        <td align="left" width="25%">
          <xsl:if test="pagina_atual &lt; pagina_ultima">
            <a class="LinksLista" href="javascript:ctygNextPag('?{url_pag_pro}', {$params})"><span message="proxima" title="Próxima"><img src="{dir_img}SetaProx.gif" border="0"/></span></a>
          </xsl:if>
        </td>
        <td align="right" width="25%">
          <xsl:if test="pagina_atual &lt; pagina_ultima">
            <a class="LinksLista" href="javascript:ctygNextPag('?{url_pag_ult}', {$params})"><span message="ultima" title="Última"><img src="{dir_img}SetaUlt.gif" border="0"/></span></a>
          </xsl:if>
        </td>
      </xsl:for-each>
    </tr>
  </table>

</xsl:template>

</xsl:stylesheet>