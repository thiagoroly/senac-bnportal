<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.1" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"> 
  <xsl:include href="erro.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>

<!--  
  <xsl:template match="exp">
   <xsl:text> | </xsl:text> <a class="LinksLista" href="javascript:void(0)" id="linkLinkConsulta" onclick="makeLinkConsulta();"><label message="linkDaBusca"></label></a>
  </xsl:template>
-->  
  
  <xsl:template match="/" mode="consultaSimples">
  	<xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
    <xsl:variable name="varbusca_avancada" select="records/record/geral/record/busca_avancada" />
    <!--<xsl:variable name="varexp" select="records/record/geral/record/exp" />-->	
	
	<div id="tabsetnav" class="cty-navset">
		<xsl:if test="$varbusca_avancada = 1">
      		<xsl:attribute name="style">display:none</xsl:attribute>
      	</xsl:if>
		<ul class="cty-nav" style="display:none">
			<li class="selected" title="" onclick="selectTabSetNav(this)">
				<a title="Busque todas as obras do nosso acervo" href="javascript:void(0)">
					<em><label message="todos"></label></em>
				</a>
			</li>
			<li class="" title="" onclick="selectTabSetNav(this)">
				<a title="Busque todos os livros de nosso acervo" href="javascript:void(0)">
					<em>Livros</em>
				</a>
			</li>
			<li class="" title="" onclick="selectTabSetNav(this)">
				<a title="Busque todos os DVD's de nosso acervo" href="javascript:void(0)">
					<em>DVD's</em>
				</a>
			</li>
			<li class="" title="" onclick="selectTabSetNav(this)">
				<a title="Busque todos os CD's de nosso acervo" href="javascript:void(0)">
					<em>CD's</em>
				</a>
			</li>
			<li class="" title="" onclick="selectTabSetNav(this)">
				<a title="Busque todos os artigos de nosso acervo" href="javascript:void(0)">
					<em>Artigos</em>
				</a>
			</li>
			<li class="" title="" onclick="selectTabSetNav(this)">
				<a title="Busque todos os documentos de nosso acervo" href="javascript:void(0)">
					<em>Documentos</em>
				</a>
			</li>
		</ul>
		<div class="cty-content" style="">
			  <table cellpadding="5" cellspacing="0" border="0" widht="100%">
				<tr>
			      <td class="td_tabin" colspan="3"><!--autocomplete="off"-->
			      	<input type="text" id="expressao" name="exp" class="Edit" style="width:447px;" value=""/>
					<div id="update" class="dropDownList" style="display:none;"></div>
				  </td>
				</tr>
				<tr>
				  <td valign="bottom" style="width:295px;">
				  	<a href="#xsl=ajuda" class="LinksLista"><span message="ajuda"><img src="{$dir_img}refAjuda.gif" style="border:0px; margin-right:2px;" align="absmiddle"/></span><label message="ajuda"></label> </a>
					 | <a href="javascript:void(0)" class="LinksLista" onclick="cty.consulta.buscaAvancada()" > <label message="buscaAvancada"></label> </a> |<input type="checkbox" id="capasS" class="buscaCapas" onclick="cty.consulta.checkBuscaCapas(this)" value="1" style="vertical-align:middle; margin:4px; !margin:0px;"/> <label for="capasS" class="td_tabin"><label message="capas"></label> </label>
					<!--<xsl:apply-templates select="records/record/geral/record/exp"/>-->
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
			  <!--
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
			  -->
		</div>

	</div>
  </xsl:template>
  
  <xsl:template match="/" mode="consulta">
  	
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
   <!--<xsl:variable name="varexp" select="records/record/geral/record/exp" />-->
   
   <xsl:choose>
      <!-- Se ocorrer erro faça -->
      <xsl:when test="records/record/geral/record/erro != ''">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <!-- Se não ocorrer erro faça -->
      <xsl:otherwise>
		<!-- Conteudo da pagina -->
		<form method="GET" name="consulta" id="consulta" onSubmit="cty.consulta.montaExpressao(); return false;">
    		<!-- Busca Simples -->
			<div id="buscaSimples">
    			<xsl:apply-templates select="." mode="consultaSimples"/>
			</div>
			<!-- Busca Simples -->
    		
			<!-- Busca Avancada -->
		      <table id="camposBuscaAvancada" width="100%" border="0" align="center" cellpadding="2" cellspacing="0" style="">
		      	<xsl:if test="$varbusca_avancada = 0">
		      		<xsl:attribute name="style">display:none</xsl:attribute>
		      	</xsl:if>
		        <tbody id="tbConsulta">
		        <xsl:if test="$varbusca_avancada = 0">
				  <tr>		        	
					<td colspan="3" align="center" nowrap="nowrap">
					<a href="#xsl=ajuda" class="LinksLista"><span message="ajuda"><img src="{$dir_img}refAjuda.gif" style="border:0px; margin-right:2px;" align="absmiddle"/></span><label message="ajuda"></label> </a>
					 | <a href="javascript:void(0)" class="LinksLista" onclick="cty.consulta.buscaSimples()" > <label message="buscaSimples"></label></a> |<input type="checkbox" id="capasC" class="buscaCapas" onclick="cty.consulta.checkBuscaCapas(this)" value="1" style="vertical-align:middle; margin:4px; !margin:0px;"/> <label for="capasC" class="td_tabin"><label message="capas"></label> </label>
				  </td>
				  </tr>
				 </xsl:if>
		          <tr>
		            <td align="right" class="td_tabin" colspan="3"><xsl:text> </xsl:text></td>
		          </tr>		        	
		          <tr>
		            <td align="right" class="td_tabin"><span id="campo1" class="Combo"><label message="material"></label></span> </td>
		            <td colspan="2" align="left" >
		              <div id="optionTipo">
		              <xsl:element name="select">
				  	  	<xsl:attribute name="class">Select</xsl:attribute>
				  	  	<xsl:attribute name="id">campoBusca1</xsl:attribute>
						<xsl:element name="option">
							<xsl:attribute name="value"></xsl:attribute>
							<xsl:attribute name="selected">selected</xsl:attribute>
							<xsl:attribute name="message">todos</xsl:attribute>							   	  	  	
				   	  	</xsl:element>
				   	  	<xsl:for-each select="records/record/listas/record/tipos/record">
				   	  	  <xsl:element name="option">
				   	  	  	<xsl:attribute name="value"><xsl:value-of select="tipo" /></xsl:attribute>
				   	  	  	<xsl:value-of select="descricao" />
				   	  	  </xsl:element>
				   	  	</xsl:for-each>    	  
					  </xsl:element>	
					  </div>
		            </td>
		          </tr>
				  <tr>
		            <td align="right" class="td_tabin"><span class="Combo"><label message="unidade"></label></span> </td>
		            <td colspan="2" align="left" ><div style="float:left" id="optionUnidade">
		              <xsl:element name="select">
				  	  	<xsl:attribute name="class">Select</xsl:attribute>
				  	  	<xsl:attribute name="id">cod_unidade</xsl:attribute>
						<xsl:element name="option">
							<xsl:attribute name="value"></xsl:attribute>
							<xsl:attribute name="selected">selected</xsl:attribute>
							<xsl:attribute name="message">todas</xsl:attribute>							   	  	  	
				   	  	</xsl:element>
				   	  	<xsl:for-each select="records/record/listas/record/unidades/record">
				   	  	  <xsl:element name="option">
				   	  	  	<xsl:attribute name="value"><xsl:value-of select="nome_unidade" /></xsl:attribute>
				   	  	  	<xsl:value-of select="nome_unidade" />
				   	  	  </xsl:element>
				   	  	</xsl:for-each>    	  
					  </xsl:element>	            	
					</div>
		            </td>
		          </tr>
				  <tr>
		            <td align="right" class="td_tabin"><span class="Combo"><label message="idioma"></label></span> </td>
		            <td colspan="2" align="left" ><div style="float:left" id="optionIdioma">
		              <xsl:element name="select">
				  	  	<xsl:attribute name="class">Select</xsl:attribute>
				  	  	<xsl:attribute name="id">cod_idioma</xsl:attribute>
						<xsl:element name="option">
							<xsl:attribute name="value"></xsl:attribute>
							<xsl:attribute name="selected">selected</xsl:attribute>
							<xsl:attribute name="message">todas</xsl:attribute>							   	  	  	
				   	  	</xsl:element>
				   	  	<xsl:for-each select="records/record/listas/record/idiomas/record">
				   	  	  <xsl:element name="option">
				   	  	  	<xsl:attribute name="value"><xsl:value-of select="sigla" /></xsl:attribute>
				   	  	  	<xsl:value-of select="nome" />
				   	  	  </xsl:element>
				   	  	</xsl:for-each>    	  
					  </xsl:element>	            	
					</div>
		            </td>
		          </tr>
				  <tr>
		            <td align="right" class="td_tabin"><span class="Combo"><label message="tematico"></label></span> </td>
		            <td colspan="2" align="left" ><div style="float:left" id="optionTematico">
		              <xsl:element name="select">
				  	  	<xsl:attribute name="class">Select</xsl:attribute>
				  	  	<xsl:attribute name="id">cod_acon</xsl:attribute>
						<xsl:element name="option">
							<xsl:attribute name="value"></xsl:attribute>
							<xsl:attribute name="selected">selected</xsl:attribute>
							<xsl:attribute name="message">todas</xsl:attribute>							   	  	  	
				   	  	</xsl:element>
				   	  	<xsl:for-each select="records/record/listas/record/areas/record">
				   	  	  <xsl:element name="option">
				   	  	  	<xsl:attribute name="value"><xsl:value-of select="sigla" /></xsl:attribute>
				   	  	  	<xsl:value-of select="nome" />
				   	  	  </xsl:element>
				   	  	</xsl:for-each>    	  
					  </xsl:element>	            	
					</div>
		            </td>
		          </tr>
		          <tr>
		            <td align="right" class="td_tabin" colspan="3"><xsl:text> </xsl:text></td>
		          </tr>
		          <tr>
		            <td width="35%" align="right" class="td_tabin" nowrap="nowrap">
		            	<span id="campo2" class="Combo" message="msg2" onclick="mudaCampoBusca('campo2', 2);"><label message="autor"></label></span><span class="ComboSeta" message="msg2" onclick="mudaCampoBusca('campo2', 2);">.</span> 
					</td>
		            <td width="30%"><input type="text" id="campoBusca2" class="Edit" />
		            </td>
		            <td width="35%" align="left" nowrap="nowrap">
		            	<span id="op2" class="Combo" message="msg3" onclick="mudaOperador('op2', 2);"><label message="e"></label></span><span class="ComboSeta" message="msg3" onclick="mudaOperador('op2', 2);">.</span> 
					</td>
		          </tr>
		          <tr>
		            <td align="right" class="td_tabin" nowrap="nowrap">
		            	<span id="campo3" class="Combo" message="msg2" onclick="mudaCampoBusca('campo3', 3);"><label message="titulo"></label></span><span class="ComboSeta" message="msg2" onclick="mudaCampoBusca('campo3', 3);">.</span> 
					</td>
		            <td><input type="text" id="campoBusca3" class="Edit" />
		            </td>
		            <td align="left" nowrap="nowrap">
		            	<span id="op3" class="Combo" message="msg3" onclick="mudaOperador('op3', 3);"><label message="e"></label></span><span class="ComboSeta" message="msg3" onclick="mudaOperador('op3', 3);">.</span> 
					</td>
		          </tr>
		          <tr>
		            <td align="right" class="td_tabin" nowrap="nowrap">
		            	<span id="campo4" class="Combo" message="msg2" onclick="mudaCampoBusca('campo4', 4);"><label message="editor"></label></span><span class="ComboSeta" message="msg2" onclick="mudaCampoBusca('campo4', 4);">.</span> 
					</td>
		            <td><input type="text" id="campoBusca4" class="Edit" />
		            </td>
		            <td align="left" nowrap="nowrap">
		            	<span id="op4" class="Combo" message="msg3" onclick="mudaOperador('op4', 4);"><label message="e"></label></span><span class="ComboSeta" message="msg3" onclick="mudaOperador('op4', 4);">.</span> 
					</td>
		          </tr>
		          <tr>
		            <td align="right" class="td_tabin" nowrap="nowrap">
		            	<span id="campo5" class="Combo" message="msg2" onclick="mudaCampoBusca('campo5', 5);"><label message="assunto"></label></span><span class="ComboSeta" message="msg2" onclick="mudaCampoBusca('campo5', 5);">.</span> 
					</td>
		            <td><input type="text" id="campoBusca5" class="Edit" />
		            </td>
		            <td align="left" nowrap="nowrap">
		            	<span id="op5" class="Combo" message="msg3" onclick="mudaOperador('op5', 5);"><label message="e"></label></span><span class="ComboSeta" message="msg3" onclick="mudaOperador('op5', 5);">.</span> 
					</td>
		          </tr>
		          <tr>
		            <td align="right" class="td_tabin" nowrap="nowrap">
		            	<span id="campo6" class="Combo" message="msg2" onclick="mudaCampoBusca('campo6', 6);"><label message="expressao"></label></span><span class="ComboSeta" message="msg2" onclick="mudaCampoBusca('campo6', 6);">.</span> 
					</td>
		            <td><input type="text" id="campoBusca6" class="Edit" value=""/>
		            </td>
		            <td align="left" id="ultimoComboOperador1" nowrap="nowrap">
		            	<span class="AddCampoBusca" message="msg1" onclick="addCampoBusca();"><xsl:text>.</xsl:text></span> 
					</td>
		          </tr>
		        </tbody>
		      </table>
		      <table id="botoesBuscaAvancada" cellpadding="3" cellspacing="0" border="0" align="center" width="100%">
		      	<xsl:if test="$varbusca_avancada = 0">
		      		<xsl:attribute name="style">display:none</xsl:attribute>
		      	</xsl:if>
		        <tr>
		          <td colspan="3"><xsl:text> </xsl:text></td>
		        </tr>
		        <tr>
		          <td align="right" width="40%" nowrap="nowrap">
					<xsl:if test="$varbusca_avancada != 0">
					 <a href="#xsl=ajuda" class="LinksLista"><span message="ajuda"><img src="{$dir_img}refAjuda.gif" style="border:0px; " align="absmiddle"/></span> <label message="ajuda"></label> </a>
					</xsl:if>
				  </td>
		          <td align="right" width="10%"><div class="bordaButton">
		          	<input type="submit" message="consultar" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" />
		            </div></td>
		          <td width="10%"><div class="bordaButton">
		              <input type="reset" message="limpar" class="button" onclick="limparCamposBusca();" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" />
		            </div></td>
					<td width="40%"></td>
		        </tr>
		      </table>
		</form>	    
	    <!-- Conteudo da pagina -->
	    
	  </xsl:otherwise>
	</xsl:choose>
  </xsl:template>
  	
  <xsl:template match="/">
  	<xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
	
  	<table width="100%" border="0" cellpadding="0" cellspacing="0" align="center">
	  <tr>
		<td>
		  <img src="{$dir_img}homeBiblio1.jpg" hspace="20" align="right" width="150"/>
		</td>
		<td align="center">
		  <xsl:apply-templates select="." mode="consulta"/>
		</td>
	  </tr>
	</table>
  </xsl:template>
  
</xsl:stylesheet>
