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
	            <td><!--INICIAO DA PAGINACAO//-->
	              <table cellpadding="0" cellspacing="0" border="0" width="100%">
	                <tr class="CabecResul" style="font-weight:normal;">
	                    <td width="50%" align="left"><label message="dadosDoUsuario"></label>: <font class="Destaque"><xsl:value-of select="nome"/></font></td>
	                    <td width="50%" align="right"><label message="matricula"></label>: <font class="Destaque"><xsl:value-of select="matricula"/></font></td>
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
	            <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
	                <tr class="TrResul">
	                  <td colspan="5"><table cellpadding="3" cellspacing="0" border="0" width="100%">
	                      
	                        <tr valign="top" width="1%">
	                        <td>
	                        <xsl:choose>
	                        <xsl:when test="foto != ''"><img src="{$dir_doc}{foto}" width="100" height="120" class="RefFotos" /></xsl:when>
	  						<xsl:otherwise><span message="semImagem"><img src="{$dir_img}refSemFotoUsuario.gif" width="100" height="120" class="RefFotos" /></span></xsl:otherwise>
	  						</xsl:choose>
							</td>
                       		<td><input type="image" message="alterarCadastro" style="margin:3px;border:0px" src="{$dir_img}refAlterar.gif" onclick="ctygNextPag('?acao=dados_usuario&amp;uv=vbibluni0:unidades:nome_unidade;vbiblusutpl0:tipologradouros:cod_tplogradouro;vbiblusu_uf0:unidadesfederativas:cod_uf&amp;alias={$varalias}', 'vbiblalt0', 'Resp', true, onCarregadoAlteraUsuario)" />
							</td>
	<td valign="top" width="50%">
	  
        <table width="100%" border="0" cellspacing="0" cellpadding="3">
		  <tr class="ResulImpar"><td align="right" class="tdTabin" valign="top" width="1%"><font class="Destaque"><label message="unidade"></label>: </font></td>
          <td class="tdTabin" valign="top"><xsl:value-of select="nome_unidade"/></td></tr>
          
          <tr class="ResulPar"><td align="right" valign="top" class="tdTabin"><font class="Destaque"><label message="cpf"></label>: </font></td>
          <td class="tdTabin" valign="top"><xsl:value-of select="cpf"/></td></tr>

	      <tr class="ResulImpar"><td align="right" class="tdTabin" valign="top"><font class="Destaque"><label message="telefone"></label>: </font></td>
	      <td class="tdTabin" valign="top"><xsl:value-of select="telefone"/></td></tr>
          
          <tr class="ResulPar"><td align="right" class="tdTabin" valign="top"><font class="Destaque"><label message="email"></label>: </font></td>
          <td class="tdTabin" valign="top"><xsl:value-of select="email"/></td></tr>

          <tr class="ResulImpar"><td align="right" valign="top" class="tdTabin"><font class="Destaque"><label message="endereco"></label>: </font></td>
          <td class="tdTabin" valign="top"><xsl:value-of select="end_residencia"/></td></tr>
          
       </table>
       
    </td>

    <td valign="top" width="50%">

        <table width="100%" border="0" cellspacing="0" cellpadding="3">
          <tr class="ResulPar"><td align="right" class="tdTabin" valign="top" width="1%"><font class="Destaque"><label message="categoria"></label>: </font></td>
          <td class="tdTabin" valign="top"><xsl:value-of select="nome_categoria"/></td></tr>
        
          <tr class="ResulImpar"><td align="right" class="tdTabin" valign="top" width="1%"><font class="Destaque"><label message="profissao"></label>: </font></td>
          <td class="tdTabin" valign="top"><xsl:value-of select="profissao"/></td></tr>

          <tr class="ResulPar"><td align="right" class="tdTabin" valign="top"><font class="Destaque"><label message="empresa"></label>: </font></td>
          <td class="tdTabin" valign="top"><xsl:value-of select="empresa"/></td></tr>

		  <tr class="ResulImpar"><td align="right" class="tdTabin" valign="top"><font class="Destaque"><label message="setor"></label>: </font></td>
          <td class="tdTabin" valign="top"><xsl:value-of select="nome_setor"/></td></tr>
          
          <tr class="ResulPar"><td align="right" class="tdTabin" valign="top"><font class="Destaque"><label message="cargo"></label>: </font></td>
          <td class="tdTabin" valign="top"><xsl:value-of select="cargo"/></td></tr>

        </table>    
    </td>
	                        </tr>
	
	                    </table></td>
	                </tr>
	              </table></td>
	          </tr>
	          <!--
	=====================================================
	Paginacao - Inicio
	=====================================================
	// -->
	          <tr class="RodapeResul">
	            <td align="center">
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
    <br />

  </xsl:template>
</xsl:stylesheet>
