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
    <xsl:variable name="dir_doc" select="records/record/geral/record/dir_doc"/>
    <xsl:variable name="dir_img" select="records/record/geral/record/dir_img"/>
    <xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl"/>
    <xsl:variable name="dir_js" select="records/record/geral/record/dir_js"/>
    <xsl:variable name="dir_css" select="records/record/geral/record/dir_css"/>
	
	<xsl:variable name="varalias" select="records/record/geral/record/alias"/>
       
    <!--
=====================================================
Busca por Letra - Inicio
=====================================================
// -->
    <xsl:choose>
      <xsl:when test="records/record/geral/record/erro != ''">
      	<xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>
        <form method="GET" name="consulta" id="consulta" onSubmit="alterarSenha(); return false;">
 			<table cellspacing="2" cellpadding="3" align="center" width="30%">
            <tr class="CabecResul">
              <td><!--INICIAO DA PAGINACAO//-->
                <table cellpadding="0" cellspacing="0" border="0" width="100%">
                  <tr class="CabecResul" style="font-weight:normal;">
                    <td width="100%" align="left"></td>
                  </tr>
                </table>
                <!--FINAL DA PAGINACAO//-->
              </td>
            </tr>
            <tr class="MioloResul">
              <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
                  <tr class="TrResul">
                    <td colspan="5"><table cellpadding="0" cellspacing="0" border="0" width="100%">
                        <tr>
                          <td valign="top" width="50%"><table width="100%" border="0" cellspacing="0" cellpadding="3">
                              <tr class="ResulImpar">
                                <td align="right" valign="top" width="1%" nowrap="nowrap"><font class="Destaque"><label message="senhaAtual"></label>: </font></td>
                                <td class="tdTabin" valign="top"><input type="password" id="senha_atual" class="Edit2"/></td>
                              </tr>
                              <tr class="ResulPar">
                                <td align="right" valign="top" nowrap="nowrap"><font class="Destaque" ><label message="novaSenha"></label>: </font></td>
                                <td class="tdTabin" valign="top"><input type="password" id="nova_senha" class="Edit2"/></td>
                              </tr>
							  <tr class="ResulImpar">
                                <td align="right" valign="top" nowrap="nowrap"><font class="Destaque" align="right"><label message="confirmarSenha"></label>: </font></td>
                                <td class="tdTabin" valign="top"><input type="password" id="senha_confirm" class="Edit2"/></td>
                              </tr>
                            </table></td>
                        </tr>
                      </table></td>
                  </tr>
                </table></td>
            </tr>
            <tr class="RodapeResul">
              <td align="center">
              	<table cellspan="0" collspan="0" border="0">
	          		<tr>
	          			<td>
				<div class="bordaButton">
	              <input type="reset" message="cancelar" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" onclick="ctygBackPag();" />
	            </div></td>
	          <td><div class="bordaButton">
	              <input type="submit" message="salvar" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" />
	            </div>
				</td>
				</tr>
				</table>				
              </td>
            </tr>
          </table>		
		  </form> 
      </xsl:otherwise>
    </xsl:choose>
    <br />
  </xsl:template>
</xsl:stylesheet>
