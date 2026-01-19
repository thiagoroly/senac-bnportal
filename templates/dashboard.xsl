<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
<xsl:output method="html" version="1.0" encoding="iso-8859-1" indent="yes"/>
  <xsl:include href="erro.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  <xsl:template match="/">

	<xsl:variable name="dir_doc" select="records/record/geral/record/dir_doc" />
    <xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
    <xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl" />
    <xsl:variable name="dir_js"  select="records/record/geral/record/dir_js"  />
    <xsl:variable name="dir_css" select="records/record/geral/record/dir_css" />
    <xsl:variable name="alias"   select="records/record/geral/record/alias"   />
	<xsl:variable name="varversao"   select="records/record/geral/record/versao" />
	<xsl:variable name="varsaudacao">
		<xsl:if test="string-length(records/record/geral/record/nome_pessoa) != 0">
			<xsl:value-of select="records/record/geral/record/saudacao"/>, <xsl:value-of select="records/record/geral/record/nome_pessoa"/> (<xsl:value-of select="records/record/geral/record/matricula"/>).	
		</xsl:if>
	</xsl:variable>
    
<html>
<head>
	<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
	<title>BNDashboard - Carregando...</title>
	<link href="{$dir_img}favicon.png" rel="shortcut icon"/>
	<link href="{$dir_css}dashboard.css?vrs={$varversao}" rel="stylesheet" type="text/css" />
	<link href="{$dir_css}lightbox.css?vrs={$varversao}" rel="stylesheet" type="text/css" />
	<link href="{$dir_css}myMonitor.css?vrs={$varversao}" rel="stylesheet" type="text/css" />	

	<!-- Prototype 1.5.0 -->
	<script type="text/javascript" src="{$dir_js}lib/prototype.js?vrs={$varversao}"></script>
	<!-- Script-aculo-us 1.7.0 -->	
	<script type="text/javascript" src="{$dir_js}src/builder.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}src/effects.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}src/dragdrop.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}src/controls.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}src/slider.js?vrs={$varversao}"></script>
	<!-- LightBox 2.03.3 -->		
	<script type="text/javascript" src="{$dir_js}src/lightbox.js?vrs={$varversao}"></script>	
	<!-- Miscelanios -->
	<script type="text/javascript" src="{$dir_js}getUrl.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}onLoadD.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}CtyNavSet.js?vrs={$varversao}"></script>			
	<script type="text/javascript" src="{$dir_js}xmlXslToHtml.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}teclado.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}check.js?vrs={$varversao}"></script>			
	<script type="text/javascript" src="{$dir_js}titulos.js?vrs={$varversao}"></script>			
	<script type="text/javascript" src="{$dir_js}getXmlXsl.js?vrs={$varversao}"></script>				
	<script type="text/javascript" src="{$dir_js}myMonitor.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}dashboard.js?vrs={$varversao}"></script>
	
</head>

<body class="BgDashboard">

<!-- Alias de conexão -->
<input type="hidden" id="alias" value="{$alias}" />
<!-- Versão -->
<input type="hidden" id="versao" value="{$varversao}" />
<!-- Verifica permissao do login requerido -->
<input type="hidden" id="verifica_permissao" value="{records/record/geral/record/verifica_permissao}" />
<!-- Diretorios Logicos -->
<input type="hidden" id="dir_doc" value="{$dir_doc}" />
<input type="hidden" id="dir_xsl" value="{$dir_xsl}" />
<input type="hidden" id="dir_img" value="{$dir_img}" />
<input type="hidden" id="dir_js"  value="{$dir_js}" />
<input type="hidden" id="dir_css" value="{$dir_css}" />
<!-- Versao express -->
<input type="hidden" id="express" value="0" />
<!-- Dashboard List -->
<input type="hidden" id="dashboard_list" value="{records/record/geral/record/dashboard}" />

<!-- Responsável imagem de carregar no meio da tela -->
<div id="carregando"></div>

<!-- Responsável pelo texto de saudacao -->
<div id="saudacao" style="display:none"><xsl:value-of select="$varsaudacao"/></div>

<table cellpadding="0" cellspacing="0" border="0" align="center" width="100%" id="content">
	<tr>
		<td>
			<table cellpadding="0" cellspacing="0" border="0" class="BordaSite" width="100%">
				<tr>
				  <td rowspan="2">
				  	<img style="margin: 8px 10px 0 10px;" src="{$dir_img}logo.gif"/>
				  </td>
				  <td width="90%">
					<div class="Titulo" id="titulo">
						Carregando...
					</div>
				  </td>
				  <td rowspan="2">
				  	<img hspace="12" src="{$dir_img}bnweb.gif"/>
				  </td>
				</tr>
				<tr>
				  <td ><div class="Linha"><xsl:text> </xsl:text></div></td>
				</tr>
				<tr>
					<td class="MioloSite" colspan="3">
						
						<div id="Resp" align="center">
							<!--<img id="imgLoading" src="{$dir_img}loading.gif" title="" />-->
							<br /><br /><br /><br /><br /><br /><br /><br />
							<br /><br /><br /><br /><br /><br /><br /><br />
						</div>

					</td>
				</tr>
				<tr>
				  <td colspan="3"><div class="Linha"><xsl:text> </xsl:text></div></td>
				</tr>
				<tr>
				  <td align="center" colspan="3">
					<a target="_blank" href="http://www.contempory.com" class="Versao">
					  BNDashboard <xsl:value-of select="$varversao" /> - Sistema de Monitoramento da Biblioteca
					</a>
				  </td>
				</tr>
			</table>
		</td>
	</tr>
</table>

<!-- Div para a navegação no IE -->
<div id="IEnavigator"></div>

<!-- Div para impressao de referencias -->
<div id="impressao"></div>
</body>
</html>
    
  </xsl:template>
</xsl:stylesheet>