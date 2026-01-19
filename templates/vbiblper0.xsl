<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:include href="paginacao.xsl"/>
  <xsl:include href="filtro_letras.xsl"/>

  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  
  <xsl:template match="/" mode="consultaAvancada">
  	<xsl:variable name="varalias" select="records/record/geral/record/alias" />
	<xsl:variable name="varbusca_avancada" select="records/record/geral/record/busca_avancada" />
	<xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
	
	<xsl:variable name="varexp" select="records/record/geral/record/exp" />
	<xsl:variable name="varexp_ass_per" select="records/record/geral/record/exp_ass_per" />
	<xsl:variable name="varexp_ass_fas" select="records/record/geral/record/exp_ass_fas" />
	<xsl:variable name="vartipo" select="records/record/geral/record/tipo" />
	<xsl:variable name="vartipo_ass_per" select="records/record/geral/record/tipo_ass_per" />
	<xsl:variable name="vartipo_ass_fas" select="records/record/geral/record/tipo_ass_fas" />	
	<xsl:variable name="varcod_curso" select="records/record/geral/record/cod_curso" />
	<xsl:variable name="varcod_unidade" select="records/record/geral/record/cod_unidade" />
	  	
	
      <table cellpadding="2" cellspacing="0" border="0" align="center" >
      	<xsl:if test="$varbusca_avancada = 0">
		  <tr>		        	
			<td colspan="3" align="center" nowrap="nowrap">
				<a href="javascript:void(0)" class="LinksLista" onclick="buscaPerSimples()" > <label message="buscaSimples"></label></a>
		    </td>
		  </tr>
		</xsl:if>
        <tr>
          <td align="right"><label message="tituloDoPeriodico"></label>: </td>
          <td><select class="Select" id="tipo" style="width:100px">
              <option value="C" message="queContenham"></option>
              <option value="I" message="iniciadosPor">
              	<xsl:if test="$vartipo != 'C' or string-length($vartipo) = 0"><xsl:attribute name="selected">selected</xsl:attribute></xsl:if>
			  </option>
            </select>
          </td>
          <td><input type="text" class="Edit" id="exp" value="{$varexp}"/>
          </td>
          <td rowspan="3"><div class="bordaButton">
              <input type="submit" message="listar" class="button" onMouseOut="this.className='button'" onMouseOver="this.className='buttonHover'" />
            </div></td>
        </tr>
		<tr id="filtro_assper">
          <td align="right"><label message="assuntoDePeriodico"></label>: </td>
          <td>
            <select style="width:100px" class="Select" id="tipo_ass_per">
              <option value="C" message="queContenham"></option>
              <option value="I" message="iniciadosPor">
              	<xsl:if test="$vartipo_ass_per != 'C' or string-length($vartipo_ass_per) = 0"><xsl:attribute name="selected">selected</xsl:attribute></xsl:if>
			  </option>
            </select>
          </td>
          <td><input type="text" class="Edit" id="exp_ass_per" value="{$varexp_ass_per}"/>
          </td>
        </tr>
		<tr id="filtro_assfas">
          <td align="right"><label message="assuntoDeFasciculo"></label>: </td>
          <td>
            <select style="width:100px" class="Select" id="tipo_ass_fas">
              <option value="C" message="queContenham"></option>
              <option value="I" message="iniciadosPor">
              	<xsl:if test="$vartipo_ass_fas != 'C' or string-length($vartipo_ass_fas) = 0"><xsl:attribute name="selected">selected</xsl:attribute></xsl:if>
			  </option>
            </select>
          </td>
          <td><input type="text" class="Edit" id="exp_ass_fas" value="{$varexp_ass_fas}"/>
          </td>
        </tr>		
		<tr id="filtro_uni">
          <td align="right"><label message="unidade"></label>: </td>
          <td colspan="3">
          	<xsl:element name="select">
  				<xsl:attribute name="class">Select</xsl:attribute>
			  	<xsl:attribute name="id">cod_unidade</xsl:attribute>
			  	<xsl:element name="option">
	    			  <xsl:attribute name="value">0</xsl:attribute>
					  <xsl:attribute name="message">todas</xsl:attribute>
	  				</xsl:element>
	  				<xsl:for-each select="records/record/listas/record/unidades/record">
	  				  <xsl:element name="option">
	  				  	<xsl:if test="cod_unidade = $varcod_unidade">
	  				  		<xsl:attribute name="selected">selected</xsl:attribute>
	  				  	</xsl:if>
	  	  				<xsl:attribute name="value"><xsl:value-of select="cod_unidade" /></xsl:attribute>
	  	  				<xsl:value-of select="nome_unidade" />
	  				  </xsl:element>
	  				</xsl:for-each>    	  
			  </xsl:element>
          </td>
        </tr>		
		<tr id="filtro_cur">
          <td align="right"><label message="curso"></label>: </td>
          <td colspan="3">
          	<xsl:element name="select">
  				<xsl:attribute name="class">Select</xsl:attribute>
			  	<xsl:attribute name="id">cod_curso</xsl:attribute>
			  	<xsl:element name="option">
	    			  <xsl:attribute name="value">0</xsl:attribute>
					  <xsl:attribute name="message">todos</xsl:attribute>
	  				</xsl:element>
	  				<xsl:for-each select="records/record/listas/record/cursos/record">
	  				  <xsl:element name="option">
	  				  	<xsl:if test="cod_curso = $varcod_curso">
	  				  		<xsl:attribute name="selected">selected</xsl:attribute>
	  				  	</xsl:if>
	  	  				<xsl:attribute name="value"><xsl:value-of select="cod_curso" /></xsl:attribute>
	  	  				<xsl:value-of select="descricao" />
	  				  </xsl:element>
	  				</xsl:for-each>    	  
			  </xsl:element>
          </td>
        </tr>	
      </table>
    
  </xsl:template>
  
  <xsl:template match="/" mode="consultaSimples">
  	<xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
    <xsl:variable name="varbusca_avancada" select="records/record/geral/record/busca_avancada" />
    <xsl:variable name="varexp" select="records/record/geral/record/exp" />
	
	<div id="tabsetnav" class="cty-navset">
		<xsl:if test="$varbusca_avancada = 1">
      		<xsl:attribute name="style">display:none</xsl:attribute>
      	</xsl:if>
		<div class="cty-content" style="">
			  <table cellpadding="5" cellspacing="0" border="0" widht="100%">
				<tr>
			      <td class="td_tabin" colspan="3"><!--autocomplete="off"-->
			      	<input type="text" id="expressao" name="exp" class="Edit" style="width:447px;" value="{$varexp}"/>
					<div id="update" class="dropDownList" style="display:none;"></div>
				  </td>
				</tr>
				<tr>
				  <td valign="bottom" width="62%">
				  	<a href="javascript:ctygNextPag('', 'ajuda', 'Resp')" class="LinksLista"><span message="ajuda"><img src="{$dir_img}refAjuda.gif" style="border:0px; margin-right:2px;" align="absmiddle"/></span><label message="ajuda"></label> </a>
					 | <a href="javascript:void(0)" class="LinksLista" onclick="buscaPerAvancada()" > <label message="buscaAvancada"></label> </a>
				  </td>
				  <td align="right">
				  	<div class="bordaButton">
			          <input type="submit" message="consultar" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" />
			        </div>
			  	  </td>
				  <td align="right">
			      	<div class="bordaButton">
			          <input type="reset" message="limpar" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" onclick="$('expressao').focus();" />
			        </div>
				  </td>
			    </tr>
			  </table>
			  <div style="display:block;"> 
				<div style="display:none;text-align:left;" id="divLinkConsulta">
	                <table cellpadding="3" cellspacing="0" border="0">
	                    <tr>
	                        <td>
	                            <input type="text" id="linkConsulta" class="Edit" style="margin:3px;width:365px"/>
	                        </td>
	                        <td colspan="2">
	                            <div class="bordaButton">
	                                <input type="button" message="fechar" id="linkConsultaButton" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" onclick="closeLinkConsulta()"/>
	                            </div>
	                        </td>
	                    </tr>
	                </table>
	        	</div>
			  </div>
		</div>

	</div>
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
	<xsl:variable name="varbusca_avancada" select="records/record/geral/record/busca_avancada" />
	
	<!-- Novo modelo de paginacao.xsl //-->
	<xsl:variable name="params">'vbiblper0', 'Resp', true, onCarregadoPeriodico</xsl:variable>
		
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
		    <xsl:with-param name="url">?acao=busca_per&amp;alias=<xsl:value-of select="$varalias"/></xsl:with-param>
			<xsl:with-param name="params" select="$params"/>
		</xsl:call-template>
    </xsl:variable>
	<!-- Novo modelo de filtro_letras.xsl //-->	
	
    <!--
=====================================================
Busca por Letra - Inicio
=====================================================
// -->

	<!-- Consulta -->
	<form method="get" name="consulta" onsubmit="ctygNextPag('?acao=busca_per&amp;alias={$varalias}'+montaParamPer(), 'vbiblper0', 'Resp', true, onCarregadoPeriodico); return false;">
		<div id="consultaSimples">			
			<xsl:apply-templates select="." mode="consultaSimples"/>
		</div>
		<div id="consultaAvancada" style="display:none">
			<xsl:if test="$varbusca_avancada = 1">
	      		<xsl:attribute name="style">display:</xsl:attribute>
	      	</xsl:if>
			<xsl:apply-templates select="." mode="consultaAvancada"/>
		</div>
	</form>
	<!-- Consulta -->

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
            <td >
            	<!-- Novo modelo de paginacao.xsl //-->
				<xsl:copy-of select="$paginacao" />
              	<!-- Novo modelo de paginacao.xsl //-->
            </td>
          </tr>
          <tr class="MioloResul">
            <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
                <tr class="CabecResul" height="20" align="left">
                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                      <tr class="CabecResul">
                      	<td width="10" ></td>
                        <td width="30" ></td>
                        <td><label message="titulo"></label></td>
						<xsl:if test="sum(records/record/obras/record/unidades/record/qta_col) != 0">
                        	<td align="right"><label message="totalFasc"></label></td>
						</xsl:if>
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
						  <td width="45">
						  	<!-- Dados Completos -->
							<input type="image" align="absmiddle" message="dadosCompletos" border="0" src="{$dir_img}refDadosCompletos.gif" onclick="ctygNextPag('?acao=lista&amp;view=vbiblper1&amp;codigo={codigo}&amp;sv=vbiblperlnk0:links:dt_inc;vbibltitidi0:idiomas:dt_inc;vbibltitass0:assuntos:posicao,dt_inc;vbibltitedi0:editores:dt_inc&amp;alias={$varalias}', 'vbiblper1', 'Resp', true)" style="margin-right:3px;"/>
							<!-- Dados Completos -->
						  	<!-- Links -->
                            <xsl:if test="count(links/record) > 0">
                              <input type="image" message="visualizarLinks" align="absmiddle" border="0" src="{$dir_img}refLink.gif" onClick="myLightbox.popup('?acao=links&amp;cod_acervo={codigo}&amp;alias={$varalias}', 'vbibllnk0', 'popup', 320, 270, onCarregadoLocalizacao)">
                              	<xsl:if test="count(links/record) = 1">
                              	  <xsl:attribute name="onclick">window.open('<xsl:value-of select="links/record/url"/>','_blank')</xsl:attribute>
                              	</xsl:if>
                              </input>
                            </xsl:if>
							<!-- Links -->
						  </td>
                          <td width="30" align="right"><xsl:value-of select="sequencial"/>) </td>
                          <td>
                          	<a class="LinksLista" href="javascript:ctygNextPag('?acao=busca_col&amp;cod_per={codigo}&amp;alias={$varalias}&amp;order=ano_col_ord desc,num_ord desc,edc_ord desc,data_ord desc,ano_ord desc,vol_ord desc,codigo desc', 'vbiblcol0', 'Resp', true, onCarregadoColecao)">
                          	  <xsl:if test="exemplares = 0">
                          	    <xsl:choose>
                          	   	  <xsl:when test="count(links/record) = 1">
                          	        <xsl:attribute name="onclick">window.open('<xsl:value-of select="links/record/url"/>','_blank')</xsl:attribute>
                                    <xsl:attribute name="href">javascript:void(0)</xsl:attribute>		
                          	   	  </xsl:when>
                          	   	  <xsl:when test="count(links/record) > 1">
                          	   	  	<xsl:attribute name="onclick">myLightbox.popup('?acao=links&amp;cod_acervo=<xsl:value-of select="codigo"/>&amp;alias=<xsl:value-of select="$varalias"/>', 'vbibllnk0', 'popup', 320, 270, cty.popup.onLoad)</xsl:attribute>
                                    <xsl:attribute name="href">javascript:void(0)</xsl:attribute>
                          	   	  </xsl:when>
                          	    </xsl:choose>
                              </xsl:if> 
                          	  <xsl:value-of select="titulo"/> 
                          	</a>
						  </td>
							<xsl:if test="sum(unidades/record/qta_col) != 0">
                          		<td align="right" class="LinksLista" ><xsl:value-of select="format-number(sum(unidades/record/qta_col), '###.###')"/></td>
							</xsl:if>
                        </tr>
                        
                        <xsl:if test="count(unidades/record) > '0'">                        
		                  <tr class="ResulImpar">
		                    <xsl:if test="position() mod 2 = 0">
		                      <xsl:attribute name="class">ResulPar</xsl:attribute>
		                    </xsl:if>
		                    <td />
							<td>
							  <h6>
							    <xsl:for-each select="unidades/record">
							    	
								  <span message="exemplaresExistentes"><img border="0" src="{$dir_img}refDisponivel.gif" align="absmiddle" /></span><b>
									<a class="LinksLista" href="javascript:ctygNextPag('?acao=busca_col&amp;cod_per={codigo}&amp;cod_unidade={cod_unidade}&amp;alias={$varalias}', 'vbiblcol0', 'Resp', true, onCarregadoColecao)"><xsl:text> </xsl:text><xsl:value-of select="sigla_unidade"></xsl:value-of>: </a></b> 
									<xsl:value-of select="qta_col"></xsl:value-of> <label message="fasciculos"></label><br />							  	  
							  	  </xsl:for-each>
	                        	</h6>
                          	</td><td />
						  </tr>           
                        </xsl:if>     
                                     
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
