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
    <xsl:variable name="varcod_unidade" select="records/record/geral/record/cod_unidade" />
    <xsl:variable name="varcod_per" select="records/record/geral/record/cod_per" />
	<xsl:variable name="varlogado" select="records/record/geral/record/logado" />
	<xsl:variable name="varlogin_instituicao" select="records/record/geral/record/login_instituicao" />
	
	<!-- Novo modelo de paginacao.xsl //-->
	<xsl:variable name="params">'vbiblcol0', 'Resp', true, onCarregadoColecao</xsl:variable>
		
	<xsl:variable name="paginacao">
		<xsl:call-template name="paginacao">
		    <xsl:with-param name="geral" select="records/record/geral/record"/>
			<xsl:with-param name="params" select="$params"/>
		</xsl:call-template>
	</xsl:variable>
	<!-- Novo modelo de paginacao.xsl //-->

	<input type="hidden" id="cod_unidade" value="{$varcod_unidade}" />
	<input type="hidden" id="cod_per" value="{$varcod_per}" />
	<table align="center" cellpadding="0" cellspacing="0" border="0">
      <tr style="margin-bottom:2px">
      	<td class="td_tabin" style="padding-bottom: 5px;padding-right: 5px;">
    	  <label message="unidade"></label>:<xsl:text> </xsl:text>
        </td>
        <td style="padding-bottom: 5px;">
        	<xsl:text> </xsl:text>
    	  <div id="optionUnidades">
    	    <select name="cbunidade" id="cbunidade" class="Select">
    		  <option value="" message="carregando"></option>
    	    </select>
    	  </div>
        </td>
		<td align="right">
			<a class="LinksLista" style="padding:2px 2px 5px 2px;margin-left:5px;" href="javascript:void(0)" id="linkLinkConsulta" onclick="makeLinkConsultaCol();"><label message="linkDaBusca"></label></a>
		</td>
	  </tr>
	  <tr>
	  	<td colspan="3">
	  		<div style="display:none;text-align:left;" id="divLinkConsulta">
                <table cellpadding="3" cellspacing="0" border="0">
                    <tr>
                        <td>
                            <input type="text" id="linkConsulta" class="Edit" style="margin:3px;width:270px;"/>
                        </td>
                        <td colspan="2">
                            <div class="bordaButton">
                                <input type="button" message="fechar" id="linkConsultaButton" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" onclick="closeLinkConsultaCol()"/>
                            </div>
                        </td>
                    </tr>
                </table>
        	</div>
	  	</td>
	  </tr>
    </table>	
    <br />  
    
	<xsl:choose>
      <xsl:when test="count(records/record/obras) = 0">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>
        <xsl:variable name="vartit_per" select="records/record/obras/record/tit_per" />
  	    
	    <xsl:if test="$vartit_per != ''">
	      <font class="Expressao"> <xsl:value-of select="$vartit_per"></xsl:value-of></font><br /><br /> 
	    </xsl:if>
	    <table cellspacing="2" cellpadding="3" align="center" width="100%">
	      <!--
	=====================================================
	Paginacao - Inicio
	=====================================================
	// -->
	      <tr class="CabecResul">
	        <td>
	        	<!-- Novo modelo de paginacao.xsl //-->
				<xsl:copy-of select="$paginacao" />
              	<!-- Novo modelo de paginacao.xsl //-->
	        </td>
	      </tr>
	      <!--
	=====================================================
	Paginacao - Fim
	=====================================================
	// -->
	      <tr class="MioloResul">
	        <td>
				<table cellpadding="3" cellspacing="0" border="0" width="100%">
	            <tr class="CabecResul" height="20" align="left">
	              <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
	                  <tr class="CabecResul">
	                  	<td align="left" style="width:65px" ></td>
	                    <td align="left" style="width:30px" ></td>
	                    <td align="left" style="width:40px"><label message="vol"></label></td>
						<td align="left" style="width:70px"><label message="anoFasc"></label></td>
						<td align="left" style="width:70px"><label message="edicao"></label></td>
	                    <td align="left" style="width:60px"><label message="numero"></label></td>
	                    <td align="left" style="width:70px"><label message="dataFasc"></label></td>
						<td align="left" style="width:100px"><label message="suplemento"></label></td>
	                    <td align="left" ><label message="tituloDoFasciculo"></label></td>
	                  </tr>
	                </table></td>
	            </tr>
	            <tr class="TrResul">
	              <td colspan="5"><table cellpadding="4" cellspacing="0" border="0" width="100%">
	                  <xsl:for-each select="records/record/obras/record">
	                    <tr class="ResulImpar">
	                      <xsl:if test="position() mod 2 = 0">
	                        <xsl:attribute name="class">ResulPar</xsl:attribute>
	                      </xsl:if>
						  <td align="left" style="width:65px">
						  	
							<!-- Reserva -->
							<input type="image" style="vertical-align:middle; margin-right:4px" message="adicionarSolicitacaoReserva" border="0" src="{$dir_img}refReservarPeq1.gif" onClick="ctygNextPag( '?acao=solicitacao_adiciona&amp;cod_item=0&amp;cod_acervo={codigo}&amp;sisrec=2&amp;alias={$varalias}', 'solicitacao', 'Resp', true, onCarregadoSolicitacao)">
								<xsl:if test="count(reservas/record) > 0">
									<xsl:attribute name="src"><xsl:value-of select="$dir_img"/>refCancelarReservaPeq1.gif</xsl:attribute>
									<xsl:attribute name="message">cancelarReserva</xsl:attribute>
									<xsl:attribute name="onclick">ctygNextPag( '?acao=reserva_cancela&amp;cod_reserva=<xsl:value-of select="reservas/record/cod_reserva"/>&amp;alias=<xsl:value-of select="$varalias"/>', 'vbiblusu1', 'Resp')</xsl:attribute>
								</xsl:if>
								<xsl:if test="$varlogado = 'False'">
									<xsl:choose>
										<xsl:when test="(string-length($varlogin_instituicao) > 0)">
											<xsl:attribute name="onclick">parent.location.href = '<xsl:value-of select ="$varlogin_instituicao"/>'</xsl:attribute>
										</xsl:when>
										<xsl:otherwise>
											<xsl:attribute name="onclick">ctygNextPag('', 'login', 'Resp', false, onCarregadoLogin.bind(this, 'col|<xsl:value-of select="cod_per"/>'))</xsl:attribute>
										</xsl:otherwise>										
									</xsl:choose>
								</xsl:if>								
							</input>
							<!-- Reserva -->
							
							<!-- Disponibilidade -->
							<input type="image" style="vertical-align:middle; margin-right:4px" message="disponibilidade" border="0" src="{$dir_img}refDisponibilidade.gif" onClick="verificaDisponibilidadeFasc({codigo}, '{$varalias}', 'popup{sequencial}')"/>
							<!-- Disponibilidade -->
							
							<!-- Anexos de Imagens -->
							<xsl:if test="count(anexos/record) != 0">
		                     <input type="image" style="vertical-align:middle;" message="visualizarImagens" border="0" src="{$dir_img}refFotoPeq.gif" onClick="ctygNextPag( '?acao=anexo&amp;cod_acervo={codigo}&amp;alias={$varalias}', 'vbiblane0', 'Resp', true, onCarregadoImagens)" />
                            </xsl:if>
							<!-- Anexos de Imagens -->
							
							<!-- Anexos de Documentos -->
                            <xsl:if test="count(documentos/record) != 0">
                              <input type="image" style="vertical-align:middle; margin: 4px 4px 0 0;" message="visualizarDocumentos" align="absmiddle" border="0" src="{$dir_img}refClips.gif" onClick="myLightbox.popup('?acao=anexo&amp;cod_acervo={codigo}&amp;documento=1&amp;alias={$varalias}', 'vbibldoc0', 'popup', 320, 270, onCarregadoLocalizacao)" />
                            </xsl:if>
							<!-- Anexos de Documentos -->
							
							<!-- Links -->
                            <xsl:if test="count(links/record) != 0">
                              <input type="image" style="vertical-align:middle; margin: 4px 4px 0 0;" message="visualizarLinks" align="absmiddle" border="0" src="{$dir_img}refLink.gif" onClick="myLightbox.popup('?acao=links&amp;cod_acervo={codigo}&amp;alias={$varalias}', 'vbibllnk0', 'popup', 320, 270, onCarregadoLocalizacao)" />
                            </xsl:if>
							<!-- Links -->
							
						  </td>
	                      <td align="right" width="30"><xsl:value-of select="sequencial"/>) </td>
	                      <td align="left" class="LinksLista" style="width:40px"><xsl:value-of select="volume"/></td>
						  <td align="left" class="LinksLista" style="width:70px"><xsl:value-of select="ano"/></td>
						  <td align="left" class="LinksLista" style="width:70px"><xsl:value-of select="edicao"/></td>
	                      <td align="left" class="LinksLista" style="width:60px"><xsl:value-of select="numero"/></td>
	                      <td align="left" class="LinksLista" style="width:70px"><xsl:value-of select="data"/></td>
						  <td align="left" class="LinksLista" style="width:100px"><xsl:value-of select="suplemento"/></td>
	                      <td align="left" class="LinksLista" ><xsl:value-of select="titulo"/></td>
	                    </tr>
		                  <tr class="ResulImpar">
		                    <xsl:if test="position() mod 2 = 0">
		                      <xsl:attribute name="class">ResulPar</xsl:attribute>
		                    </xsl:if>
		                    <td colspan="2" style="padding:0px;"/>
							<td colspan="7" style="padding:0px;">
							  <h6 id="popup{sequencial}" style="clear:both; width:100%;display:none">
								
								  <br />
								  <table cellpadding="0" cellspacing="0" border="0" width="90%" align="center">
								 	<tr align="left">
									  <td>
									  </td>
									</tr>
								  </table>
								                              
						      </h6>
                          	</td>
						  </tr>           
	                  </xsl:for-each>
	                </table></td>
	            </tr>
	          </table>
			  </td>
	      </tr>
	      <!--
	=====================================================
	Paginacao - Inicio
	=====================================================
	// -->
	      <tr class="RodapeResul">
	        <td>
	        	<!-- Novo modelo de paginacao.xsl //-->
				<xsl:copy-of select="$paginacao" />
              	<!-- Novo modelo de paginacao.xsl //-->
	        </td>
	      </tr>
	      <!--
	=====================================================
	Paginacao - Fim
	=====================================================
	// -->      
	    </table>
	  </xsl:otherwise>
	</xsl:choose>
  </xsl:template>
</xsl:stylesheet>
