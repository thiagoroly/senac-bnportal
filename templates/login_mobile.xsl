<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
<xsl:output method="html" version="1.0" encoding="iso-8859-1" indent="yes"/>
  <xsl:include href="erro.xsl"/>
  <xsl:include href="mobile.xsl"/>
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
	
	<!--<xsl:choose>
      <xsl:when test="records/record/geral/record/erro != ''">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>-->
      	
      	<!-- Conteudo da pagina -->
    
	<xsl:call-template name="index">
  		<xsl:with-param name="geral" select="records/record/geral/record"/>
		<xsl:with-param name="resp">
				
		    <form method="GET" id="login" name="login" onSubmit="return validarLogin();">
		    	<input type="hidden" name="acao" value="login"/>
				<input type="hidden" name="alias" value="{$varalias}"/>
				<input type="hidden" name="view" value="login"/>
			  <table border="0" cellpadding="0" cellspacing="0" width="240" align="center">
		        <tr>
		          <td background="{$dir_img}bgBorderTopLogin.gif" height="20"></td>
		        </tr>
		        <tr>
		          <td background="{$dir_img}bgBorderCantoLogin.gif"><xsl:text> </xsl:text></td>
		        </tr>
		        <tr>
		          <td background="{$dir_img}bgBorderCantoLogin.gif">
						
						<table border="0" cellpadding="3" cellspacing="0" width="100%">
					      <tr>
			                <td class="labelEdit" width="70"><xsl:text>Matrícula:</xsl:text> </td>
			                <td align="left"><input id="matricula" name="matricula" class="Edit" type="text" /></td>
			              </tr>
			              <tr>
			                <td class="labelEdit">Senha: </td>
			                <td align="left"><input id="senha" name="senha" value="" class="Edit" type="password" /></td>
			              </tr>
						  <!--<tr>
		              		<td></td>
		                	<td align="left">
		                	  <a href="javascript:ctygNextPag('', 'esqueciSenha', 'Resp', true, onCarregadoEsqueciSenha)">Esqueceu sua senha?</a>
						  	</td>
		              	  </tr>-->
	 					  <tr>
			                <td></td>
			                <td align="left">
			                    <input type="submit" value="Login" class="button"/>
			                  </td>
			              </tr>
					    </table>
						</td>
		        </tr>
		        <tr>
		          <td align="center" background="{$dir_img}bgBorderCantoLogin.gif"><br />
							<div class="textErro" id="textErro"><xsl:value-of select="records/record/geral/record/erro"/></div>
				   </td>
					 </tr>
		        <tr>
		          <td background="{$dir_img}bgBorderBaixoLogin.gif" height="10"></td>
		        </tr>
		    
			  </table>
		    </form>
			<script>onCarregadoLogin()</script>
	    </xsl:with-param>
	</xsl:call-template>
		
	    
	    <!-- Conteudo da pagina -->
	    
	  <!--</xsl:otherwise>
	</xsl:choose>-->
  </xsl:template>
</xsl:stylesheet>
