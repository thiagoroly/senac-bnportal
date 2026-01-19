<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>

  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  
  <!-- Pega texto e coloca as quebras de linha -->
  <xsl:template name="line-breaks">
    <xsl:param name="text"/>
    <xsl:choose>
      <xsl:when test="contains($text,'&#10;')">
        <xsl:value-of select="substring-before($text,'&#10;')"/>
        <br/>
        <xsl:call-template name="line-breaks">
          <xsl:with-param name="text"  select="substring-after($text,'&#10;')"/>
        </xsl:call-template>
      </xsl:when>
      <xsl:otherwise>
        <xsl:value-of select="$text"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>  
  
  <xsl:template name="aspas">
    <xsl:param name="text"/>
    <xsl:choose>
      <xsl:when test="contains($text,'&amp;quot;')">
        <xsl:value-of select="substring-before($text,'&amp;quot;')"/>"<xsl:call-template name="aspas">
          <xsl:with-param name="text"  select="substring-after($text,'&amp;quot;')"/>
        </xsl:call-template>
      </xsl:when>
      <xsl:otherwise>
        <xsl:value-of select="$text"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>    
  
  <xsl:template match="notas|resumo|conteudo">
	  
	<xsl:variable name="valor">
		<xsl:call-template name="line-breaks">
		  <xsl:with-param name="text" select="."/>
		</xsl:call-template>
	</xsl:variable>
	<xsl:call-template name="aspas">
	  <xsl:with-param name="text" select="$valor"/>
	</xsl:call-template>
		
  </xsl:template>  
  
  <xsl:template match="idiomas|assuntos|editores">
	  <table cellspacing="0" cellpadding="0">
        <xsl:for-each select="./record">
          <tr >
            <td><xsl:value-of select="nome" /></td>
          </tr>
        </xsl:for-each>
      </table>
  </xsl:template>
  
  <!-- Campo-Conteudo -->
  <xsl:template name="linha">
	<xsl:param name="label"/>
	<xsl:param name="campo"/>
	<xsl:if test="string-length($campo) != 0">
	  <tr >
	    <td valign="top" nowrap="nowrap" class="CamposDadosCompletos" style="width:70px"><xsl:copy-of select="$label"/>:</td>
	    <td>
	      <xsl:apply-templates select="$campo"/>
	    </td>
	  </tr>
	</xsl:if>
  </xsl:template>
  
  <!-- Linha Campo-Conteudo -->
  <xsl:template match="record" mode="ficha">
  	<h6 style="clear:both; width:100%;">
		<table width="100%">
			<!-- classificacao -->
			<xsl:call-template name="linha">
				<xsl:with-param name="label"><label message="classificacao"></label></xsl:with-param>
				<xsl:with-param name="campo" select="classificacao"/>
			</xsl:call-template>
			<!-- titulo -->
			<xsl:call-template name="linha">
				<xsl:with-param name="label"><label message="titulo"></label></xsl:with-param>
				<xsl:with-param name="campo" select="titulo_completo"/>
			</xsl:call-template>
			<!-- local -->
			<xsl:call-template name="linha">
				<xsl:with-param name="label"><label message="local"></label></xsl:with-param>
				<xsl:with-param name="campo" select="local"/>
			</xsl:call-template>
			<!-- editor -->
			<xsl:call-template name="linha">
				<xsl:with-param name="label"><label message="editor_es"></label></xsl:with-param>
				<xsl:with-param name="campo" select="editores"/>
			</xsl:call-template>
			<!-- periodicidade -->
			<xsl:call-template name="linha">
				<xsl:with-param name="label"><label message="periodicidade"></label></xsl:with-param>
				<xsl:with-param name="campo" select="periodicidade"/>
			</xsl:call-template>
			<!-- idiomas -->
			<xsl:call-template name="linha">
				<xsl:with-param name="label"><label message="idioma_s"></label></xsl:with-param>
				<xsl:with-param name="campo" select="idiomas"/>
			</xsl:call-template>
			<!-- assuntos -->
			<xsl:call-template name="linha">
				<xsl:with-param name="label"><label message="assunto_s"></label></xsl:with-param>
				<xsl:with-param name="campo" select="assuntos"/>
			</xsl:call-template>
			<!-- notas -->
			<xsl:call-template name="linha">
				<xsl:with-param name="label"><label message="notas"></label></xsl:with-param>
				<xsl:with-param name="campo" select="notas"/>
			</xsl:call-template>
			<!-- resumo -->
			<xsl:call-template name="linha">
				<xsl:with-param name="label"><label message="resumo"></label></xsl:with-param>
				<xsl:with-param name="campo" select="resumo"/>
			</xsl:call-template>
			<!-- conteudo -->
			<xsl:call-template name="linha">
				<xsl:with-param name="label"><label message="conteudo"></label></xsl:with-param>
				<xsl:with-param name="campo" select="conteudo"/>
			</xsl:call-template>			
		</table>
	</h6>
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

	<xsl:variable name="dir_doc" select="records/record/geral/record/dir_doc" />
    <xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
    <xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl" />
    <xsl:variable name="dir_js"  select="records/record/geral/record/dir_js"  />
    <xsl:variable name="dir_css" select="records/record/geral/record/dir_css" />

    <xsl:variable name="varalias" select="records/record/geral/record/alias" />
	
    <!--
=====================================================
Busca por Letra - Inicio
=====================================================
// -->

    <br />
    <xsl:choose>
      <xsl:when test="count(records/record/obras) = 0">
     	<xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>
        <table cellspacing="2" cellpadding="3" align="center" width="100%">
          <tr class="CabecResul">
            <td >
            	<img src="{$dir_img}refTransparente.gif"/>
            </td>
          </tr>
          <tr class="MioloResul">
            <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
                <tr>
                  <td colspan="5"><table cellpadding="4" cellspacing="0" border="0" width="100%">
                      <xsl:for-each select="records/record/obras/record">
                        <tr class="ResulPar">
                          <td>
                          	<!--<a class="LinksLista" href="javascript:ctygNextPag('?acao=busca_col&amp;cod_per={codigo}&amp;alias={$varalias}', 'vbiblcol0', 'Resp', true, onCarregadoColecao)"> <xsl:value-of select="titulo"/> </a>-->
							<xsl:apply-templates select="." mode="ficha"/> 
						  </td>
                        </tr>
                                     
                      </xsl:for-each>
                    </table></td>
                </tr>
              </table></td>
          </tr>
          <tr class="RodapeResul">
            <td>
				<img src="{$dir_img}refTransparente.gif"/>            	
            </td>
          </tr>
        </table>
      </xsl:otherwise>
    </xsl:choose>
    
    <br />
	
  </xsl:template>
</xsl:stylesheet>
