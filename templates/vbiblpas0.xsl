<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:include href="paginacao.xsl"/>
  <xsl:include href="filtro_letras.xsl"/>
  <xsl:include href="filtro_listas.xsl"/>
    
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
	<xsl:variable name="geral" select="records/record/geral/record" />
	<xsl:variable name="dir_doc" select="$geral/dir_doc" />
    <xsl:variable name="dir_img" select="$geral/dir_img" />
    <xsl:variable name="dir_xsl" select="$geral/dir_xsl" />
    <xsl:variable name="dir_js"  select="$geral/dir_js"  />
    <xsl:variable name="dir_css" select="$geral/dir_css" />

    <xsl:variable name="varalias" select="$geral/alias" />
    <xsl:variable name="varurl_pag_ant" select="$geral/url_pag_ant" />
    <xsl:variable name="varurl_pag_pro" select="$geral/url_pag_pro" />
    <xsl:variable name="varurl_pag_pri" select="$geral/url_pag_pri" />
    <xsl:variable name="varurl_pag_ult" select="$geral/url_pag_ult" />
	<xsl:variable name="varexp" select="$geral/exp" />

	<xsl:variable name="lcletters">abcdefghijklmnopqrstuvwxyz</xsl:variable>
	<xsl:variable name="ucletters">ABCDEFGHIJKLMNOPQRSTUVWXYZ</xsl:variable>

	<!-- Novo modelo de paginacao.xsl //-->

	<xsl:variable name="url">?acao=<xsl:value-of select="translate($geral/acao, $ucletters, $lcletters)"/>&amp;alias=<xsl:value-of select="$varalias"/></xsl:variable>
	<xsl:variable name="params">'vbiblpas0', '<xsl:value-of select="translate($geral/acao, $ucletters, $lcletters)"/>', true, <xsl:choose><xsl:when test="$geral/acao = 'INTERESSES'">cty.interesse.onCarregadoInteresses</xsl:when><xsl:otherwise>cty.interesse.onCarregadoInteressesUsuario</xsl:otherwise></xsl:choose></xsl:variable>
		
	<xsl:variable name="paginacao">
		<xsl:call-template name="paginacao">
		    <xsl:with-param name="geral" select="$geral"/>
		    <xsl:with-param name="params" select="$params"/>		    
		</xsl:call-template>
	</xsl:variable>
	<!-- Novo modelo de paginacao.xsl //-->
	
	<!-- Novo modelo de filtro_listas.xsl //--> 
	<xsl:call-template name="filtro_listas">
		<xsl:with-param name="label"><label message="assuntos"></label></xsl:with-param>
		<xsl:with-param name="exp" select="$varexp"/>
	    <xsl:with-param name="url" select="$url"/>
	    <xsl:with-param name="params" select="$params"/>
	</xsl:call-template>
	<!-- Novo modelo de filtro_listas.xsl //-->

	<!-- Novo modelo de filtro_letras.xsl //-->
	<xsl:call-template name="filtro_letras">
	    <xsl:with-param name="url" select="$url"/>
	    <xsl:with-param name="params" select="$params"/>
	</xsl:call-template>
    <!-- Novo modelo de filtro_letras.xsl //-->
	
    <table cellspacing="2" cellpadding="3" align="center" width="100%">
      <tr class="CabecResul">
        <td>
        	<!-- Novo modelo de paginacao.xsl //-->
			<xsl:copy-of select="$paginacao" />
          	<!-- Novo modelo de paginacao.xsl //-->
        </td>
      </tr>
      <tr class="MioloResul">
        <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
            <tr class="TrResul">
              	<td>
              		
              		<div id="list_drag_back" class="list_drag_back" align="left">
              			<xsl:if test="$geral/acao = 'INTERESSES'">
							<xsl:attribute name="id">list_drop_back</xsl:attribute>
							<xsl:attribute name="class">list_drop_back</xsl:attribute>
						</xsl:if>
						<ul id="ajax_list_drag" class="ajax_list">
							<xsl:if test="$geral/acao = 'INTERESSES'">
								<xsl:attribute name="id">ajax_list_drop</xsl:attribute>
							</xsl:if>
									
							<xsl:choose>
						      <xsl:when test="count(records/record/obras) = 0">
						      	<div class="Expressao" style="padding:20px 0;width:630px">
						      	  <xsl:choose>
						      		<xsl:when test="$geral/exp">Seu filtro não retornou nenhum resultado.</xsl:when>
						      		<xsl:otherwise><xsl:value-of select="$geral/erro"/></xsl:otherwise>
						      	  </xsl:choose>
						        </div>						        
						      </xsl:when>
						      <xsl:otherwise>
															  
							  	<xsl:for-each select="records/record/obras/record">
									<li id="{codigo}" class="list_item_drag">
										<xsl:if test="$geral/acao = 'INTERESSES'">
											<xsl:attribute name="class">list_item_drop</xsl:attribute>
										</xsl:if>
										<span class="LinksLista"><xsl:value-of select="termo"/></span>
									</li>
							  	</xsl:for-each>
							  	
						  	  </xsl:otherwise>
    						</xsl:choose>
						</ul>
					</div>                 		                  	
					
             	</td>
            </tr>
          </table></td>
      </tr>
      <tr class="RodapeResul">
        <td>
        	<!-- Novo modelo de paginacao.xsl //-->
			<xsl:copy-of select="$paginacao" />
          	<!-- Novo modelo de paginacao.xsl //-->
        </td>
      </tr>
    </table>
      
    <!-- =============MIOLO fim========================================== -->
	
  </xsl:template>
</xsl:stylesheet>
