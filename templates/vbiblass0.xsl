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
	<xsl:variable name="url">?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;alias=<xsl:value-of select="$varalias"/></xsl:variable>
	<xsl:variable name="params">'vbiblass0', 'Resp', true, onCarregadoLista</xsl:variable>
		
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
		<xsl:with-param name="label"><label message="assuntos"></label></xsl:with-param>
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
          <tr class="CabecResul" >
            <td>
            	<!-- Novo modelo de paginacao.xsl //-->
				<xsl:copy-of select="$paginacao" />
              	<!-- Novo modelo de paginacao.xsl //-->
            </td>
          </tr>
          <tr class="MioloResul">
            <td>
            	<table cellpadding="3" cellspacing="0" border="0" width="100%">
                <tr height="20" align="left">
                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                      <tr class="CabecResul">
                        <td width="30" ></td>
                        <td width="15"></td>
                        <td align="left"><label message="assunto"></label></td>
                        <td align="right" width="100"><label message="classificacao"></label></td>
                      </tr>
                    </table></td>
                </tr>
                <tr class="TrResul">
                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                      <xsl:for-each select="records/record/obras/record">
                        <xsl:variable name="seqobra"><xsl:value-of select="sequencial"/></xsl:variable>
                        <tr class="ResulImpar">
                          <xsl:if test="position() mod 2 = 0">
                            <xsl:attribute name="class">ResulPar</xsl:attribute>
                          </xsl:if>
                          <td width="30" valign="top" align="right"><xsl:value-of select="sequencial"/>)</td>
                          <td width="15" valign="top"><xsl:if test="count(remissivas)>0">
                              <a class="LinksLista" href="javascript:abreFechaPasta({sequencial})"> <img src="{$dir_img}pastaFechada.gif" id="img{sequencial}" border="0" /> </a>
                            </xsl:if>
                          </td>
                          <td align="left" valign="top"><div style="overflow:hidden; height:14px;"><a class="LinksLista" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/ASSUNTO', 'vbibltit0', 'Resp', true, onCarregadoBusca)"><xsl:value-of select="termo"/></a></div> </td>
                          <td align="right" valign="top" class="LinksLista" width="100"><xsl:value-of select="class"/> </td>
                        </tr>
                        <xsl:if test="count(remissivas)>0">
                          <tr class="ResulImpar">
                            <xsl:if test="position() mod 2 = 0">
                              <xsl:attribute name="class">ResulPar</xsl:attribute>
                            </xsl:if>
                            <td/>
                            <td/>
                            <td><div id="sub{sequencial}" style="display:none">
                                <table cellspacing="0" cellpadding="0" border="0" width="100%">
                                  <xsl:for-each select="remissivas/record">
                                    <tr class="ResulImpar">
                                      <xsl:if test="$seqobra mod 2 = 0">
                                        <xsl:attribute name="class">ResulPar</xsl:attribute>
                                      </xsl:if>
                                      <td width="25"><img src="{$dir_img}rm{tipo_rel}.gif" hspace="3" alt="{tipo_rel}" align="absmiddle"/> </td>
                                      <!-- <td><a class="LinksLista" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/ASSUNTO', 'vbibltit0', 'Resp')"><xsl:value-of select="nome"/></a></td> -->
									  <!--<td><a class="LinksLista" href="javascript:ctygNextPag('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:cod_rel&amp;exp={tit1}&amp;alias={$varalias}', 'vbiblass0', 'Resp')"><xsl:value-of select="nome"/></a></td>-->
									  <td><div style="overflow:hidden; height:14px;"><a class="LinksLista" href="javascript:ctygNextPag('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;cod_ass={cod_remissiva}&amp;alias={$varalias}', {$params})"><xsl:value-of select="nome"/></a></div></td>
									  <td width="100" align="right" class="LinksLista"><xsl:value-of select="class"/></td>									  
                                    </tr>
                                  </xsl:for-each>
                                </table>
                              </div></td>
                            <td/>
                          </tr>
                        </xsl:if>
                      </xsl:for-each>
                    </table></td>
                </tr>
              </table>
			
			</td>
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
    <br />
    <table class="CabecResul" cellspacing="1" cellpadding="3" align="center">
      <tr class="CabecResul" align="left">
        <td colspan="3"><label message="indice"></label></td>
      </tr>
      <tr class="TrResul" align="left">
        <td width="33%"><img src="{$dir_img}rmUP.gif" hspace="3" title="Usado para" align="absmiddle"/><label message="usadoPara"></label></td>
        <td width="33%"><img src="{$dir_img}rmTE.gif" hspace="3" title="Termo especifico" align="absmiddle"/><label message="termoEspecifico"></label></td>
        <td width="33%"><img src="{$dir_img}rmTR.gif" hspace="3" title="Termo relacionado" align="absmiddle"/><label message="termoRelacionado"></label></td>
      </tr>
      <tr class="TrResul" align="left">
        <td><img src="{$dir_img}rmUSE.gif" hspace="3" title="Use" align="absmiddle"/><label message="use"></label></td>
        <td><img src="{$dir_img}rmTG.gif" hspace="3" title="Termo genérico" align="absmiddle"/><label message="termoGenerico"></label></td>
        <td><img src="{$dir_img}rmTO.gif" hspace="3" title="Termo oposto" align="absmiddle"/><label message="termoOposto"></label></td>
      </tr>
    </table>
  </xsl:template>
</xsl:stylesheet>
