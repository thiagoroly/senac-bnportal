<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:include href="paginacao.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  <xsl:template match="/">

	<xsl:variable name="dir_doc" select="records/record/geral/record/dir_doc" />
    <xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
    <xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl" />
    <xsl:variable name="dir_js"  select="records/record/geral/record/dir_js"  />
    <xsl:variable name="dir_css" select="records/record/geral/record/dir_css" />

    <xsl:variable name="varalias" select="records/record/geral/record/alias" />
    <xsl:variable name="varurl_pag_ant" select="records/record/geral/record/url_pag_ant" />
    <xsl:variable name="varurl_pag_pro" select="records/record/geral/record/url_pag_pro" />
    <xsl:variable name="varurl_pag_pri" select="records/record/geral/record/url_pag_pri" />
    <xsl:variable name="varurl_pag_ult" select="records/record/geral/record/url_pag_ult" />
    <xsl:variable name="varexp" select="records/record/geral/record/exp" />
	
	<!-- Novo modelo de paginacao.xsl //-->
	<xsl:variable name="paginacao">
		<xsl:call-template name="paginacao">
		    <xsl:with-param name="geral" select="records/record/geral/record"/>
		</xsl:call-template>
	</xsl:variable>
	<!-- Novo modelo de paginacao.xsl //-->
	
	
	<table cellspacing="2" cellpadding="3" align="center" width="100%">
	  <tr class="CabecResul" >
		<td>
			<xsl:copy-of select="$paginacao" />
		</td>
	  </tr>
	  <tr class="MioloResul">
		<td>
			<table cellpadding="4" cellspacing="0" border="0" width="100%">
			    <thead>
				  <tr class="CabecResul">
					 <td width="100px"></td>
					 <td>Arquivo</td>
				  </tr>				
				</thead>
				<tbody>
				  <xsl:for-each select="records/record/obras/record">
					<xsl:variable name="seqobra"><xsl:value-of select="sequencial"/></xsl:variable>
					<tr class="ResulImpar">
						<xsl:if test="$seqobra mod 2 = 0">
							<xsl:attribute name="class">ResulPar</xsl:attribute>
						</xsl:if>
						<td width="100px">
						   <xsl:choose>
								<xsl:when test="id_thumb != ''">
								   <div class="contRefFotos">
						              <img src="http://desenv2/scripts/bnweb/ora/t2gdrive.exe?id_thumb={id_thumb}&amp;mime={mime}" alt="" title="" width="100" height="120" class="RefFotos"/>
								   </div>
								</xsl:when>   
								<xsl:otherwise>
								   <xsl:text></xsl:text>
								</xsl:otherwise>
						   </xsl:choose>		
						</td>	
				
						<td style="vertical-align:top">
						   <a class="LinksLista" href="javascript:void(0)" onclick="cty.windowOpen('http://desenv2/scripts/bnweb/ora/t2gdrive.exe?id_arquivo={id_arquivo}&amp;mime={mime}&amp;arquivo={arquivo}', 'Documentos')"><xsl:value-of select="arquivo" /></a>
						</td>
					</tr>
				  </xsl:for-each>
				</tbody>  
			</table>	
		</td>
	  </tr>
	  <tr class="RodapeResul">
		<td>
			<xsl:copy-of select="$paginacao" />
		</td>
	  </tr>
	</table>
	
  </xsl:template>
</xsl:stylesheet>
