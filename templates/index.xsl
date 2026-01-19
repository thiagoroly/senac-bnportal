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
	<xsl:variable name="tem_ebook"   select="records/record/geral/record/tem_ebook" />
	<xsl:variable name="varsaudacao">
		<xsl:if test="string-length(records/record/geral/record/nome_pessoa) != 0">
			<xsl:value-of select="records/record/geral/record/saudacao"/>, <xsl:value-of select="records/record/geral/record/nome_pessoa"/> (<xsl:value-of select="records/record/geral/record/matricula"/>).	
		</xsl:if>
	</xsl:variable>
    
<html>
<head>
	<meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
	<title>BNPortal - Carregando...</title>
	<link href="{$dir_img}favicon.png?v=1" rel="shortcut icon"/>
	<link href="{$dir_css}Styles.css?vrs={$varversao}" rel="stylesheet" type="text/css" />
	<link href="{$dir_css}lightbox.css?vrs={$varversao}" rel="stylesheet" type="text/css" />
	<link href="{$dir_css}myMonitor.css?vrs={$varversao}" rel="stylesheet" type="text/css" />	
	<link href="{$dir_css}slick.css?vrs={$varversao}" rel="stylesheet" type="text/css" />	
	<link href="{$dir_css}slick-theme.css?vrs={$varversao}" rel="stylesheet" type="text/css" />	
	<link href="{$dir_css}print.css?vrs={$varversao}" rel="stylesheet" media="print" type="text/css" />
    <link href="{$dir_css}CustomStyles.css?vrs={$varversao}" rel="stylesheet" type="text/css" />
	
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
	<!-- Cty 2.03.3 -->
	<script type="text/javascript" src="{$dir_js}lib/cty.js?vrs={$varversao}"></script>	
	<script type="text/javascript" src="{$dir_js}lib/XMLProcessor.js?vrs={$varversao}"></script>
	<!-- Miscelanios -->
	<script type="text/javascript" src="{$dir_js}getUrl.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}onLoad.js?vrs={$varversao}.1"></script>
	<script type="text/javascript" src="{$dir_js}CtyNavSet.js?vrs={$varversao}"></script>			
	<script type="text/javascript" src="{$dir_js}menu.js?vrs={$varversao}"></script>	
	<script type="text/javascript" src="{$dir_js}xmlXslToHtml.js?vrs={$varversao}.1"></script>	
	<script type="text/javascript" src="{$dir_js}consulta.js?vrs={$varversao}"></script>	
	<script type="text/javascript" src="{$dir_js}consultaMec.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}teclado.js?vrs={$varversao}"></script>	
	<script type="text/javascript" src="{$dir_js}subdir.js?vrs={$varversao}"></script>			
	<script type="text/javascript" src="{$dir_js}check.js?vrs={$varversao}?vrs=1"></script>			
	<script type="text/javascript" src="{$dir_js}titulos.js?vrs={$varversao}.1"></script>			
	<script type="text/javascript" src="{$dir_js}getXmlXsl.js?vrs={$varversao}"></script>				
	<script type="text/javascript" src="{$dir_js}agrupaInteresse.js?vrs={$varversao}"></script>	
	<script type="text/javascript" src="{$dir_js}solicitacao.js?vrs={$varversao}"></script>		
	<script type="text/javascript" src="{$dir_js}login.js?vrs={$varversao}"></script>	
	<script type="text/javascript" src="{$dir_js}volume.js?vrs={$varversao}"></script>		
	<script type="text/javascript" src="{$dir_js}timer.js?vrs={$varversao}"></script>				
	<script type="text/javascript" src="{$dir_js}backButton.js?vrs={$varversao}"></script>					
	<script type="text/javascript" src="{$dir_js}busca.js?vrs={$varversao}"></script>						
	<script type="text/javascript" src="{$dir_js}imagens.js?vrs={$varversao}"></script>							
	<script type="text/javascript" src="{$dir_js}dadosCompletos.js?vrs={$varversao}"></script>								
	<script type="text/javascript" src="{$dir_js}colecao.js?vrs={$varversao}"></script>	
	<script type="text/javascript" src="{$dir_js}localizacao.js?vrs={$varversao}"></script>
	<script type="text/javascript" src="{$dir_js}disponibilidade.js?vrs={$varversao}"></script>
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
	<script type="text/javascript" src="{$dir_js}base64.js?vrs={$varversao}"></script>	
	
	<!-- jQuery 1.12.3 -->
	<script type="text/javascript" src="{$dir_js}lib/jquery.min.js?vrs={$varversao}.1"></script>	
	<script>jQuery.noConflict();</script>
	
	<script type="text/javascript" src="{$dir_js}src/slick.min.js?vrs={$varversao}"></script>
	
	<!--
	<script type="text/javascript" src="{$dir_js}src/jcarousellite.js?vrs={$varversao}"></script>
    <script type="text/javascript" src="{$dir_js}src/carrossel.js?vrs={$varversao}"></script>	
	-->
	
</head>

<body class="BgSite">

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
<!-- Login da Instituição -->
<input type="hidden" id="login_instituicao" value="{$varlogin_instituicao}" />
<!-- Redirect TimeOut -->
<input type="hidden" id="redirect_timeout" value="{records/record/geral/record/redirect_timeout}" />
<!-- Redirect TimeOut -->
<input type="hidden" id="language" value="{$language}" />
<!-- Tem ebook -->
<input type="hidden" id="tem_ebook" value="{$tem_ebook}" />

<!-- Responsável imagem de carregar no meio da tela -->
<div id="carregando"></div>

<!-- Responsável pelo texto de saudacao -->
<div id="saudacao" style="display:none"><xsl:value-of select="$varsaudacao"/></div>

<table cellpadding="0" cellspacing="0" border="0" align="center" width="100%" id="content">
	<tr>
		<td>
			<table cellpadding="0" cellspacing="0" border="0" class="BordaSite" width="100%">
				<tr>
					<td class="Menu">
						<!-- Inicio de Menu -->
						<table class="Menu_tab" cellspacing="0" cellpadding="0">
							<tr align="center">
						   		<td>
									<div id="menuCreate"><div class="carregandoMenu"><img align="ABSMIDDLE" src="{$dir_img}loadingMenu.gif" title="" /> <label message="carregando">Carregando...</label></div></div>
								</td> 
							</tr>
						</table>
						<!-- Fim de Menu -->				
					</td>
				</tr>				
				<tr>
					<td class="MioloSite" align="center">
						<!--<img id="imgTitulo" src="{$dir_img}titCarregando.gif" class="Titulo" title="" style="display:none"/>-->
						
							<table cellpadding="0" cellspacing="0" border="0" width="98%">
								<tr>
									<td style="width: 501px;">
										<div id="imgTitulo" class="Titulo"><label message="carregando">Carregando...</label></div>
									</td>
									<td class="imgLinhaTitulo">
										<img src="{$dir_img}refTransparente.gif" />				
									</td>
								</tr>
							</table>
						
						<div id="Resp" align="center">
							<!-- <img id="imgLoading" src="{$dir_img}loading.gif" title="" /> -->
							<br /><br /><br /><br /><br /><br /><br /><br />
							<br /><br /><br /><br /><br /><br /><br /><br />
						</div>
						
						<table cellpadding="0" cellspacing="0" border="0" width="98%">
								<tr>
									<td style="width: 421px;">
										<img id="imgTitVoltar" src="{$dir_img}titLinha.gif" title="" class="Voltar" onclick="ctygBackPag();" />
									</td>
									<!--
									<td style="width: 255px;">
									   <a href="javascript:ctygNextPag('?acao=geral&amp;uv=vbibltip1:tipos:descricao;vbiblsenacuni0:unidades:nome_unidade;vbiblidi0:idiomas:nome;vbiblaco0:areas:nome&amp;alias=geral', 'consulta', 'Resp', true, onCarregadoConsulta)"> 
									      <img id="imgTitNovaPesquisa" src="{$dir_img}titNovaPesquisa.gif" title="" class="Voltar" />
									   </a>	  
									</td> 
                                    -->									
									<td class="imgLinhaRodape">
										<img src="{$dir_img}refTransparente.gif" />				
									</td>
								</tr>
							</table>						
						
					</td>
				</tr>
				<tr><td class="RodapeSite">
					<div id="versao" align="center" style="margin-top: 15px;">
						<a target="_blank" href="http://www.contempory.com" class="Versao">
						BNPortal <xsl:value-of select="records/record/geral/record/versao" /> - <label message="automacao"></label>
						</a>
					</div>
				</td></tr>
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
