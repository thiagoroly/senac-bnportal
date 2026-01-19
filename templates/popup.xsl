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
	<xsl:variable name="language"   select="records/record/geral/record/language"   />
	<xsl:variable name="varversao"   select="records/record/geral/record/versao" />
	<xsl:variable name="varlogin_instituicao"   select="dados/geral/login_instituicao" />
	<xsl:variable name="varsaudacao">
		<xsl:if test="string-length(records/record/geral/record/nome_pessoa) != 0">
			<xsl:value-of select="records/record/geral/record/saudacao"/>, <xsl:value-of select="records/record/geral/record/nome_pessoa"/> (<xsl:value-of select="records/record/geral/record/matricula"/>).	
		</xsl:if>
	</xsl:variable>
    
<html>
<head>
	<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" /> 
	<title>BNPortal - Carregando...</title>
	<link href="{$dir_img}favicon.png" rel="shortcut icon"/>
	<link href="{$dir_css}Styles.css?vrs={$varversao}" rel="stylesheet" type="text/css" />
	<link href="{$dir_css}lightbox.css?vrs={$varversao}" rel="stylesheet" type="text/css" />
	<link href="{$dir_css}myMonitor.css?vrs={$varversao}" rel="stylesheet" type="text/css" />	
	<link href="{$dir_css}print.css?vrs={$varversao}" rel="stylesheet" media="print" type="text/css" />
    
	<link href="{$dir_css}CustomStyles.css?vrs={$varversao}" rel="stylesheet" type="text/css" />

	
	<!-- gte -->
	<xsl:comment>[if IE]>
		
		&lt;link rel="stylesheet" type="text/css" href="<xsl:value-of select="$dir_css"/>Styles-IE.css?vrs=<xsl:value-of select="$varversao"/>" />
		
        <xsl:value-of disable-output-escaping="yes" select="'&lt;![endif]'"/>
  	</xsl:comment>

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
	<!-- Locale -->
	<script type="text/javascript" src="{$dir_js}locale/lang-{$language}.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}locale/messages.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}locale/custom-lang-{$language}.js?vrs={$varversao}"></script>
	<!-- Cty 2.03.3 -->
	<script type="text/javascript" src="{$dir_js}lib/cty.js?vrs={$varversao}"></script>	
	<script type="text/javascript" src="{$dir_js}lib/XMLProcessor.js?vrs={$varversao}"></script>
	<!-- Miscelanios -->
	<script type="text/javascript" src="{$dir_js}getUrl.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}onLoad.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}CtyNavSet.js?vrs={$varversao}"></script>			
	<script type="text/javascript" src="{$dir_js}xmlXslToHtml.js?vrs={$varversao}"></script>	
	<script type="text/javascript" src="{$dir_js}consulta.js?vrs={$varversao}"></script>	
	<script type="text/javascript" src="{$dir_js}consultaMec.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}teclado.js?vrs={$varversao}"></script>	
	<script type="text/javascript" src="{$dir_js}subdir.js?vrs={$varversao}"></script>			
	<script type="text/javascript" src="{$dir_js}check.js?vrs={$varversao}?vrs=1"></script>			
	<script type="text/javascript" src="{$dir_js}titulos.js?vrs={$varversao}"></script>			
	<script type="text/javascript" src="{$dir_js}solicitacao.js?vrs={$varversao}"></script>		
	<script type="text/javascript" src="{$dir_js}login.js?vrs={$varversao}.1"></script>	
	<script type="text/javascript" src="{$dir_js}volume.js?vrs={$varversao}"></script>		
	<script type="text/javascript" src="{$dir_js}history.js?vrs={$varversao}"></script>					
	<script type="text/javascript" src="{$dir_js}busca.js?vrs={$varversao}"></script>						
	<script type="text/javascript" src="{$dir_js}imagens.js?vrs={$varversao}"></script>							
	<script type="text/javascript" src="{$dir_js}dadosCompletos.js?vrs={$varversao}"></script>								
	<script type="text/javascript" src="{$dir_js}colecao.js?vrs={$varversao}"></script>	
	<script type="text/javascript" src="{$dir_js}localizacao.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}sugestaoCompra.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}maisEmprestados.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}alteraUsuario.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}printReferencias.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}myMonitor.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}cookies.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}hints.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}periodico.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}lista.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}RedirectTimeOut.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}interesse.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}hideOverlay.js?vrs={$varversao}"></script>
	
	
</head>

<body>

<!-- Alias de conexao -->
<input type="hidden" id="alias" value="{$alias}" />
<!-- Versao -->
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
<!-- Login da Institui��o -->
<input type="hidden" id="login_instituicao" value="{$varlogin_instituicao}" />
<!-- Redirect TimeOut -->
<input type="hidden" id="redirect_timeout" value="{records/record/geral/record/redirect_timeout}" />
<!-- Language -->
<input type="hidden" id="language" value="{$language}" />

<!-- Respons�vel imagem de carregar no meio da tela -->
<div id="carregando"></div>

<!-- Respons�vel pelo texto de saudacao -->
<div id="saudacao" style="display:none"><xsl:value-of select="$varsaudacao"/></div>

<table cellpadding="0" cellspacing="0" border="0" align="center" width="100%" id="content">
	<!--<tr>
		<td class="BgSombraSiteTopEsq"></td>
		<td class="BgSombraSiteTop"></td>
		<td class="BgSombraSiteTopDir"></td>		
	</tr>//-->
	<tr>
		<!--<td class="BgSombraSiteEsq"></td>-->
		<td>
			<table cellpadding="0" cellspacing="0" border="0" class="BordaSite" width="100%">
				<tr>
					<td class="MioloSite" align="center">
						<!--<img id="imgTitulo" src="{$dir_img}titCarregando.gif" class="Titulo" title="" style="display:none"/>-->
						<div id="imgTitulo" class="Titulo" style="display:none;"><label message="carregando">Carregando...</label></div>
						<div id="Resp" align="center">
							<!-- <img id="imgLoading" src="{$dir_img}loading.gif" title="" /> -->
							<br /><br /><br /><br /><br /><br /><br /><br />
							<br /><br /><br /><br /><br /><br /><br /><br />
						</div>
					</td>
				</tr>
				<!-- <tr><td class="RodapeSite">
					<div id="versao" align="center" style="margin-top: 15px;">
						<a target="_blank" href="http://www.contempory.com" class="Versao">
						BNPortal <xsl:value-of select="records/record/geral/record/versao" /> - <label message="automacao"></label>
						</a>
					</div>
				</td></tr> -->
			</table>
		</td>
		<!--<td class="BgSombraSiteDir"></td>-->
	</tr>
	<!--<tr>
		<td class="BgSombraSiteBaixoEsq"></td>
		<td class="BgSombraSiteBaixo"></td>
		<td class="BgSombraSiteBaixoDir"></td>
	</tr>-->
</table>

<!-- Div para impressao de referencias -->
<div id="impressao"></div>
</body>
</html>
    
  </xsl:template>
</xsl:stylesheet>