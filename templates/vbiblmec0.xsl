<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:include href="paginacao.xsl"/>
	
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
    <xsl:variable name="varalias" select="records/record/geral/record/alias" />
    <xsl:variable name="varurl_pag_ant" select="records/record/geral/record/url_pag_ant" />
    <xsl:variable name="varurl_pag_pro" select="records/record/geral/record/url_pag_pro" />
    <xsl:variable name="varurl_pag_pri" select="records/record/geral/record/url_pag_pri" />
    <xsl:variable name="varurl_pag_ult" select="records/record/geral/record/url_pag_ult" />
    <xsl:variable name="varexp" select="records/record/geral/record/exp" />
	
	<!-- Novo modelo de paginacao.xsl //-->
	<xsl:variable name="params">'vbiblmec0', 'Resp'</xsl:variable>
		
	<xsl:variable name="paginacao">
		<xsl:call-template name="paginacao">
		    <xsl:with-param name="geral" select="records/record/geral/record"/>
			<xsl:with-param name="params" select="$params"/>
		</xsl:call-template>
	</xsl:variable>
	<!-- Novo modelo de paginacao.xsl //-->
	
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
            <td><table cellpadding="0" cellspacing="0" border="0" width="100%">
                <tr class="MioloResul">
                  <td><table cellpadding="4" cellspacing="1" border="0" width="100%">
                  	  <!-- Cabeçalho -->
					  <tr class="ResulPar">
                        <td colspan="2" align="center" class="Destaque">Disciplina</td>
                      </tr>
                      <tr class="ResulPar">
                        <!--rowspan="2"--> <td align="center" class="Destaque">Per</td>
                        <!--rowspan="2"--> <td align="center" class="Destaque">Título/Edição/Autor</td>
                        <!--<td colspan="3" align="center" class="Destaque">Tipo:</td>
                        <td colspan="3" align="center" class="Destaque">Nº de Exemplares:</td>-->
                      </tr>
                      <!--<tr class="ResulPar">
                        <td align="center" class="Destaque">Livro</td>
                        <td align="center" class="Destaque">Periód.</td>
                        <td align="center" class="Destaque">Outro</td>
                        <td align="center" class="Destaque">Neces.</td>
                        <td align="center" class="Destaque">Exist.</td>
                        <td align="center" class="Destaque">Adqui.</td>
                      </tr>-->
                      <!-- Cabeçalho -->
                      <!-- Lista -->
                      <xsl:for-each select="records/record/obras/record/group">
                          <tr class="ResulImpar">
                            <td colspan="8"><xsl:value-of select="@nome_disciplina" /></td>
                          </tr>
                        <xsl:for-each select="record">
	                        <tr class="ResulPar">
	                          <td nowrap="nowrap"><xsl:value-of select="periodo" /> SEM.</td>
	                          <td><xsl:value-of select="artigo" /><xsl:text> </xsl:text><xsl:value-of select="titulo" /><xsl:text>. </xsl:text><xsl:value-of select="edicao" /><xsl:text> </xsl:text><xsl:value-of select="nome_autor" /></td>
	                          <!--<td align="center"><xsl:choose>
	                              <xsl:when test="tipo = 'LIV'">
	                                <xsl:text> X </xsl:text>
	                              </xsl:when>
	                              <xsl:otherwise>
	                                <xsl:text> - </xsl:text>
	                              </xsl:otherwise>
	                            </xsl:choose>
	                          </td>
	                          <td align="center"> - </td>
	                          <td align="center"><xsl:choose>
	                              <xsl:when test="tipo != 'LIV'">
	                                <xsl:text> X </xsl:text>
	                              </xsl:when>
	                              <xsl:otherwise>
	                                <xsl:text> - </xsl:text>
	                              </xsl:otherwise>
	                            </xsl:choose>
	                          </td>
	                          <td align="right"><xsl:value-of select="qtd_mec" /></td>
	                          <td align="right"><xsl:value-of select="qtd_exi" /></td>
	                          <td align="right"><xsl:choose>
	                              <xsl:when test="qtd_exi &lt; qtd_mec">
	                                <xsl:value-of select="qtd_mec - qtd_exi" />
	                              </xsl:when>
	                              <xsl:otherwise>
	                                0
	                              </xsl:otherwise>
	                            </xsl:choose>
	                          </td>-->
	                        </tr>
	                  	</xsl:for-each>
                      </xsl:for-each>
                      <!-- Lista -->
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
  </xsl:template>
</xsl:stylesheet>