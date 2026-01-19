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

		<!-- Conteudo da pagina -->

	<span class="td_tabin" style="display:block;width:450px;">
		<label message="msg18"></label>
	</span> 
	
	<br />
   		 <form method="GET" id="login" name="login" onSubmit="validarEsqueciSenha(); return false;">
   		  <input type="hidden" name="subject" id="subject" value=""/>
	      <table border="0" cellpadding="0" cellspacing="0" width="240">
	        <tr>
	          <td background="{$dir_img}bgBorderTopLogin.gif" height="20"></td>
	        </tr>
	        <tr>
	          <td background="{$dir_img}bgBorderCantoLogin.gif"><xsl:text></xsl:text></td>
	        </tr>
	          <tr>
	          <td background="{$dir_img}bgBorderCantoLogin.gif"><table border="0" cellpadding="3" cellspacing="0" width="100%">
	              <tr>
	                <td class="td_tabin" align="right" width="70"><label message="matricula"></label>: </td>
	                <td align="left"><input id="matricula" class="Edit2" type="text" /></td>
	              </tr>
	              <tr>
	                <td></td>
	                <td align="left">
	                  <div class="bordaButton2" style="float:left;width:130px;">
	                    <input type="submit" message="enviarNovaSenha" class="button2" style="width:130px;" onmouseout="this.className='button2'" onmouseover="this.className='buttonHover2'" />
	                  </div>
					  </td>
	              </tr>
	            </table></td>
	        </tr>
	        <tr>
	          <td align="center" background="{$dir_img}bgBorderCantoLogin.gif"><br />
	            <div class="textErro" id="textErro"><xsl:value-of select="records/record/geral/record/erro"/></div></td>
	        </tr>
	        <tr>
	          <td background="{$dir_img}bgBorderBaixoLogin.gif" height="10"></td>
	        </tr>
	      </table>
	    </form>
	    <br />
		
		<!-- Conteudo da pagina -->
       
  </xsl:template>
</xsl:stylesheet>
