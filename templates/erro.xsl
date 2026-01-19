<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

<xsl:template match="erro">

		<br />
        <div class="Expressao">
          <table class="CabecResul" cellspacing="2" cellpadding="3" align="center" width="80%">
              <tr>
                <td><label message="mensagem">Mensagem</label>:</td>
              </tr>
              <tr class="TrResul">
                <td><table align="center" width="100%" cellspacing="0" cellpadding="3" >
                    <tr class="ResulPar">
                      <td align="center">
					     <div id="textErro" class="Expressao">
						    <xsl:choose>
							   <xsl:when test="./parent::record/erro_cod = '217'">
							      <xsl:text>"Você não possui privilégios para acessar, caso seja aluno </xsl:text> <a href="http://www.sp.senac.br/jsp/login/default.jsp?template=1778.dwt&amp;testeira=1782" target="_blank">Clique aqui</a><xsl:text>."</xsl:text>
							   </xsl:when>
							   <xsl:when test="./parent::record/erro_cod = '129'">
							      <xsl:text>"Para reservar materiais que não pertencem a sua unidade, é necessário realizar o empréstimo entre bibliotecas, formulário disponível, no menu Ajuda."</xsl:text> 
							   </xsl:when>
							   <xsl:otherwise>
							      <xsl:value-of select="."/>
							   </xsl:otherwise>
							</xsl:choose>
						</div>
					  </td>	
                    </tr>
                  </table></td>
              </tr>
          </table>
        </div>
        <br />
        <br />

</xsl:template>

<xsl:template match="erro" mode="consulta">
		<xsl:variable name="dir_img" select="./parent::record/dir_img" />
		<xsl:variable name="varalias" select="./parent::record/alias" />
		<br />
        <div class="Expressao">
          <table class="CabecResul" cellspacing="2" cellpadding="3" align="center" width="80%">
              <tr>
                <td><label message="mensagem">Mensagem</label>:</td>
              </tr>
              <tr class="TrResul">
                <td><table align="center" width="100%" cellspacing="0" cellpadding="3" >
                    <tr class="ResulPar">
                      <td align="center"><div id="textErro" class="Expressao"><xsl:value-of select="."/></div></td>
                    </tr>
                    <xsl:if test="./parent::record/acao = 'BUSCA'">
						<tr class="ResulPar">
	                      <td align="center">
	                      	<br/>
							<img src="{$dir_img}setImg.gif" style="margin:1px;margin-right:4px"/>
							<a style="font-weight:bold" href="javascript:void(0)" onclick="ctygNextPag('?acao=geral&amp;uv=vbibltip1:tipos:descricao;vbiblsenacuni0:unidades:nome_unidade;vbiblidi0:idiomas:nome;vbiblaco0:areas:nome&amp;alias={$varalias}', 'consulta', 'Resp', true, onCarregadoConsulta)">
								<label message="refazerConsulta"></label>
							</a>
						  </td>
	                    </tr>
	                </xsl:if>
                  </table></td>
              </tr>
          </table>
        </div>
        <br />
        <br />
</xsl:template>

</xsl:stylesheet>