<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  <xsl:template match="/">

   <xsl:variable name="dir_doc" select="records/record/geral/record/dir_doc" />
   <xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
   <xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl" />
   <xsl:variable name="dir_js"  select="records/record/geral/record/dir_js"  />
   <xsl:variable name="dir_css" select="records/record/geral/record/dir_css" />
   
   <xsl:variable name="varalias" select="records/record/geral/record/alias" />
   <xsl:variable name="varlogado" select="records/record/geral/record/logado" />
   <xsl:variable name="varlogin_instituicao" select="records/record/geral/record/login_instituicao" />

	<!-- Conteudo da pagina -->
 	<br />
    <xsl:choose>
      <xsl:when test="count(records/record/obras) = 0">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>
        <table cellspacing="2" cellpadding="3" align="center" width="40%">
          <tr class="CabecResul">
            <td>
            	<xsl:value-of select="records/record/obras/record/titulo"/>
            </td>
          </tr>
          <tr class="MioloResul">
            <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
                <tr class="TrResul">
                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                      <xsl:for-each select="records/record/obras/record">
                        <tr class="ResulImpar">
                          <xsl:if test="position() mod 2 = 0">
                            <xsl:attribute name="class">ResulPar</xsl:attribute>
                          </xsl:if>
                          <td>
                          	
							  <!-- Cria variavel de checagem se esta reservado -->
							  <xsl:variable name="varEstaReservado" select="cod_matricula != ''"/>
							  <!-- Link da reserva ou cancelar reserva -->
							  <a href="javascript:void(0);" class="LinksLista" onclick="ctygNextPag( '?acao=solicitacao_adiciona&amp;cod_acervo={codigo}&amp;volume={volume}&amp;alias={$varalias}', 'solicitacao', 'Resp', true, onCarregadoSolicitacao)" >
							  	<xsl:if test="$varEstaReservado">
						  			<xsl:attribute name="onclick">ctygNextPag( '?acao=reserva_cancela&amp;cod_reserva=<xsl:value-of select="cod_reserva"/>&amp;alias=<xsl:value-of select="$varalias"/>', 'vbiblusu1', 'Resp');</xsl:attribute>
						  		</xsl:if>
								<!-- Imagem da lista de volumes -->
								<span message="reservar">
									<xsl:if test="$varEstaReservado">
										<xsl:attribute name="message">cancelarReserva</xsl:attribute>
							  		</xsl:if> 
								  	<img src="{$dir_img}refReservarPeq.gif" align="absmiddle" style="border:0px; margin-right:2px;">
								  		<xsl:if test="$varEstaReservado">
								  			<xsl:attribute name="src"><xsl:value-of select="$dir_img"/>refCancelarReservaPeq.gif</xsl:attribute>
								  		</xsl:if>
								  	</img>
								</span>
								<!-- Descrição do volume -->
								<xsl:value-of select="descricao" /><xsl:text> </xsl:text>
							  </a>
						


						  </td>
                          <td><xsl:value-of select="email"/></td>
                        </tr>
                      </xsl:for-each>
                    </table></td>
                </tr>
              </table></td>
          </tr>
          <tr class="RodapeResul">
            <td>
            	<xsl:text> </xsl:text>				
            </td>
          </tr>
        </table>
      </xsl:otherwise>
    </xsl:choose>
    <br />
	<!-- Conteudo da pagina -->
	
  </xsl:template>
</xsl:stylesheet>
