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
	<xsl:variable name="varlogado" select="records/record/geral/record/logado" />
    
    <xsl:variable name="varalias" select="records/record/geral/record/alias" />
    
	<xsl:variable name="varsaudacao">
		<xsl:if test="string-length(records/record/geral/record/nome_pessoa) != 0">
			<xsl:value-of select="records/record/geral/record/saudacao"/>, <xsl:value-of select="records/record/geral/record/nome_pessoa"/> (<xsl:value-of select="records/record/geral/record/matricula"/>).	
		</xsl:if>
	</xsl:variable>
	
	<!--<xsl:choose>
      <xsl:when test="records/record/geral/record/erro != ''">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>-->
      	
      	<!-- Conteudo da pagina -->
    
	    <form method="GET" id="login" name="login" onSubmit="validarLogin(); return false;">
	      <input type="hidden" id="make_saudacao" value="{$varsaudacao}"/>
		  <input type="hidden" id="logado" value="{$varlogado}"/>
		  <input type="hidden" id="action_return" value=""/>
		  <table border="0" cellpadding="0" cellspacing="0" width="240">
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
		                <td class="tdLogin" width="70"><label message="matricula"></label>: </td>
		                <td align="left"><input id="matricula" class="Edit2" type="text" /></td>
		              </tr>
		              <tr>
		                <td class="tdLogin"><label message="senha"></label>: </td>
		                <td align="left"><input id="senha" value="" class="Edit2" type="password" /></td>
		              </tr>
					  <tr>
	              		<td></td>
	                	<td align="left">
	                	  <a href="javascript:ctygNextPag('', 'esqueciSenha', 'Resp', true, onCarregadoEsqueciSenha)"><label message="esqueciSenha"></label></a>
					  	</td>
	              	  </tr>
 					  <tr>
		                <td></td>
		                <td align="left"><div class="bordaButton">
		                    <input type="submit" message="login" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" />
		                  </div></td>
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
		  <br />	
	    </form>
	    
	    
	    <!-- Conteudo da pagina -->
	    
	  <!--</xsl:otherwise>
	</xsl:choose>-->
  </xsl:template>
</xsl:stylesheet>
