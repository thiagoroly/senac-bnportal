<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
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
    <xsl:variable name="geral" select="records/record/geral/record"/>
    <xsl:variable name="varalias" select="records/record/geral/record/alias"/>
	<xsl:variable name="varexp" select="records/record/geral/record/exp" />

	<!-- Novo modelo de filtro_letras.xsl //-->
	<xsl:variable name="url">?acao=nova_aquisicao&amp;tipo=FAS&amp;view=vbiblnaqp0&amp;alias=<xsl:value-of select="$varalias"/></xsl:variable>
	<xsl:variable name="params">'vbiblnaqp0', 'Resp', true, onCarregadoLista</xsl:variable>
	
	<xsl:variable name="filtro_letras">
		<xsl:call-template name="filtro_letras">
		    <xsl:with-param name="url" select="$url"/>
			<xsl:with-param name="params" select="$params"/>
		</xsl:call-template>
    </xsl:variable>
	<!-- Novo modelo de filtro_letras.xsl //-->
	
	<!-- Filtro Unidade Novas Aquisicoes -->
	<xsl:if test="count(records/record/listas/record/unidades/record) > 1 and $geral/acao = 'NOVA_AQUISICAO'">
		<xsl:variable name="cod_unidade" select="records/record/geral/record/unidade"/>
		
		<table align="center">
	      <tr><td class="td_tabin">
	    	<label message="unidade"></label>:<xsl:text> </xsl:text>
	      </td>
	      <td>
	    	<div id="optionUnidades">
	    	 	<xsl:element name="select">
			  	  <xsl:attribute name="class">Select</xsl:attribute>
			  	  <xsl:attribute name="name">cbunidade</xsl:attribute>  	  
			  	  <xsl:attribute name="id">cbunidade</xsl:attribute>
			  	  <xsl:attribute name="OnChange">cty.vbibltit0.onChangeUnidade( '<xsl:value-of select="$geral/tipo" />', '<xsl:value-of select="$geral/view" />' )</xsl:attribute>
			  	  <xsl:element name="option">
			   	    <xsl:attribute name="value">-1</xsl:attribute>
					<xsl:attribute name="message">todas</xsl:attribute>
			   	  </xsl:element>
				  <!-- Lista das categorias dos usuarios na combobox -->
			   	  <xsl:for-each select="records/record/listas/record/unidades/record">
			   	  	<xsl:element name="option">
			   	  	  <xsl:attribute name="value"><xsl:value-of select="cod_unidade" /></xsl:attribute>
					  <xsl:if test="$cod_unidade = cod_unidade">
					  	<xsl:attribute name="selected">selected</xsl:attribute>
					  </xsl:if>
			   	  	  <xsl:value-of select="nome_unidade" />
			   	  	</xsl:element>
			   	  </xsl:for-each>    	  
				</xsl:element> 
	    	</div>
	      </td></tr>
	    </table>	
	    <br />
	</xsl:if>	
	<!-- Filtro Unidade Novas Aquisicoes -->
	
	<!-- Novo modelo de filtro_listas.xsl //--> 
	<xsl:call-template name="filtro_listas">
		<xsl:with-param name="label"><label message="novasAquisicoes"></label></xsl:with-param>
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
            <td><!--INICIAO DA PAGINACAO//-->
              <table cellpadding="0" cellspacing="0" border="0" width="100%">
                <tr>
                    <td width="20%" align="left"></td>
                    <td width="60%" align="center"><xsl:value-of select="format-number(count(records/record/obras/record/tipo), '#.###')"/> <label message="novasAquisicoes"></label></td>
                    <td width="20%" align="right"></td>
                </tr>
              </table>
              <!--FINAL DA PAGINACAO//-->
            </td>
          </tr>
          <tr class="MioloResul">
            <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
                <tr class="CabecResul" height="20" align="left">
                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                      <tr>
                        <td width="30"></td>
                        <td align="left" width="30"><label message="tipo"></label></td>
						<td align="left" width="70"><label message="anoFasc"></label></td>
                        <td align="left" width="60"><label message="volume"></label></td>
                        <td align="left" width="60"><label message="numero"></label></td>
                        <td align="left" width="100"><label message="dataFasc"></label></td>
                        <td align="left" width="100"><label message="unidade"></label></td>
                        <td align="left"><label message="tituloDoPeriodico"></label></td>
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
                          <td align="left" class="LinksLista" width="30"><xsl:value-of select="tipo"/></td>
						  <td align="left" class="LinksLista" width="70"><xsl:value-of select="ano"/></td>
                          <td align="left" class="LinksLista" width="60"><xsl:value-of select="volume"/></td>
                          <td align="left" class="LinksLista" width="60"><xsl:value-of select="numero"/></td>
                          <td align="left" class="LinksLista" width="100"><xsl:value-of select="data"/></td>
                          <td align="left" class="LinksLista" width="100"><xsl:value-of select="sigla_unidade"/></td>
                          <td align="left" class="LinksLista"><xsl:value-of select="tit_per"/></td>
                          
                        </tr>
                      </xsl:for-each>
                    </table></td>
                </tr>
              </table></td>
          </tr>
          <tr class="RodapeResul">
            <td></td>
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
