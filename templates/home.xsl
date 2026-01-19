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

	<xsl:choose>
      <!-- Se ocorrer erro faça -->
      <xsl:when test="records/record/geral/record/erro != ''">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <!-- Se não ocorrer erro faça -->
      <xsl:otherwise>
      	
      	<!-- Conteudo da pagina -->
      
 		  <table width="80%" cellspacing="0" cellpadding="0" align="center">
        	<tr>
		  	  <td class="tdTabin"><img src="{$dir_img}homeBiblio1.jpg" hspace="8" vspace="8" align="left"/>
                Os Núcleos de Comunicação e Bibliotecas Universitárias totalizam 45 centros de informação do Senac São Paulo - equivalente a 10.056 metros quadrados - formatados para atender aos nossos clientes e também à comunidade, no Estado de São Paulo.

<p>As portas estão abertas para quem deseja realmente solidificar o conhecimento a fim de se tornar mais competitivo e de se posicionar no mercado de trabalho.</p><br/>

<img src="{$dir_img}homeBiblio2.jpg" hspace="8" vspace="8" align="right"/><p>É nesse sentido que os acervos bibliográficos, à sua disposição, chegam a mais de 120 mil volumes.
Esta quantidade se apresenta em vários formatos e ganha ainda mais importância pelo seu grau de atualização e modernidade. As prateleiras estão sendo ocupadas permanentemente com as novidades que o mercado lança nas áreas contemporâneas em que o Senac atua: jornalismo, fotografia, publicidade, cinema, design de multimídia, informática, moda, saúde, terceiro setor, turismo, hotelaria, gastronomia, meio ambiente, educação, idiomas, administração e negócios. Áreas, portanto, que vislumbram uma oportunidade no mercado de trabalho.</p>

<p>Para entrar em contato com esse universo, você pode visitar, fisicamente, os núcleos e bibliotecas e dispor de toda informação.</p>

<p>Não importa como, esteja sempre por perto e aproveite o nosso acervo.</p>

<p>Seja bem-vindo.</p>

<b>Horário de atendimento </b><br/>
Biblioteca Campus Santo Amaro: <br/>
Segunda a Sexta-feira das 7:30 às 22h<br/>
Sábados das 8 às 17h <br/>
Av.. Engenheiro Eusébio Stevaux, 823 CEP 04696-000  <br/>
Tel.: (11) 5682-7458 / 7459 / 7453  <br/>
E-mail: <a href="mailto:campussantoamaro.biblioteca@sp.senac.br">campussantoamaro.biblioteca@sp.senac.br</a>

          	  </td>
			</tr>
		  </table>
		  <br />
		  
		  <!-- Conteudo da pagina -->
		  
	  </xsl:otherwise>		 
    </xsl:choose>

       
  </xsl:template>
</xsl:stylesheet>
