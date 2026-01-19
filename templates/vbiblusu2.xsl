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

    <xsl:variable name="dir_doc" select="records/record/geral/record/dir_doc" />
    <xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
    <xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl" />
    <xsl:variable name="dir_js" select="records/record/geral/record/dir_js" />
    <xsl:variable name="dir_css" select="records/record/geral/record/dir_css" />
    
    <xsl:variable name="varalias" select="records/record/geral/record/alias" />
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
        <xsl:for-each select="records/record/obras/record">
          <table cellspacing="2" cellpadding="3" align="center" width="100%">
            <tr class="CabecResul">
              <td><!--INICIAO DA PAGINACAO//-->
                <table cellpadding="0" cellspacing="2" border="0" width="100%">
                  <tr class="CabecResul" style="font-weight:normal;">
                    <td width="50%" align="left"><label message="dadosDoUsuario"></label>: <font class="Destaque"><xsl:value-of select="nome"/></font></td>
                    <td width="50%" align="right"><label message="matricula"></label>: <font class="Destaque"><xsl:value-of select="matricula"/></font></td>
                  </tr>
				  <tr class="CabecResul" style="font-weight:normal;">
                    <td width="50%" align="left">
                      <xsl:choose>
                    	<xsl:when test="situacao = 'Suspenso'">
                    		<label message="situacao"></label>: <font class="Destaque" style="color:red"><xsl:value-of select="situacao"/> </font>
	                    	<label message="ate"></label> <font class="Destaque" style="color:red"><xsl:value-of select="dt_susp_fim"/> </font>
	                    </xsl:when>
	                    <xsl:otherwise>
	                       	<label message="situacao"></label>: <font class="Destaque"><xsl:value-of select="situacao"/></font>
	                    </xsl:otherwise>
	                  </xsl:choose>
                    </td>
                    <td width="50%" align="right"></td>
                  </tr>                  
                </table>
                <!--FINAL DA PAGINACAO//-->
              </td>
            </tr>
          </table>
          
          <!-- Lista de Emprestimos em Aberto -->
          <br />
          <table cellspacing="2" cellpadding="3" align="center" width="100%">
            <tr class="CabecResul">
              <td><!--INICIAO DA PAGINACAO//-->
                <table cellpadding="0" cellspacing="0" border="0" width="100%">
                  <tr style="font-weight:normal;">
                    <td width="100%" align="left"><font class="Destaque"><xsl:value-of select="count(emprestimos/record)"/><xsl:text> </xsl:text> <label message="emprestimosEmAberto"></label></font></td>
                  </tr>
                </table>
                <!--FINAL DA PAGINACAO//-->
              </td>
            </tr>
            <tr class="MioloResul">
              <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
                  <tr class="DescrResul" height="20" align="left">
                    <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                        <tr class="DescrResul">
                          <td width="100"><label message="dtEmprestimo"></label></td>
                          <td width="100"><label message="dtDevolucao"></label></td>
                          <td width="110"><label message="qtdRenovacoes"></label></td>
                          <td ><label message="descricaoDaObra"></label></td>
                          <td width="20"></td>
                        </tr>
                      </table></td>
                  </tr>
                  <tr class="TrResul">
                    <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                        <xsl:for-each select="emprestimos/record">
                          <tr class="ResulImpar">
                            <xsl:if test="position() mod 2 = 0">
                              <xsl:attribute name="class">ResulPar</xsl:attribute>
                            </xsl:if>
                            <td valign="top" align="left" class="LinksLista" width="100"><xsl:value-of select="dt_inicio"/></td>
                            <td valign="top" align="left" class="LinksLista" width="100"><xsl:value-of select="dt_previsao"/></td>
                            <td valign="top" align="left" class="LinksLista" width="110"><xsl:value-of select="qta_rnv"/></td>
                            <td valign="top" align="left" class="LinksLista" ><xsl:value-of select="descricao"/></td>
                            <td align="right" class="LinksLista" >
                                  <input type="image" hspace="3" message="renovarObra" border="0" src="{$dir_img}refRenovacao.gif" onClick="ctygNextPag( '?acao=renova&amp;cod_emp={cod_emp}&amp;alias={$varalias}', 'vbiblusu2', 'Resp')" />
                            </td>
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
          <!-- Lista de Emprestimos em Aberto -->
          
		  <!-- Lista de Obras Reservadas -->
          <br />
          <table cellspacing="2" cellpadding="3" align="center" width="100%">
            <tr class="CabecResul">
              <td><!--INICIAO DA PAGINACAO//-->
                <table cellpadding="0" cellspacing="0" border="0" width="100%">
                  <tr style="font-weight:normal;">
                    <td width="100%" align="left"><font class="Destaque"><xsl:value-of select="count(reservas/record)"/><xsl:text> </xsl:text> <label message="obrasReservadas"></label></font></td>
                  </tr>
                </table>
                <!--FINAL DA PAGINACAO//-->
              </td>
            </tr>
            <tr class="MioloResul">
              <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
                  <tr class="CabecResul" height="20" align="left">
                    <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                        <tr class="CabecResul">
                          <td width="100"><label message="dtReserva"></label></td>
                          <td width="90"><label message="posicaoFila"></label></td>
                          <td ><label message="descricaoDaObra"></label></td>
                          <td width="20"></td>
                        </tr>
                      </table></td>
                  </tr>
                  <tr class="TrResul">
                    <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                        <xsl:for-each select="reservas/record">
                          <tr class="ResulImpar">
                            <xsl:if test="position() mod 2 = 0">
                              <xsl:attribute name="class">ResulPar</xsl:attribute>
                            </xsl:if>
                            <td valign="top" align="left" class="LinksLista" width="100"><xsl:value-of select="dt_reserva"/></td>
                            <td valign="top" align="left" class="LinksLista" width="90"><xsl:value-of select="posicao"/></td>
                            <td valign="top" align="left" class="LinksLista" ><xsl:value-of select="descricao"/></td>
                            <td align="right" class="LinksLista" >
                            	<input type="image" hspace="3" message="cancelarReserva" border="0" src="{$dir_img}refCancelar.gif" onClick="ctygNextPag( '?acao=reserva_cancela&amp;cod_reserva={cod_reserva}&amp;alias={$varalias}', 'vbiblusu2', 'Resp')" />
                            </td>                            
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
          <!-- Lista de Obras Reservadas -->
          
		  <!-- Lista de Obras em Espera -->
          <br />
          <table cellspacing="2" cellpadding="3" align="center" width="100%">
            <tr class="CabecResul">
              <td><!--INICIAO DA PAGINACAO//-->
                <table cellpadding="0" cellspacing="0" border="0" width="100%">
                  <tr style="font-weight:normal;">
                    <td width="100%" align="left"><font class="Destaque"><xsl:value-of select="count(esperas/record)"/><xsl:text> </xsl:text> <label message="obrasEmEspera"></label></font></td>
                  </tr>
                </table>
                <!--FINAL DA PAGINACAO//-->
              </td>
            </tr>
            <tr class="MioloResul">
              <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
                  <tr class="CabecResul" height="20" align="left">
                    <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                        <tr class="CabecResul">
                          <td width="100"><label message="dtLimite"></label></td>
                          <td ><label message="descricaoDaObra"></label></td>
                          <td width="20"></td>
                        </tr>
                      </table></td>
                  </tr>
                  <tr class="TrResul">
                    <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                        <xsl:for-each select="esperas/record">
                          <tr class="ResulImpar">
                            <xsl:if test="position() mod 2 = 0">
                              <xsl:attribute name="class">ResulPar</xsl:attribute>
                            </xsl:if>
                            <td valign="top" align="left" class="LinksLista" width="100"><xsl:value-of select="data_limite"/></td>
                            <td valign="top" align="left" class="LinksLista" ><xsl:value-of select="descricao"/></td>
                            <td align="right" class="LinksLista" >
                              <input type="image" hspace="3" message="cancelarEspera" border="0" src="{$dir_img}refCancelar.gif" onClick="ctygNextPag( '?acao=espera_cancela&amp;cod_espera={cod_espera}&amp;alias={$varalias}', 'vbiblusu2', 'Resp')" />
                            </td>
                          </tr>
                        </xsl:for-each>
                      </table></td>
                  </tr>
                </table></td>
            </tr>
            <tr class="RodapeResul">
              <td><xsl:text>  </xsl:text></td>
            </tr>
          </table>
          <!-- Lista de Obras em Espera -->
          
          <!-- Lista de Multas Pendentes -->
          <br />
          <table cellspacing="2" cellpadding="3" align="center" width="100%">
            <tr class="CabecResul">
              <td><!--INICIAO DA PAGINACAO//-->
                <table cellpadding="0" cellspacing="0" border="0" width="100%">
                  <tr style="font-weight:normal;">
                    <td width="100%" align="left"><font class="Destaque"><xsl:value-of select="count(multas/record)"/><xsl:text> </xsl:text> <label message="multasPendentes"></label></font></td>
                  </tr>
                </table>
                <!--FINAL DA PAGINACAO//-->
              </td>
            </tr>
            <tr class="MioloResul">
              <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
                  <tr class="CabecResul" height="20" align="left">
                    <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                        <tr class="CabecResul">
                          <td width="100"><label message="dtEmprestimo"></label></td>
                          <td width="160"><label message="dtDevolucaoPrevista"></label></td>
                          <td width="170"><label message="dtDevolucaoEfetivada"></label></td>
                          <td width="110"><label message="valorMulta"></label></td>                          
                          <td ><label message="descricaoDaObra"></label></td>
                        </tr>
                      </table></td>
                  </tr>
                  <tr class="TrResul">
                    <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                        <xsl:for-each select="multas/record">
                          <tr class="ResulImpar">
                            <xsl:if test="position() mod 2 = 0">
                              <xsl:attribute name="class">ResulPar</xsl:attribute>
                            </xsl:if>
                            <td valign="top" align="left" class="LinksLista" width="100"><xsl:value-of select="dt_inicio"/></td>
                            <td valign="top" align="left" class="LinksLista" width="160"><xsl:value-of select="dt_previsao"/></td>
                            <td valign="top" align="left" class="LinksLista" width="170"><xsl:value-of select="dt_final"/></td>
                            <td valign="top" align="left" class="LinksLista" width="110"><label message="simboloMoeda"></label><xsl:text> </xsl:text> <xsl:value-of select="format-number(multa, '#.##0,00')"/></td>                            
                            <td valign="top" align="left" class="LinksLista" ><xsl:value-of select="descricao"/></td>
                          </tr>
                        </xsl:for-each>
                      </table></td>
                  </tr>
                </table></td>
            </tr>
            <tr class="RodapeResul">
              <td align="left"><font class="Destaque"><label message="totalMulta"></label>: </font> <label message="simboloMoeda"></label><xsl:text> </xsl:text> <xsl:value-of select="format-number(sum(multas/record/multa), '#.##0,00')"/></td>
            </tr>
          </table>
          <!-- Lista de Multas Pendentes -->  
          
          
        </xsl:for-each>
      </xsl:otherwise>
    </xsl:choose>
    <br />
  </xsl:template>
</xsl:stylesheet>
