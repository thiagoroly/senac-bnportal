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
        
        <xsl:variable name="dir_doc" select="records/record/geral/record/dir_doc"/>
        <xsl:variable name="dir_img" select="records/record/geral/record/dir_img"/>
        <xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl"/>
        <xsl:variable name="dir_js" select="records/record/geral/record/dir_js"/>
        <xsl:variable name="dir_css" select="records/record/geral/record/dir_css"/>

        <xsl:variable name="varalias" select="records/record/geral/record/alias"/>
       
        <xsl:variable name="unidades" select="records/record/listas/record/unidades"/>
		<xsl:variable name="tipologradouros" select="records/record/listas/record/tipologradouros"/>
		<xsl:variable name="unidadesfederativas" select="records/record/listas/record/unidadesfederativas"/>
        
        <!--
        =====================================================
        Busca por Letra - Inicio
        =====================================================
        // -->
        
        
        <xsl:choose>
            <xsl:when test="count(records/record/obras) = 0">
                <xsl:apply-templates select="records/record/geral/record/erro"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:for-each select="records/record/obras/record">
                    <table cellspacing="2" cellpadding="3" align="center" width="100%">
                        <!--
                        =====================================================
                        Paginacao - Inicio
                        =====================================================
                        // -->
                        <tr class="CabecResul">
                            <td>
                                <!--INICIAO DA PAGINACAO//-->
                                <table cellpadding="0" cellspacing="0" border="0" width="100%">
                                    <tr class="CabecResul" style="font-weight:normal;">
                                        <td width="50%" align="left">
                                            <font class="Destaque">
                                                <label message="matricula"></label>:
                                            </font>
                                            <xsl:value-of select="matricula"/>
                                        </td>
                                    </tr>
                                </table>
                                <!--FINAL DA PAGINACAO//-->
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
                                    <tr class="TrResul">
                                        <td colspan="5">
                                            <table cellpadding="3" cellspacing="0" border="0" width="100%">
                                                
                                                <tr valign="top" width="1%">
                                                    
                                                    <td valign="top" width="100%">
                                                        <input type="hidden" id="cod_pessoa" value="{cod_pessoa}"/>
                                                        <table width="100%" border="0" cellspacing="0" cellpadding="3">
                                                            <tr>
                                                                <td align="right" valign="top" class="tdTabin">
                                                                    <font class="Destaque">
                                                                        <label message="nome"></label>:
                                                                    </font>
                                                                </td>
                                                                <td class="tdTabin" valign="top">
                                                                    <input type="text" class="EditForm" id="nome" size="50" value="{nome}" maxlength="250"/>
                                                                </td>
                                                            </tr>
                                                            
                                                            <tr>
                                                                <td align="right" class="tdTabin" valign="top" width="1%">
                                                                    <font class="Destaque">
                                                                        <label message="localizacao"></label>:
                                                                    </font>
                                                                </td>
                                                                <td class="tdTabin" valign="top">
                                                                    <xsl:variable name="cod_unidade" select="cod_unidade"/>
                                                                    <input type="text" class="EditForm" id="cod_unidade" value="{$unidades/record[cod_unidade=$cod_unidade]/nome_unidade}" size="50" disabled="disabled"/>
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="right" class="tdTabin" valign="top" colspan="2">
                                                                    <table border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                        <tr>
                                                                            <td valign="top" width="35%">
                                                                                <br/>
                                                                                <table id="borderFieldset" border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                    <tr>
                                                                                        <td id="cantoTopEsq"/>
                                                                                        <td id="cantoTop">
                                                                                            <a href="javascript:void(0)" class="LinksLista" id="labelBoder">
                                                                                                <label message="contato"></label>
                                                                                            </a>
                                                                                        </td>
                                                                                        <td id="cantoTopDir"/>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td id="cantoLeft"/>
                                                                                        <td>
                                                                                            <table border="0" cellpadding="3" cellspacing="0" width="100%">
                                                                                                <tr>
                                                                                                    <td class="td_tabin" align="right" width="70">
                                                                                                        <font class="Destaque">
                                                                                                            <label message="email"></label>:
                                                                                                        </font>
                                                                                                    </td>
                                                                                                    <td align="left">
                                                                                                        <input id="email" value="{email}" class="EditForm" type="text" size="25"/>
                                                                                                    </td>
                                                                                                </tr>
																								<tr>
                                                                                                    <td class="td_tabin" align="right" width="70" nowrap="nowrap" >
                                                                                                        <font class="Destaque">
                                                                                                            <label message="telComercial"></label>:
                                                                                                        </font>
                                                                                                    </td>
                                                                                                    <td align="left">
                                                                                                        <input id="ddd_comercial" value="{ddd_comercial}" class="EditForm" size="2" maxlength="12" type="text"/>
                                                                                                        <xsl:text>
                                                                                                        </xsl:text>
                                                                                                        <input id="telefone_comercial" value="{telefone_comercial}" class="EditForm" size="8" type="text"/>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td class="td_tabin" align="right">
                                                                                                        <font class="Destaque">
                                                                                                            <label message="faxComercial"></label>:
                                                                                                        </font>
                                                                                                    </td>
                                                                                                    <td align="left">
                                                                                                        <input id="ddd_fax" value="{ddd_fax}" class="EditForm" size="2" maxlength="12" type="text"/>
                                                                                                        <xsl:text>
                                                                                                        </xsl:text>
                                                                                                        <input id="fax" value="{fax}" class="EditForm" size="8" type="text"/>
                                                                                                    </td>
                                                                                                </tr>
                                                                                            </table>
                                                                                        </td><td id="cantoRight"/>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td id="cantoBottomEsq"/><td id="cantoBottom"/><td id="cantoBottomDir"/>
                                                                                    </tr>
                                                                                </table>
                                                                            </td>
                                                                            <td width="2%"/>
                                                                            <td width="60%"  valign="top">
                                                                                <br/>
                                                                                <table id="borderFieldset" border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                                    <tr>
                                                                                        <td id="cantoTopEsq"/>
                                                                                        <td id="cantoTop">
                                                                                            <a href="javascript:void(0)" class="LinksLista" id="labelBoder">
                                                                                                <label message="profissionais"></label>
                                                                                            </a>
                                                                                        </td>
                                                                                        <td id="cantoTopDir"/>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td id="cantoLeft"/>
                                                                                        <td>
                                                                                            <table border="0" cellpadding="3" cellspacing="0" width="100%">
                                                                                                <!--<tr>
                                                                                                    <td class="td_tabin" align="right" width="70">
                                                                                                        <font class="Destaque">
                                                                                                            PCC:
                                                                                                        </font>
                                                                                                    </td>
                                                                                                    <td align="left">
                                                                                                        <input id="pcc" value="{pcc}" class="EditForm" type="text" size="5" maxlength="5"/>
                                                                                                    </td>
                                                                                                </tr>-->
                                                                                                <tr>
                                                                                                    <td class="td_tabin" align="right" width="70">
                                                                                                        <font class="Destaque">
                                                                                                            <label message="profissao"></label>:
                                                                                                        </font>
                                                                                                    </td>
                                                                                                    <td align="left">
                                                                                                        <input id="profissao" value="{profissao}" class="EditForm" type="text" size="50" maxlength="250"/>
                                                                                                    </td>
                                                                                                </tr>
                                                                                                <tr>
                                                                                                    <td class="td_tabin" align="right" width="70">
                                                                                                        <font class="Destaque">
                                                                                                            <label message="cargo"></label>:
                                                                                                        </font>
                                                                                                    </td>
                                                                                                    <td align="left">
                                                                                                        <input id="cargo" value="{cargo}" class="EditForm" type="text" size="50" maxlength="250"/>
                                                                                                    </td>
                                                                                                </tr>
                                                                                            </table>
                                                                                        </td><td id="cantoRight"/>
                                                                                    </tr>
                                                                                    <tr>
                                                                                        <td id="cantoBottomEsq"/><td id="cantoBottom"/><td id="cantoBottomDir"/>
                                                                                    </tr>
                                                                                </table>
                                                                            </td>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                            
                                                            <tr class="ResulPar" colspan="2">
                                                                <td align="right" class="tdTabin" valign="top" colspan="2">
                                                                    <br/>
                                                                    <table id="borderFieldset" border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                        <tr>
                                                                            <td id="cantoTopEsq"/>
                                                                            <td id="cantoTop">
                                                                                <span href="javascript:void(0)" class="LinksLista" id="labelBoder">
                                                                                    <input type="image" src="{$dir_img}pastaFechada.gif" id="imgEndResDet" border="0" onclick="abreFechaPasta('EndResDet')"/>
                                                                                    <xsl:text>
                                                                                    </xsl:text>
                                                                                    <label for="imgEndResDet" class="Label" message="endResidencial">
                                                                                    </label>
                                                                                </span>
                                                                            </td>
                                                                            <td id="cantoTopDir"/>
                                                                        </tr>
                                                                        <tr>
                                                                            <td id="cantoLeft"/>
                                                                            <td>
                                                                                <div id="subEndResDet" style="display:none;">
                                                                                    <table border="0" cellpadding="3" cellspacing="0" width="100%">
                                                                                        <tr>
                                                                                            <td class="td_tabin" align="right" width="70">
                                                                                                <font class="Destaque">
                                                                                                    <label message="logradouro"></label>:
                                                                                                </font>
                                                                                            </td>
                                                                                            <td align="left">
																								<xsl:variable name="endres_cod_tplogradouro" select="endres_cod_tplogradouro"/>
                                                                                                <div id="optionTplRes" style="float:left;">
																								<xsl:element name="select">
																							  	  <xsl:attribute name="class">Select</xsl:attribute>
																							  	  <xsl:attribute name="id">endres_cod_tplogradouro</xsl:attribute>
																								  <xsl:attribute name="style">width:100px;</xsl:attribute>
																								  <xsl:element name="option">
																									<xsl:attribute name="value"></xsl:attribute>
																									<xsl:attribute name="selected">selected</xsl:attribute>
																							        ...
																								  </xsl:element>
																							   	  <xsl:for-each select="$tipologradouros/record">
																							   	  	<xsl:element name="option">
																							   	  	  <xsl:attribute name="value"><xsl:value-of select="cod_tplogradouro" /></xsl:attribute>
																									  <xsl:if test="cod_tplogradouro = $endres_cod_tplogradouro">
																									  	<xsl:attribute name="selected">selected</xsl:attribute>
																									  </xsl:if>
																							   	  	  <xsl:value-of select="tplogradouro" />
																							   	  	</xsl:element>
																							   	  </xsl:for-each>    	  
																								</xsl:element>
                                                                                                </div>
                                                                                                <xsl:text>
                                                                                                </xsl:text>
                                                                                                <input id="endres_logradouro" value="{endres_logradouro}" class="EditForm" type="text" size="50" maxlength="50"/>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td class="td_tabin" align="right" width="70">
                                                                                                <font class="Destaque">
                                                                                                    <label message="numero"></label>:
                                                                                                </font>
                                                                                            </td>
                                                                                            <td align="left">
                                                                                                <input id="endres_numero" value="{endres_numero}" class="EditForm" type="text" size="20" maxlength="20"/>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td class="td_tabin" align="right" width="70">
                                                                                                <font class="Destaque">
                                                                                                    <label message="complemento"></label>:
                                                                                                </font>
                                                                                            </td>
                                                                                            <td align="left">
                                                                                                <input id="endres_complemento" value="{endres_complemento}" class="EditForm" type="text" size="20" maxlength="20"/>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td class="td_tabin" align="right" width="70">
                                                                                                <font class="Destaque">
                                                                                                    <label message="bairro"></label>:
                                                                                                </font>
                                                                                            </td>
                                                                                            <td align="left">
                                                                                                <input id="endres_bairro" value="{endres_bairro}" class="EditForm" type="text" size="50" maxlength="50"/>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td class="td_tabin" align="right" width="70">
                                                                                                <font class="Destaque">
                                                                                                    <label message="cidade"></label>:
                                                                                                </font>
                                                                                            </td>
                                                                                            <td align="left">
                                                                                                <input id="endres_cidade" value="{endres_cidade}" class="EditForm" type="text" size="50" maxlength="50"/>
                                                                                                <xsl:text>
                                                                                                </xsl:text>
                                                                                                <font class="Destaque">
                                                                                                    <label message="uf"></label>:
                                                                                                </font>
																								<xsl:variable name="endres_estado" select="endres_estado"/>
                                                                                                <span id="option_ufRes" style="position:relative">
                                                                                                    <xsl:element name="select">
																								  	  <xsl:attribute name="class">Select</xsl:attribute>
																								  	  <xsl:attribute name="id">endres_estado</xsl:attribute>
																									  <xsl:attribute name="style">width:50px;</xsl:attribute>
																									  <xsl:element name="option">
																										<xsl:attribute name="value"></xsl:attribute>
																										<xsl:attribute name="selected">selected</xsl:attribute>
																								        ...
																									  </xsl:element>
																								   	  <xsl:for-each select="$unidadesfederativas/record">
																								   	  	<xsl:element name="option">
																								   	  	  <xsl:attribute name="value"><xsl:value-of select="sigla_uf" /></xsl:attribute>
																										  <xsl:if test="sigla_uf = $endres_estado">
																										  	<xsl:attribute name="selected">selected</xsl:attribute>
																										  </xsl:if>
																								   	  	  <xsl:value-of select="sigla_uf" />
																								   	  	</xsl:element>
																								   	  </xsl:for-each>    	  
																									</xsl:element>
                                                                                                </span>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td class="td_tabin" align="right" width="70">
                                                                                                <font class="Destaque">
                                                                                                    <label message="cep"></label>:
                                                                                                </font>
                                                                                            </td>
                                                                                            <td align="left">
                                                                                                <input id="endres_cep" value="{endres_cep}" class="EditForm" type="text" size="10" maxlength="10"/>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td class="td_tabin" align="right" width="70">
                                                                                                <font class="Destaque">
                                                                                                    <label message="pais"></label>:
                                                                                                </font>
                                                                                            </td>
                                                                                            <td align="left">
                                                                                                <input id="endres_pais" value="{endres_pais}" class="EditForm" type="text" size="20" maxlength="20"/>
                                                                                            </td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </div>
                                                                            </td><td id="cantoRight"/>
                                                                        </tr>
                                                                        <tr>
                                                                            <td id="cantoBottomEsq"/><td id="cantoBottom"/><td id="cantoBottomDir"/>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                            
                                                            <tr class="ResulPar" colspan="2">
                                                                <td align="right" class="tdTabin" valign="top" colspan="2">
                                                                    <br/>
                                                                    <table id="borderFieldset" border="0" cellpadding="0" cellspacing="0" width="100%">
                                                                        <tr>
                                                                            <td id="cantoTopEsq"/>
                                                                            <td id="cantoTop">
                                                                                <span href="javascript:void(0)" class="LinksLista" id="labelBoder">
                                                                                    <input type="image" src="{$dir_img}pastaFechada.gif" id="imgEndComDet" border="0" onclick="abreFechaPasta('EndComDet')"/>
                                                                                    <xsl:text>
                                                                                    </xsl:text>
                                                                                    <label for="imgEndComDet" class="Label" message="endComercial">
                                                                                    </label>
                                                                                </span>
                                                                            </td>
                                                                            <td id="cantoTopDir"/>
                                                                        </tr>
                                                                        <tr>
                                                                            <td id="cantoLeft"/>
                                                                            <td>
                                                                                <div id="subEndComDet" style="display:none;">
                                                                                    <table border="0" cellpadding="3" cellspacing="0" width="100%">
                                                                                        <tr>
                                                                                            <td class="td_tabin" align="right" width="70">
                                                                                                <font class="Destaque">
                                                                                                    <label message="logradouro"></label>:
                                                                                                </font>
                                                                                            </td>
                                                                                            <td align="left">
                                                                                                <xsl:variable name="endcom_cod_tplogradouro" select="endcom_cod_tplogradouro"/>
                                                                                                <div id="optionTplCom" style="float:left;">
																								<xsl:element name="select">
																							  	  <xsl:attribute name="class">Select</xsl:attribute>
																							  	  <xsl:attribute name="id">endcom_cod_tplogradouro</xsl:attribute>
																								  <xsl:attribute name="style">width:100px;</xsl:attribute>
																								  <xsl:element name="option">
																									<xsl:attribute name="value"></xsl:attribute>
																									<xsl:attribute name="selected">selected</xsl:attribute>
																							        ...
																								  </xsl:element>
																							   	  <xsl:for-each select="$tipologradouros/record">
																							   	  	<xsl:element name="option">
																							   	  	  <xsl:attribute name="value"><xsl:value-of select="cod_tplogradouro" /></xsl:attribute>
																									  <xsl:if test="cod_tplogradouro = $endcom_cod_tplogradouro">
																									  	<xsl:attribute name="selected">selected</xsl:attribute>
																									  </xsl:if>
																							   	  	  <xsl:value-of select="tplogradouro" />
																							   	  	</xsl:element>
																							   	  </xsl:for-each>    	  
																								</xsl:element>
                                                                                                </div>
                                                                                                <xsl:text>
                                                                                                </xsl:text>
                                                                                                <input id="endcom_logradouro" value="{endcom_logradouro}" class="EditForm" type="text" size="50" maxlength="50"/>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td class="td_tabin" align="right" width="70">
                                                                                                <font class="Destaque">
                                                                                                    <label message="numero"></label>:
                                                                                                </font>
                                                                                            </td>
                                                                                            <td align="left">
                                                                                                <input id="endcom_numero" value="{endcom_numero}" class="EditForm" type="text" size="20" maxlength="20"/>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td class="td_tabin" align="right" width="70">
                                                                                                <font class="Destaque">
                                                                                                    <label message="complemento"></label>:
                                                                                                </font>
                                                                                            </td>
                                                                                            <td align="left">
                                                                                                <input id="endcom_complemento" value="{endcom_complemento}" class="EditForm" type="text" size="20" maxlength="20"/>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td class="td_tabin" align="right" width="70">
                                                                                                <font class="Destaque">
                                                                                                    <label message="bairro"></label>:
                                                                                                </font>
                                                                                            </td>
                                                                                            <td align="left">
                                                                                                <input id="endcom_bairro" value="{endcom_bairro}" class="EditForm" type="text" size="50" maxlength="50"/>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td class="td_tabin" align="right" width="70">
                                                                                                <font class="Destaque">
                                                                                                    <label message="cidade"></label>:
                                                                                                </font>
                                                                                            </td>
                                                                                            <td align="left">
                                                                                                <input id="endcom_cidade" value="{endcom_cidade}" class="EditForm" type="text" size="50" maxlength="50"/>
                                                                                                <xsl:text>
                                                                                                </xsl:text>
                                                                                                <font class="Destaque">
                                                                                                    <label message="uf"></label>:
                                                                                                </font>
                                                                                                <xsl:variable name="endcom_estado" select="endcom_estado"/>
                                                                                                <span id="option_ufCom" style="position:relative">
                                                                                                    <xsl:element name="select">
																								  	  <xsl:attribute name="class">Select</xsl:attribute>
																								  	  <xsl:attribute name="id">endcom_estado</xsl:attribute>
																									  <xsl:attribute name="style">width:50px;</xsl:attribute>
																									  <xsl:element name="option">
																										<xsl:attribute name="value"></xsl:attribute>
																										<xsl:attribute name="selected">selected</xsl:attribute>
																								        ...
																									  </xsl:element>
																								   	  <xsl:for-each select="$unidadesfederativas/record">
																								   	  	<xsl:element name="option">
																								   	  	  <xsl:attribute name="value"><xsl:value-of select="sigla_uf" /></xsl:attribute>
																										  <xsl:if test="sigla_uf = $endcom_estado">
																										  	<xsl:attribute name="selected">selected</xsl:attribute>
																										  </xsl:if>
																								   	  	  <xsl:value-of select="sigla_uf" />
																								   	  	</xsl:element>
																								   	  </xsl:for-each>    	  
																									</xsl:element>
                                                                                                </span>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td class="td_tabin" align="right" width="70">
                                                                                                <font class="Destaque">
                                                                                                    <label message="cep"></label>:
                                                                                                </font>
                                                                                            </td>
                                                                                            <td align="left">
                                                                                                <input id="endcom_cep" value="{endcom_cep}" class="EditForm" type="text" size="10" maxlength="10"/>
                                                                                            </td>
                                                                                        </tr>
                                                                                        <tr>
                                                                                            <td class="td_tabin" align="right" width="70">
                                                                                                <font class="Destaque">
                                                                                                    <label message="pais"></label>:
                                                                                                </font>
                                                                                            </td>
                                                                                            <td align="left">
                                                                                                <input id="endcom_pais" value="{endcom_pais}" class="EditForm" type="text" size="20" maxlength="20"/>
                                                                                            </td>
                                                                                        </tr>
                                                                                    </table>
                                                                                </div>
                                                                            </td><td id="cantoRight"/>
                                                                        </tr>
                                                                        <tr>
                                                                            <td id="cantoBottomEsq"/><td id="cantoBottom"/><td id="cantoBottomDir"/>
                                                                        </tr>
                                                                    </table>
                                                                </td>
                                                            </tr>
                                                        </table>
                                                        
                                                    </td>
                                                </tr>
                                                
                                            </table>
                                        </td>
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
                            <td align="center">
                                <table cellpadding="3" cellspacing="0" border="0" align="center">
                                    <tr>
                                        <td align="center">
                                            <div class="bordaButton">
                                                <input type="button" message="cancelar" class="button" onclick="ctygBackPag();" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'"/>
                                            </div>
                                        </td>
                                        <td>
                                            <xsl:text>
                                            </xsl:text>
                                        </td>
                                        <td>
                                            <div class="bordaButton">
                                                <input type="button" message="salvar" class="button" onclick="alterarUsuario();" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'"/>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                    </table>
                </xsl:for-each>
            </xsl:otherwise>
        </xsl:choose>
        <!--
        =====================================================
        Paginacao - Fim
        =====================================================
        // -->
        <br/>
        
    </xsl:template>
</xsl:stylesheet>
