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
    <xsl:variable name="dir_js"  select="records/record/geral/record/dir_js"  />
    <xsl:variable name="dir_css" select="records/record/geral/record/dir_css" />

    <xsl:variable name="varalias" select="records/record/geral/record/alias" />
    <xsl:variable name="varurl_pag_ant" select="records/record/geral/record/url_pag_ant" />
    <xsl:variable name="varurl_pag_pro" select="records/record/geral/record/url_pag_pro" />
    <xsl:variable name="varurl_pag_pri" select="records/record/geral/record/url_pag_pri" />
    <xsl:variable name="varurl_pag_ult" select="records/record/geral/record/url_pag_ult" />
    <xsl:variable name="varexp" select="records/record/geral/record/exp" />
	<br/>
    <form method="get" name="consulta" onsubmit="myLightbox.popup('?acao=lista&amp;alias={$varalias}&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord'+montaParam(this), 'vbiblass1', 'popup', 550, 320, onCarregadoPopup); return false;">
      <table cellpadding="2" cellspacing="0" border="0" align="center" >
        <tr>
          <td>Listar Assuntos </td>
          <td><select style="width:100px" class="Select" id="tipo">
              <option value="C">Que contenham:</option>
              <option value="I" selected="selected">Iniciados por:</option>
            </select>
          </td>
          <td><input type="text" class="Edit" id="exp" value="{$varexp}" />
          </td>
          <td><div class="bordaButton">
              <input type="submit" value="Listar" class="button" onMouseOut="this.className='button'" onMouseOver="this.className='buttonHover'" />
            </div></td>
        </tr>
      </table>
    </form>

    <xsl:variable name="busca_letra">
    <!--
=====================================================
Busca por Letra - Inicio
=====================================================
// -->
    <table align="center" >
      <tr colspan="4">
        <td></td>
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=A&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">A</a> </td>
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=B&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">B</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=C&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">C</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=D&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">D</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=E&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">E</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=F&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">F</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=G&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">G</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=H&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">H</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=I&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">I</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=J&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">J</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=K&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">K</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=L&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">L</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=M&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">M</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=N&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">N</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=O&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">O</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=P&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">P</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=Q&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">Q</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=R&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">R</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=S&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">S</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=T&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">T</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=U&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">U</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=V&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">V</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=X&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">X</a> </td>	
          <td><a class="LinkBuscaLetra" href="javascript:  myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;exp=Z&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">Z</a> </td>		  
        <td><a class="LinkBuscaLetra" href="javascript: myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)"> - Todos</a></td>
      </tr>
    </table>
    <!--
=====================================================
Busca por Letra - Fim
=====================================================
// -->
    </xsl:variable>
    <!-- Busca por Letra -->
    <xsl:copy-of select="$busca_letra" />
    <!-- Busca por Letra -->
    <br />
    <xsl:choose>
      <xsl:when test="count(records/record/obras) = 0">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>
        <table cellspacing="2" cellpadding="3" align="center" width="90%">
          <tr class="CabecResul" >
            <td ><!--INICIAO DA PAGINACAO//-->
              <table cellpadding="0" cellspacing="0" border="0" width="100%">
                <tr>
                  <xsl:for-each select="records/record/geral/record">
                    <td width="20%" align="left" nowrap="nowrap"> Página <xsl:value-of select="format-number(pagina_atual, '#.###')"/> de <xsl:value-of select="format-number(pagina_ultima, '#.###')"/></td>
                    <td width="60%" align="center" nowrap="nowrap">Encontrados <xsl:value-of select="total_respostas"/></td>
                    <td width="20%" align="right" nowrap="nowrap"><table cellpadding="0" cellspacing="0" border="0" width="100%">
                        <tr>
                          <td align="right" nowrap="nowrap" style="padding-right:10px"><xsl:if test="pagina_atual &gt; 1">
                               <a class="LinksLista" href="javascript:myLightbox.popup('{$varurl_pag_ant}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)"><img src="{$dir_img}SetaAnt.gif" border="0"/> Anterior </a>
                            </xsl:if>
                          </td>
                          <td align="right" nowrap="nowrap"><xsl:if test="pagina_atual &lt; pagina_ultima">
                              <a class="LinksLista" href="javascript:myLightbox.popup('{$varurl_pag_pro}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">Próxima <img src="{$dir_img}SetaProx.gif" border="0"/></a>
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
            <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
                <tr class="CabecResul" height="20" align="left">
                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                      <tr>
                        <td width="30" ></td>
                        <td width="15"></td>
                        <td align="left">Assunto</td>
                        <td align="right" width="100">Classificação</td>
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
                          <td width="30" align="right"><xsl:value-of select="sequencial"/>)</td>
                          <td width="15"><xsl:if test="count(remissivas)>0">
                              <a class="LinksLista" href="javascript:abreFechaPasta({sequencial})"> <img src="{$dir_img}pastaFechada.gif" id="img{sequencial}" border="0" /> </a>
                            </xsl:if>
                          </td>
                          <td align="left"><a class="LinksLista" href="javascript:void(0);" onclick="$('campoBusca5').value = '{termo}'; myLightbox.end();"><xsl:value-of select="termo"/></a> </td>
                          <td align="right" class="LinksLista" width="100"><xsl:value-of select="class"/> </td>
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
									  <td><a class="LinksLista" href="javascript:myLightbox.popup('?acao=lista&amp;view=vbiblass0&amp;sv=vbiblass01:remissivas:tipo_rel desc,class_ord&amp;cod_ass={cod_remissiva}&amp;alias={$varalias}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)"><xsl:value-of select="nome"/></a></td>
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
              </table></td>
          </tr>
          <tr class="RodapeResul">
            <td><!--INICIAO DA PAGINACAO//-->
              <table cellpadding="0" cellspacing="0" border="0" width="100%">
                <tr>
                  <xsl:for-each select="records/record/geral/record">
                    <td align="left" width="25%"><xsl:if test="pagina_atual &gt; 1">
                        <a class="LinksLista" href="javascript:myLightbox.popup('{$varurl_pag_ant}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)"><img src="{$dir_img}SetaAnt.gif" border="0"/> Anterior </a>
                      </xsl:if>
                    </td>
                    <td align="right" width="25%"><xsl:if test="pagina_atual &gt; 1">
                        <a class="LinksLista" href="javascript:myLightbox.popup('{$varurl_pag_pri}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)"><img src="{$dir_img}SetaPrim.gif" border="0"/> Primeira </a>
                      </xsl:if>
                    </td>
					<td><div style="width:10px"></div></td>
                    <td align="left" width="25%"><xsl:if test="pagina_atual &lt; pagina_ultima">
                        <a class="LinksLista" href="javascript:myLightbox.popup('{$varurl_pag_ult}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">Última <img src="{$dir_img}SetaUlt.gif" border="0"/></a>
                      </xsl:if>
                    </td>
                    <td align="right" width="25%"><xsl:if test="pagina_atual &lt; pagina_ultima">
                        <a class="LinksLista" href="javascript:myLightbox.popup('{$varurl_pag_pro}', 'vbiblass1', 'popup', 550, 320, onCarregadoPopup)">Próxima <img src="{$dir_img}SetaProx.gif" border="0"/></a>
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
    <!-- Busca por Letra -->
    <xsl:copy-of select="$busca_letra" />
    <!-- Busca por Letra -->
    <br />
    <table class="CabecResul" cellspacing="1" cellpadding="3" align="center">
      <tr class="CabecResul" align="left">
        <td colspan="3">Índice</td>
      </tr>
      <tr class="TrResul" align="left">
        <td width="33%"><img src="{$dir_img}rmUP.gif" hspace="3" title="Usado para" align="absmiddle"/>Usado para</td>
        <td width="33%"><img src="{$dir_img}rmTE.gif" hspace="3" title="Termo especifico" align="absmiddle"/>Termo específico</td>
        <td width="33%"><img src="{$dir_img}rmTR.gif" hspace="3" title="Termo relacionado" align="absmiddle"/>Termo relacionado</td>
      </tr>
      <tr class="TrResul" align="left">
        <td><img src="{$dir_img}rmUSE.gif" hspace="3" title="Use" align="absmiddle"/>Use</td>
        <td><img src="{$dir_img}rmTG.gif" hspace="3" title="Termo genérico" align="absmiddle"/>Termo genérico</td>
        <td><img src="{$dir_img}rmTO.gif" hspace="3" title="Termo oposto" align="absmiddle"/>Termo oposto</td>
      </tr>
    </table>
  </xsl:template>
</xsl:stylesheet>
