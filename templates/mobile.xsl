<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
<xsl:output method="html" version="1.0" encoding="iso-8859-1" indent="yes"/>
  <xsl:include href="menu_mobile.xsl"/>

  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  
  <xsl:template name="index">

	<xsl:param name="geral" />
	<xsl:param name="resp" />

	<xsl:variable name="dir_doc" select="$geral/dir_doc" />
    <xsl:variable name="dir_img" select="$geral/dir_img" />
    <xsl:variable name="dir_xsl" select="$geral/dir_xsl" />
    <xsl:variable name="dir_js"  select="$geral/dir_js"  />
    <xsl:variable name="dir_css" select="$geral/dir_css" />
    <xsl:variable name="alias"   select="$geral/alias"   />
	<xsl:variable name="varversao"   select="$geral/versao" />
    
	<html>
	<head>
		<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
		<meta name="viewport" content="width=280;" />

		<title>BNPortal - Carregando...</title>
		<link href="{$dir_img}favicon.png" rel="shortcut icon"/>
		<link href="{$dir_css}mobile.css?vrs={$varversao}" rel="stylesheet" type="text/css" />
		
		<!-- Prototype 1.5.0 -->
		<script type="text/javascript" src="{$dir_js}lib/prototype.js?vrs={$varversao}"></script>
		<!-- Miscelanios -->
		<script type="text/javascript" src="{$dir_js}mobile/onload.js?vrs={$varversao}"></script>
		<script type="text/javascript" src="{$dir_js}mobile/login.js?vrs={$varversao}"></script>
		<script type="text/javascript" src="{$dir_js}mobile/titulo.js?vrs={$varversao}"></script>
		
	</head>
	
	<body class="BgSite">
	
		<!-- Alias de conexão -->
		<input type="hidden" id="alias" value="{$alias}" />
		<!-- Versão -->
		<input type="hidden" id="versao" value="{$varversao}" />
		<!-- Verifica permissao do login requerido -->
		<input type="hidden" id="verifica_permissao" value="{$geral/verifica_permissao}" />
		<!-- Diretorios Logicos -->
		<input type="hidden" id="dir_doc" value="{$dir_doc}" />
		<input type="hidden" id="dir_xsl" value="{$dir_xsl}" />
		<input type="hidden" id="dir_img" value="{$dir_img}" />
		<input type="hidden" id="dir_js"  value="{$dir_js}" />
		<input type="hidden" id="dir_css" value="{$dir_css}" />
		
		<div id="corpo">
			<div id="cabecalho">
				<img src="{$dir_img}favicon.png" align="absmiddle"/> BNPortal
				<xsl:call-template name="menu">
	          		<xsl:with-param name="geral" select="$geral"/>
	        	</xsl:call-template>
			</div>
			<div id="resp">
				<img id="imgTitulo" src="{$dir_img}titMobCarregando.gif" class="Titulo" title="" />
				<br/>
				<xsl:copy-of select="$resp"/>
				<img id="imgTitVoltar" src="{$dir_img}titMobVoltar.gif" title="" class="Voltar" onclick="history.go(-1);" />
				<script>carregaTitulo('<xsl:value-of select="$geral/view"/>', '<xsl:value-of select="$geral/acao"/>');</script>
			</div>
			<div id="rodape">
				©Contempory - Automação de Biblioteca
			</div>
		</div>
	
	</body>
	</html>
    
  </xsl:template>
  
  <xsl:template match="/">
  	
	<xsl:call-template name="index">
  		<xsl:with-param name="geral" select="records/record/geral/record"/>
		<xsl:with-param name="resp">

			<xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
			<xsl:variable name="varalias" select="records/record/geral/record/alias" />
			
			<!-- Consulta -->
			<form method="GET" name="consulta" id="consulta">
				<input type="hidden" name="acao" value="busca"/>
				<input type="hidden" name="alias" value="{$varalias}"/>
				<input type="hidden" name="view" value="vbibmtit0"/>			
				
	    		<!-- Busca Simples -->
				<div align="center">
					<span class="labelEdit">Expressao: </span><input type="text" id="expressao" name="exp" class="Edit" style="width:200px;" value=""/> <br/>
					<a href="?acao=geral&amp;alias={$varalias}&amp;view=ajuda" class="LinksLista"><img src="{$dir_img}refAjuda.gif" style="border:0px" title="Ajuda" align="absmiddle" /> Ajuda </a>
					<img style="width:80px; height:20px;" src="{$dir_img}refTransparente.gif"/><input type="submit" value="Consultar" class="button"/><img src="{$dir_img}refTransparente.gif"/><input type="reset" value="Limpar" class="button"/>
				</div>
				<!-- Busca Simples -->
			      
			</form>	    			
			<!-- Consulta -->

		</xsl:with-param>		
	</xsl:call-template>
	
  </xsl:template>
  
</xsl:stylesheet>