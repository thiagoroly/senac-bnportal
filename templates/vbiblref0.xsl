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
    <xsl:variable name="varalias" select="records/record/geral/record/alias" />
	<xsl:variable name="varexpList">
		<xsl:for-each select="records/record/geral/record/exp/record">
			<xsl:text>&amp;exp[]=</xsl:text><xsl:value-of select="valor"/>
		</xsl:for-each>		
	</xsl:variable>
	<xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
	<xsl:variable name="varexp_default" select="records/record/geral/record/exp_default" />
	

	  <xsl:for-each select="records/record/refinar_busca/record">
			<table cellpadding="0" cellspacing="0" border="0" width="100%">
			  <tbody>
			  <tr>
			  	<td class="Destaque" style="padding:4px;"><!--nowrap="nowrap"-->
			  	  <xsl:value-of select="nome"/>
			  	</td>
			  </tr>
			  <tr>
			  	<!--nowrap="nowrap"-->
			  	<td valign="top">
	      		  <xsl:for-each select="consultas/record">
	      			
					<!-- Ordernar por Total -->
	      			<xsl:sort select="total" order="descending" data-type="number"/>

					<div class="ResulImpar" style="padding:4px;">
					  <xsl:attribute name="class">
						  <xsl:choose>
						  	<xsl:when test="position() mod 2 = 0">ResulPar</xsl:when>
							<xsl:otherwise>ResulImpar</xsl:otherwise>
						  </xsl:choose>
					  	  <xsl:if test="position() > 5"> consultas</xsl:if>
					  </xsl:attribute>
					  <!-- Não mostra caso for maior que 5 -->
					  <xsl:if test="position() > 5">
					  	<xsl:attribute name="style">
					  	  padding:4px;display:none;
					  	</xsl:attribute>
					  </xsl:if>
	
					  
					  <img style="margin:2px;margin-right:5px;" src="{$dir_img}SetImg.gif"/>
					  <a class="LinksLista" href="javascript:void(0)" onclick="ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;cod_consult={cod_consult}{$varexpList}&amp;exp[]='+escape('{exp}')+'&amp;exp_default={$varexp_default}', 'vbibltit0', 'Resp', true, onCarregadoBusca )">
					    <xsl:if test="total = 0">	
						  <xsl:attribute name="href">javascript:void(0)</xsl:attribute>
						</xsl:if>
						<xsl:if test="string-length(nome) &gt; 16">
							<xsl:attribute name="title"><xsl:value-of select="nome"/></xsl:attribute>
							<xsl:attribute name="alt"><xsl:value-of select="nome"/></xsl:attribute>
						</xsl:if>
					  	<xsl:value-of select="substring(nome,1,16)"/><xsl:text> (</xsl:text><xsl:value-of select="format-number(total, '#.###')"/><xsl:text>)</xsl:text>
					  </a>
					  
				 	</div>
				</xsl:for-each>
			  </td>
			</tr>
			<tr style="height:2px;">
				<td></td>
			</tr>
			<tr class="RodapeResul">
		        <td align="right" style="padding:4px;">
		        	<xsl:if test="count(consultas/record) &lt; 6">
						<xsl:attribute name="style">height:6px</xsl:attribute>
					</xsl:if>
					<xsl:if test="count(consultas/record) > 5">
						<a href="javascript:void(0)" id="hintRefinarBusca" onclick="openMaisConsultas(this)"><label message="mais"></label> <xsl:text> »</xsl:text></a>
					</xsl:if>
				</td>
		    </tr>				
			</tbody>
			</table>
	  </xsl:for-each>
	
	
  </xsl:template>
</xsl:stylesheet>
