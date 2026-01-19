<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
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

	<xsl:if test="count(records/record/listas/record/unidades/record) > 1">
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
			  	  <xsl:attribute name="OnChange">cty.vbiblqta1.onChangeUnidade()</xsl:attribute>
			  	  <xsl:element name="option">
			   	    <xsl:attribute name="value">9999</xsl:attribute>
					<xsl:attribute name="message">todas</xsl:attribute>
			   	  </xsl:element>
				  <!-- Lista das categorias dos usuarios na combobox -->
			   	  <xsl:for-each select="records/record/listas/record/unidades/record">
			   	  	<xsl:element name="option">
			   	  	  <xsl:attribute name="value"><xsl:value-of select="cod_unidade" /></xsl:attribute>
					  <xsl:if test="$cod_unidade = cod_unidade">
					  	<xsl:attribute name="selected">selected</xsl:attribute>
					  </xsl:if>
			   	  	  <xsl:value-of select="nome" />
			   	  	</xsl:element>
			   	  </xsl:for-each>    	  
				</xsl:element> 
	    	</div>
	      </td></tr>
	    </table>	
	    <br />
	</xsl:if>

    <xsl:choose>
      <xsl:when test="count(records/record/obras) = 0">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>
        <xsl:variable name="varalias" select="records/record/geral/record/alias"/>
        <table cellspacing="2" cellpadding="3" align="center" width="100%">
          <tr class="CabecResul">
            <td><table width="100%" cellspacing="0" cellpadding="0" border="0">
                <tbody>
                  <tr>
                    <td width="25%" align="left"/>
                    <td width="25%" align="right"/>
                    <td width="25%" align="left"/>
                    <td width="25%" align="right"/>
                  </tr>
                </tbody>
              </table></td>
          </tr>
          <tr class="MioloResul">
            <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
                <tr class="resul_tit">
                  <td><table align="center" width="100%" cellspacing="0" cellpadding="4" >
                      <tr class="CabecResul" align="left">
                        <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                            <tr class="CabecResul">
                              <td width="60"><label message="tipo"></label></td>
                              <td width="600"><label message="descricao"></label></td>
                              <td width="110" align="right" ><label message="titulos"></label></td>
                              <td width="100" align="right" ><label message="exemplares"></label></td>
                            </tr>
                          </table></td>
                      </tr>
                      <tr class="TrResul">
                        <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                            <xsl:for-each select="records/record/obras/record/group">
                              <tr class="ResulImpar">
                                <xsl:if test="position() mod 2 = 0">
                                  <xsl:attribute name="class">ResulPar</xsl:attribute>
                                </xsl:if>
                                <td width="60">
                                    <a class="LinksLista" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]={@tipo}/TIPO', 'vbibltit0', 'Resp', true, onCarregadoBusca)"><xsl:value-of select="@tipo"/></a>
                                </td>
                                <td width="550" align="left"><xsl:value-of select='record/descricao'/></td>
                                <td width="110" align="right"><xsl:value-of select='format-number( sum(record/tot), "###.##0")'/></td>
                                <td width="110" align="right"><xsl:value-of select='format-number( sum(record/tot_exemp), "###.##0")'/></td>
                              </tr>
                            </xsl:for-each>
                          </table></td>
                      </tr>
                    </table></td>
                </tr>
              </table></td>
          </tr>
          <tr class="RodapeResul">
            <td><table width="100%" cellspacing="0" cellpadding="0" border="0">
                <tbody>
                  <tr>
					<td width="100%">
					  <table cellpadding="4" cellspacing="0" border="0" width="99%">
                      	<tr>
                          <td width="60"/>
                          <td width="550" align="right" ><b><label message="total"></label>: </b></td>
                          <td width="110" align="right" ><xsl:value-of select="format-number( sum(records/record/obras/record/group/record/tot), '###.##0')"/> </td>
                          <td width="110" align="right" ><xsl:value-of select="format-number( sum(records/record/obras/record/group/record/tot_exemp), '###.##0')"/><xsl:text> </xsl:text></td>
                        </tr>
                      </table>
					</td>
                  </tr>
                </tbody>
              </table></td>
          </tr>
        </table>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
</xsl:stylesheet>
