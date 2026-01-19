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
    <xsl:variable name="varalias" select="records/record/geral/record/alias"/>
    <xsl:variable name="varurl_pag_ant" select="records/record/geral/record/url_pag_ant" />
    <xsl:variable name="varurl_pag_pro" select="records/record/geral/record/url_pag_pro" />
    <xsl:variable name="varurl_pag_pri" select="records/record/geral/record/url_pag_pri" />
    <xsl:variable name="varurl_pag_ult" select="records/record/geral/record/url_pag_ult" />
	<xsl:variable name="varexp" select="records/record/geral/record/exp" />
	
	<!-- Novo modelo de paginacao.xsl //-->
	<xsl:variable name="url">?acao=lista&amp;view=vbiblidi0&amp;alias=<xsl:value-of select="$varalias"/></xsl:variable>
	<xsl:variable name="params">'vbiblidi0', 'Resp', true, onCarregadoLista</xsl:variable>
		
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
		<xsl:with-param name="label"><label message="idiomas"></label></xsl:with-param>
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
                <tr class="CabecResul" height="20" align="left">
                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                      <tr>
                        <td width="30"></td>
                        <td width="100"><label message="sigla"></label></td>
                        <td><label message="descricao"></label></td>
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
                          <td align="right" width="30"><xsl:value-of select="sequencial"/>) </td>
                          <td align="left" class="LinksLista" width="100"><xsl:value-of select="sigla"/></td>
                          <td align="left" class="LinksLista"><div style="overflow:hidden; height:14px;"><xsl:value-of select="nome"/></div></td>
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
    <br />
    <!-- Busca por Letra -->
    <xsl:copy-of select="$filtro_letras" />
    <!-- Busca por Letra -->
  </xsl:template>
</xsl:stylesheet>
