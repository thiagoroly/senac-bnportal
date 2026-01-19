<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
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

	<xsl:variable name="dir_doc" select="records/record/geral/record/dir_doc" />
    <xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
    <xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl" />
    <xsl:variable name="dir_js"  select="records/record/geral/record/dir_js"  />
    <xsl:variable name="dir_css" select="records/record/geral/record/dir_css" />

    <xsl:variable name="varalias" select="records/record/geral/record/alias"/>
    <xsl:variable name="varurl_pag_ant" select="records/record/geral/record/url_pag_ant" />
    <xsl:variable name="varurl_pag_pro" select="records/record/geral/record/url_pag_pro" />
    <xsl:variable name="varurl_pag_pri" select="records/record/geral/record/url_pag_pri" />
    <xsl:variable name="varurl_pag_ult" select="records/record/geral/record/url_pag_ult" />
	<xsl:variable name="varexp" select="records/record/geral/record/exp" />
	<xsl:variable name="now" select="records/record/geral/record/data" />
	
  
    <xsl:choose>
      <xsl:when test="count(records/record/obras) = 0">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>
			<div class="tdTabin" >Lista de todas as obras que estão emprestadas, e ainda não foram devolvidas.<br /><br />
				 Legenda: <img align="absmiddle" title="Renovação Obra" border="0" src="{$dir_img}refRenovacao.gif" /> Efetua a renovação da obra<br /><br />
			</div>
        <table cellspacing="2" cellpadding="3" align="center" width="100%">
          <tr class="CabecResul">
            <td ><!--INICIAO DA PAGINACAO//-->
              <table cellpadding="0" cellspacing="0" border="0" width="100%">
                <tr>
                  <xsl:for-each select="records/record/geral/record">
                    <td width="20%" align="left"> Página <xsl:value-of select="format-number(pagina_atual, '#.###')"/> de <xsl:value-of select="format-number(pagina_ultima, '#.###')"/></td>
                    <td width="60%" align="center"><xsl:value-of select="total_respostas"/> empréstimo(s) em aberto</td>
                    <td width="20%" align="right"><table cellpadding="0" cellspacing="0" border="0" width="100%">
                        <tr>
                          <td align="right"><xsl:if test="pagina_atual &gt; 1">
                              <div class="bordaButton">
                                <input type="button" value="Anterior" class="button" onMouseOut="this.className='button'" onMouseOver="this.className='buttonHover'" onClick="ctygNextPag('{$varurl_pag_ant}', 'vbiblemp0', 'Resp')" />
                              </div>
                            </xsl:if>
                          </td>
                          <td align="right"><xsl:if test="pagina_atual &lt; pagina_ultima">
                              <div class="bordaButton">
                                <input type="button" value="Próxima" class="button" onMouseOut="this.className='button'" onMouseOver="this.className='buttonHover'" onClick="ctygNextPag('{$varurl_pag_pro}', 'vbiblemp0', 'Resp')" />
                              </div>
                            </xsl:if>
                          </td>
                        </tr>
                      </table></td>
                  </xsl:for-each>
                </tr>
              </table>
              <!--FINAL DA PAGINACAO//-->
            </td>
          </tr>
          <tr class="MioloResul">
            <td>
				<table cellpadding="3" cellspacing="0" border="0" width="100%">
                <tr class="CabecResul" height="20" align="left">
                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                      <tr>
                        <td width="100">Dt. Empréstimo</td>
                        <td width="100">Dt. Devolução</td>
                        <td width="110">Qtd. Renovações</td>
                        <td >Descrição da Obra</td>
                        <td width="20"></td>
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
                          <td valign="top" align="left" class="LinksLista" width="100"><xsl:value-of select="dt_emp"/></td>
                          <td valign="top" align="left" class="LinksLista" width="100"><xsl:value-of select="dt_dev"/></td>
                          <td valign="top" align="left" class="LinksLista" width="110"><xsl:value-of select="qta_rnv"/></td>
                          <td valign="top" align="left" class="LinksLista" ><xsl:value-of select="descricao"/></td>
                          <td align="right" class="LinksLista" >
	                       	<xsl:choose>
                          	  <xsl:when test="dt_ren = $now">
								<input type="image" hspace="3" title="Obra Renovada" border="0" src="{$dir_img}refRenovacao.gif" onClick="alert('Esta obra já foi renovada hoje!')" />                          	  
                          	  </xsl:when>
                          	  <xsl:otherwise>
								<input type="image" hspace="3" title="Renovar Obra" border="0" src="{$dir_img}refRenovacao.gif" onClick="ctygNextPag( '?acao=renova&amp;cod_emp={cod_emp}&amp;alias={$varalias}', 'vbiblemp0', 'Resp')" />                          	  
                          	  </xsl:otherwise>
                          	</xsl:choose>                          
						  </td>
                        </tr>
                      </xsl:for-each>
                    </table></td>
                </tr>
              </table>
			</td>
          </tr>
          <tr class="RodapeResul">
            <td><!--INICIAO DA PAGINACAO//-->
              <table cellpadding="0" cellspacing="0" border="0" width="100%">
                <tr>
                  <xsl:for-each select="records/record/geral/record">
                    <td align="left" width="25%"><xsl:if test="pagina_atual &gt; 1">
                        <div class="bordaButton">
                          <input type="button" value="Anterior" class="button" onMouseOut="this.className='button'" onMouseOver="this.className='buttonHover'" onClick="ctygNextPag('{$varurl_pag_ant}', 'vbiblemp0', 'Resp')" />
                        </div>
                      </xsl:if>
                    </td>
                    <td align="right" width="25%"><xsl:if test="pagina_atual &gt; 1">
                        <div class="bordaButton">
                          <input type="button" value="Primeira" class="button" onMouseOut="this.className='button'" onMouseOver="this.className='buttonHover'" onClick="ctygNextPag('{$varurl_pag_pri}', 'vbiblemp0', 'Resp')" />
                        </div>
                      </xsl:if>
                    </td>
                    <td align="left" width="25%"><xsl:if test="pagina_atual &lt; pagina_ultima">
                        <div class="bordaButton">
                          <input type="button" value="Última" class="button" onMouseOut="this.className='button'" onMouseOver="this.className='buttonHover'" onClick="ctygNextPag('{$varurl_pag_ult}', 'vbiblemp0', 'Resp')" />
                        </div>
                      </xsl:if>
                    </td>
                    <td align="right" width="25%"><xsl:if test="pagina_atual &lt; pagina_ultima">
                        <div class="bordaButton">
                          <input type="button" value="Próxima" class="button" onMouseOut="this.className='button'" onMouseOver="this.className='buttonHover'" onClick="ctygNextPag('{$varurl_pag_pro}', 'vbiblemp0', 'Resp')" />
                        </div>
                      </xsl:if>
                    </td>
                  </xsl:for-each>
                </tr>
              </table>
              <!--FINAL DA PAGINACAO//-->
            </td>
          </tr>
        </table>
      </xsl:otherwise>
    </xsl:choose>
    <br />

  </xsl:template>
</xsl:stylesheet>
