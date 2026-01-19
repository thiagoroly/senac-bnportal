<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  <xsl:template match="/">
    <xsl:variable name="dir_doc" select="records/geral/dir_doc" />
    <xsl:variable name="dir_img" select="records/geral/dir_img" />
    <xsl:variable name="dir_xsl" select="records/geral/dir_xsl" />
    <xsl:variable name="dir_js"  select="records/geral/dir_js"  />
    <xsl:variable name="dir_css" select="records/geral/dir_css" />
    <xsl:choose>
      <!-- Se ocorrer erro faça -->
      <xsl:when test="records/geral/erro != ''">
        <xsl:apply-templates select="records/geral/erro"/>
        
      </xsl:when>
      <!-- Se não ocorrer erro faça -->
      <xsl:otherwise>
        <!-- Conteudo da pagina -->
        <table width="80%" cellspacing="0" cellpadding="0" align="center">
          <tr>
            <td class="tdTabin" align="center">
			<table width="600" cellspacing="0" cellpadding="0">
	  	  <tr>
			<td width="254" align="center"><a href="http://www.copere.com" target="_blank"><img src="{$dir_img}Logo-Copere.gif" hspace="8" vspace="8" border="0"/></a></td>
			<td width="344" class="tdTabin"><b>COPERE - Consórcio de Periódicos Eletrônicos</b><br/>
Consórcio que reúne universidades e faculdades particulares, sob a coordenação do Senac, com o objetivo de contribuir para o desenvolvimento da pesquisa, através da aquisição cooperativa de bases de dados referenciais e de textos completos de periódicos científicos, ambos eletrônicos, cujo uso será compartilhado pela comunidade científica dessas instituições.</td>
  </tr>
 			<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center"><a href="http://www.sp.senac.br/" target="_blank"><img src="{$dir_img}Logo-Periodicos.gif" hspace="8" vspace="8" border=""/></a></td>
			<td class="tdTabin"><b>CAPES - Consórcio de Periódicos Eletrônicos</b><br/>
Periódicos Eletrônicos do Portal da CAPES (Coordenação de Aperfeiçoamento de Pessoal de Nível Superior) com acesso liberado ao Senac.</td>
</tr>
			<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center"><a href="http://www.sp.senac.br/jsp/default.jsp?newsID=a6081.htm&amp;testeira=386&amp;sub=1" target="_blank"><img src="{$dir_img}Logo-EBooks.gif" hspace="8" vspace="8" border="0"/></a></td>
			<td class="tdTabin"><b>E-Books - Livros Eletrônicos</b><br/>
Acesso a mais 3.800 títulos de livros eletrônicos nas áreas de Sistemas de Informação, Ciência da Computação, Turismo e Hotelaria pelos sistemas netLibrary , Safari Tech Books Online e Thomson Gale.</td>
</tr>
			<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center"><a href="http://www.gedweb.com.br/senac" target="_blank"><img src="{$dir_img}Logo-GedWeb.gif" hspace="8" vspace="8" border="0"/></a></td>
			<td class="tdTabin"><b>ABNT - Associação Brasileira de Normas Técnicas</b><br/>
O sistema permite busca e pesquisa ao acervo de Normas Técnicas Brasileiras (NBRs) e Mercosul (NMs). A busca pode ser feita pelo número da norma, por assunto ou por comitê da ABNT. Para ter acesso a lista de normas adquiridas pelo Senac, é preciso clicar no termo "Digital possuída". Lembre-se de cadastrar e-mail e senha para a utilização de impressões.</td>
</tr>
			<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center"><a href="http://www.usefashion.com" target="_blank"><img src="{$dir_img}Logo-UseFashion.gif" hspace="8" vspace="8" border="0"/></a></td>
			<td class="tdTabin"><b>UseFashion - Maior Portal de Pesquisa e Informações Estratégicas de Moda</b><br/>
Portal de acesso a um sistema de busca e pesquisa de informação estratégica na área de moda. Disponível para consulta nas Unidades Senac Santa Cecília, Senac Lapa Faustolo e Biblioteca do Campus Santo Amaro.</td>
</tr>
			<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center"><a href="http://comut.ibict.bi/comut" target="_blank"><img src="{$dir_img}Logo-Comut.gif" hspace="8" vspace="8" border="0"/></a></td>
			<td class="tdTabin"><b>COMUT - Programa de Comutação Bibliográfica</b><br/>
O Programa de Comutação Bibliográfica (COMUT) criado em 1980 pelo Ministério da Educação, permite às comunidades acadêmicas e de pesquisa o acesso a documentos em todas as áreas do conhecimento, por meio de cópias de artigos de revistas técnico-científicas, teses e anais de congressos, exclusivamente para fins acadêmicos e de pesquisa, respeitando-se rigorosamente a Lei de Direitos Autorais.<br/> 
<a href="http://comut.ibict.br/comut/help/ajuda.htm" target="_blank">Clique aqui</a> para saber como utilizar o COMUT.
</td>
</tr>
</table>
</td>
          </tr>
        </table>
        <br />
        <!-- Conteudo da pagina -->
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
</xsl:stylesheet>
