<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:include href="paginacao.xsl"/>
  <xsl:include href="filtro_letras.xsl"/>
  <xsl:include href="filtro_listas.xsl"/>
    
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
	<xsl:variable name="url">?acao=lista&amp;view=vbibltit3&amp;alias=<xsl:value-of select="$varalias"/></xsl:variable>
	<xsl:variable name="params">'vbibltit3', 'Resp', true, onCarregadoLista</xsl:variable>
		
	<xsl:variable name="paginacao">
		<xsl:call-template name="paginacao">
		    <xsl:with-param name="geral" select="records/record/geral/record"/>
			<xsl:with-param name="params" select="$params"/>
		</xsl:call-template>
	</xsl:variable>
	<!-- Novo modelo de paginacao.xsl //-->
	
	<!-- Novo modelo de filtro_letras.xsl //-->
	<xsl:variable name="filtro_letras">
		<xsl:call-template name="filtro_letras">
		    <xsl:with-param name="url" select="$url"/>
			<xsl:with-param name="params" select="$params"/>
		</xsl:call-template>
    </xsl:variable>
	<!-- Novo modelo de filtro_letras.xsl //-->	

	<!-- Novo modelo de filtro_listas.xsl //--> 
	<xsl:call-template name="filtro_listas">
		<xsl:with-param name="label"><label message="titulos"></label></xsl:with-param>
		<xsl:with-param name="exp" select="$varexp"/>
	    <xsl:with-param name="url" select="$url"/>
		<xsl:with-param name="params" select="$params"/>
	</xsl:call-template>
	<!-- Novo modelo de filtro_listas.xsl //-->

    <!-- Busca por Letra -->
    <xsl:copy-of select="$filtro_letras" />
    <!-- Busca por Letra -->
	
    <br />
    <xsl:choose>
      <xsl:when test="count(records/record/obras) = 0">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>
        <table cellspacing="2" cellpadding="3" align="center" width="100%">
          <tr class="CabecResul">
            <td>
            	<!-- Novo modelo de paginacao.xsl //-->
				<xsl:copy-of select="$paginacao" />
              	<!-- Novo modelo de paginacao.xsl //-->
            </td>
          </tr>
          <tr class="MioloResul">
            <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
            	<tr height="20" align="left">
                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                      <tr class="CabecResul">
                        <td width="30" ></td>
                        <td align="left" style="width:30px"><label message="tipo"></label></td>
						<td align="left" style="width:250px"><label message="titulo"></label></td>
						<td align="left" style="width:50px"><label message="edicao"></label></td>
						<td align="left" style="width:100px"><label message="colacao"></label></td>
						<td align="left" style="width:80px"><label message="dataPub"></label></td>
						<td align="left"><label message="local"></label></td>
                      </tr>
                    </table></td>
                </tr>
                <tr class="TrResul">
                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                      <xsl:for-each select="records/record/obras/record">
                        <tr class="ResulImpar">
                          <xsl:if test="position() mod 2 = 0">
                            <xsl:attribute name="class">ResulPar</xsl:attribute>
                          </xsl:if>
                          <td width="30" align="right"><xsl:value-of select="sequencial"/>) </td>
						  <td style="width:30px"><xsl:value-of select="tipo"/></td>
                          <td style="width:250px">
                          	<div style="overflow:hidden; height:14px;">
                          	  <a class="LinksLista" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]={codigo}/CODIGO', 'vbibltit0', 'Resp', true, onCarregadoBusca)"> <xsl:value-of select="titulo"/> </a>
							</div> 
						  </td>
                          <td style="width:50px"><xsl:value-of select="edicao"/></td>
						  <td style="width:100px"><xsl:value-of select="colacao"/></td>
						  <td style="width:80px"><xsl:value-of select="data_pub"/></td>
						  <td><xsl:value-of select="local"/></td>
                        </tr>
                      </xsl:for-each>
                    </table></td>
                </tr>
              </table></td>
          </tr>
          <tr class="RodapeResul">
            <td>
            	<!-- Novo modelo de paginacao.xsl //-->
				<xsl:copy-of select="$paginacao" />
              	<!-- Novo modelo de paginacao.xsl //-->
            </td>
          </tr>
        </table>
      </xsl:otherwise>
    </xsl:choose>
    <!-- =============MIOLO fim========================================== -->
    <br />
	
    <!-- Busca por Letra -->
    <xsl:copy-of select="$filtro_letras" />
    <!-- Busca por Letra -->
  </xsl:template>
</xsl:stylesheet>
