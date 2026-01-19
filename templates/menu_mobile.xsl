<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
<xsl:decimal-format decimal-separator="," grouping-separator="."/>
  
  <xsl:template name="menu">
  	
	<xsl:param name="geral" />	
	
	<xsl:variable name="varalias" select="$geral/alias" />
	<xsl:variable name="varacao_altera_senha" select="$geral/direitos/record/acao_altera_senha" />

	
 
		<!-- Conteudo da pagina -->
		<span id="menu">
		  <xsl:if test="$geral/verifica_permissao = '1'">
			<xsl:choose>
				<xsl:when test="$geral/logado = 'True'">
					<a href="?acao=logout&amp;alias={$varalias}&amp;view=login_mobile">Logout</a>
					<!--onCarregadoLogout-->
				</xsl:when>
				<xsl:otherwise>
					<a href="?acao=geral&amp;alias={$varalias}&amp;view=login_mobile">Login</a>
					<!--onCarregadoLogin-->
				</xsl:otherwise>
			</xsl:choose>					
	   		
			|
			
	   		<a href="?alias={$varalias}&amp;view=mobile">Consulta</a>
			<!--onCarregadoConsulta-->
	   		
		  </xsl:if>
	   	</span>
		
	
	<!-- Conteudo da pagina -->
       
  </xsl:template>
</xsl:stylesheet>