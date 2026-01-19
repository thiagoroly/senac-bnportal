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
	<xsl:variable name="varlogado" select="records/record/geral/record/logado" />

	<input type="hidden" id="logado" value="{$varlogado}" />
	
    <xsl:choose>
      <xsl:when test="count(records/record/obras) = 0">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>
   
	        <table cellspacing="2" cellpadding="3" align="center" width="70%">
	          <!--
	=====================================================
	Paginacao - Inicio
	=====================================================
	// -->
	          <tr class="CabecResul">
	            <td><!--INICIAO DA PAGINACAO//-->
				<xsl:for-each select="records/record/geral/record">
	              <table cellpadding="0" cellspacing="0" border="0" width="100%">
	                <tr style="font-weight:normal;">
	                    <td width="100%" align="left"><font class="Destaque"><xsl:value-of select="total_respostas"/></font> <xsl:text> </xsl:text><label message="obrasSelecionadasReserva"></label></td>
	                </tr>
	              </table>
	              <!--FINAL DA PAGINACAO//-->
				</xsl:for-each>	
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
                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                      <xsl:for-each select="records/record/obras/record/solicitacoes/record">
                        <xsl:variable name="seqobra"><xsl:value-of select="sequencial"/></xsl:variable>
                        <tr class="ResulImpar">
                          <xsl:if test="position() mod 2 = 0">
                            <xsl:attribute name="class">ResulPar</xsl:attribute>
                          </xsl:if>
                          <td align="left"><xsl:value-of select="valor_pedido"/></td>
                          <td align="right" class="LinksLista" width="100">
							<a href="javascript:ctygNextPag('?acao=solicitacao_cancela&amp;alias={$varalias}&amp;pedido_excluir={nome_pedido}', 'solicitacao', 'Resp', false, onExcluiSolicitacao)">
							<span message="removerSolicitacaoReserva"><img src="{$dir_img}refExcluir.gif" border="0" hspace="3"/></span>
							</a>
						</td>
                        </tr>
                      </xsl:for-each>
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
	            <td></td>
	          </tr>
	        </table>

	<xsl:choose>
      <xsl:when test="count(records/record/obras/record/usuarios) != 0">			
		<xsl:for-each select="records/record/obras/record/usuarios/record">
			<br />			
		 <table align="center" width="40%" border="0" cellspacing="0" cellpadding="3">
	      <tr>
	        <td align="right" valign="top" class="tdTabin" width="1%"><font class="Destaque"><label message="nome"></label>:</font> </td>
	        <td align="left" valign="top" class="tdTabin" width="99%"><xsl:value-of select="nome"/></td>
	      </tr>
	      <tr>
	        <td align="right" valign="top" class="tdTabin"> <font class="Destaque"><label message="unidade"></label>:</font> </td>
	        <td align="left" valign="top" class="tdTabin"><xsl:value-of select="nome_unidade"/></td>
	      </tr>
	      <tr>
	        <td align="right" valign="top" class="tdTabin"> <font class="Destaque"><label message="profissao"></label>:</font> </td>
	        <td align="left" valign="top" class="tdTabin"><xsl:value-of select="profissao"/></td>
	      </tr>
	      <tr>
	        <td align="right" valign="top" class="tdTabin"> <font class="Destaque"><label message="email"></label>:</font> </td>
	        <td align="left" valign="top" class="tdTabin"><xsl:value-of select="email"/></td>
	      </tr>
	      <tr>
	        <td align="right" valign="top" class="tdTabin"> <font class="Destaque"><label message="telefone"></label>:</font> </td>
	        <td align="left" valign="top" class="tdTabin"><xsl:value-of select="telefone"/></td>
	      </tr>
	      <tr>
	        <td colspan="2" align="center">
				<input type="hidden" id="nome" value="{nome}" />
				<input type="hidden" id="unidade" value="{sigla_unidade}" />
				<input type="hidden" id="profissao" value="{profissao}" />
				<input type="hidden" id="email" value="{email}" />
				<input type="hidden" id="telefone" value="{telefone}" />

				<br />
				<div class="textErro" id="textErro"></div>
				<div class="bordaButton"><input type="submit" message="solicitar" class="button" onclick="SolicitaEnviaReserva()" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" /></div>
			</td>
	      </tr>

	    </table>
	    </xsl:for-each>
	  </xsl:when>
    <xsl:otherwise>
	    <br />
		<form method="GET" onSubmit="SolicitaEnviaReserva(); return false;">
        <table align="center" width="1%" border="0" cellspacing="0" cellpadding="1">
          <tr>
            <td align="right" class="tdTabin" width="1%"> <label message="nome"></label>: </td>
            <td width="1%">
              	<input type="text" id="nome" class="Edit" />
            </td>
          </tr>
          <tr>
            <td align="right" class="tdTabin"> <label message="unidade"></label>: </td>
            <td>
              <input type="text" id="unidade" class="Edit" />
            </td>
          </tr>
          <tr>
            <td align="right" class="tdTabin"> <label message="profissao"></label>: </td>
            <td>
              <input type="text" id="profissao" class="Edit" />
            </td>
          </tr>
          <tr>
            <td align="right" class="tdTabin"> <label message="email"></label>: </td>
            <td>
              <input type="text" id="email" class="Edit" />
            </td>
          </tr>
          <tr>
            <td align="right" class="tdTabin"> <label message="telefone"></label>: </td>
            <td>
              <input type="text" id="telefone" class="Edit" />
            </td>
          </tr>

          <tr>
			<td colspan="2" align="center">
				<br />
				<div class="textErro" id="textErro"></div>
				<table width="100%" border="0" align="center" cellpadding="0" cellspacing="0" >
				<tr>
			        <td align="right">
						<div class="bordaButton"><input type="reset" message="limpar" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" /></div>
					</td>
			        <td align="left">
						<div class="bordaButton"><input type="submit" message="solicitar" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" /></div>
					</td>
				</tr>
				</table>
			</td>
          </tr>

        </table>
			</form>
	    </xsl:otherwise>	
	</xsl:choose>

       </xsl:otherwise>
   </xsl:choose>


<br />

       
  </xsl:template>
</xsl:stylesheet>
