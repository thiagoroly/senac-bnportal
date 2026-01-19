<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:include href="paginacao.xsl"/>
  <xsl:include href="filtro_letras.xsl"/>
  <xsl:include href="filtro_listas.xsl"/>
  
  
  <!-- Identidade Visual -->
  <xsl:template match="anexos" mode="id_visual">
	<!-- Variaveis -->
	<xsl:variable name="dir_doc" select="./parent::record/parent::group/parent::record/parent::obras/parent::record/geral/record/dir_doc" />
	<xsl:variable name="dir_img" select="./parent::record/parent::group/parent::record/parent::obras/parent::record/geral/record/dir_img" />
	<xsl:variable name="varlogado" select="./parent::record/parent::group/parent::record/parent::obras/parent::record/geral/record/logado" />

	<xsl:for-each select="record">
	       <div class="contRefFotos div-titulo-ebook">
		      <img src="{$dir_doc}{caminho_thumb}" class="RefFotos" />
		   </div>
	</xsl:for-each>
  </xsl:template>
  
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
    <xsl:variable name="varurl_pag_ant" select="records/record/geral/record/url_pag_ant" />
    <xsl:variable name="varurl_pag_pro" select="records/record/geral/record/url_pag_pro" />
    <xsl:variable name="varurl_pag_pri" select="records/record/geral/record/url_pag_pri" />
    <xsl:variable name="varurl_pag_ult" select="records/record/geral/record/url_pag_ult" />
    <xsl:variable name="varexp" select="records/record/geral/record/exp" />
	
    <br />
    <xsl:choose>
      <xsl:when test="count(records/record/obras) = 0">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>
         <xsl:for-each select="records/record/obras/record/group">
			<div>
			    <div class="div-disciplina-ebook" onclick="abreFechaPasta('{record/cod_disciplina}')"> 
				   <input type="image" src="{$dir_img}pastaAberta.gif" id="img{record/cod_disciplina}" border="0" />
				   <xsl:value-of select="@nome_curso"/>
				</div>   
				
                <div class="carrossel-ebook" id="sub{record/cod_disciplina}"> 
				   <xsl:for-each select="record">
				      <xsl:variable name="titulo" select="titulo" />
					  <xsl:variable name="fonte_origem" select="fonte_origem" />
					  <xsl:variable name="nome_curso" select="nome_curso" />
					  <a href="ebook?resid={$fonte_origem}" target="_blank" title="{$nome_curso}" style="text-decoration:none">
						  <div>
							 <xsl:choose>
								<xsl:when test="anexos/record/id_visual = 1">
								   <xsl:apply-templates select="anexos" mode="id_visual"/> 
								   <div style="width:90px"><label class="div-titulo-ebook"><xsl:value-of select="$titulo"/></label></div>
								</xsl:when>
								<xsl:otherwise>
								   <div class="contRefFotos div-titulo-ebook"><img src="{$dir_img}refSemIdVisual.gif" width="100" height="120" class="RefFotos"  /></div>
								   <div style="width:90px"><label class="div-titulo-ebook"><xsl:value-of select="$titulo"/></label></div>
								</xsl:otherwise>
							 </xsl:choose>	
						  </div>
					  </a>
                   </xsl:for-each>					
				</div>

		   </div>
	     </xsl:for-each>
      </xsl:otherwise>
    </xsl:choose>
    <br />
  </xsl:template>
</xsl:stylesheet>
