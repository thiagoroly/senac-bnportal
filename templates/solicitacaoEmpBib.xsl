<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

<xsl:template match="/">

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
							  <xsl:value-of select="records/record/geral/record/erro"/>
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



</xsl:stylesheet>