<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  <xsl:template match="/">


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
			<td class="tdTabin" align="center">
			Além do acervo e das instalações a Biblioteca Campus Santo Amaro oferece:
<ul>
<li>Salas de TV com acesso à programação da Rede SescSenac de Televisão, de Teleconferências e TV a cabo;</li>
<li>Salas de estudo em grupo</li>
<li>Central de impressão e cópias HP, de acordo com normas da Associação Brasileira de Direitos Reprográficos (ABDR);</li>
<li>Pesquisa em periódicos eletrônicos on-line e em CD-ROM, como EBSCO e Portal da Pesquisa, e outros;</li>
<li>Pesquisa em e-books por meio do Safari e NetLibrary;</li>
<li>Pesquisa em base de dados on-line e em CD-ROM;</li>
<li>Permuta bibliográfica para intercâmbio de informação científica no Brasil e no exterior;</li>
<li>Orientação aos usuários sobre o uso da Biblioteca e dos recursos de acesso à informação;</li>
<li>Modateca e sistema de busca Usefashion;</li>
<li>Espaço Braille;</li>
<li>Jogos Playstation II, Game Cube e X-Box ;</li>
<li>Eventos culturais e espaços para exposições empréstimo entre bibliotecas da rede e de outras instituições para alunos, docentes e funcionários;</li>
<li>Empréstimo de publicações a usuários inscritos;</li>
<li>Divulgação das publicações da Editora Senac São Paulo;</li>
<li>Disseminação seletiva da informação;</li>
<li>Consulta local livre aos materiais dos acervos;</li>
<li>Assessoria técnica em pesquisas bibliográficas;</li>
<li>Acesso local as normas ABNT - Cenweb;</li>
<li>Acesso à Internet;</li>
<li>Clipping mensal em várias áreas do conhecimento;</li>
<li>Acesso ao banco de dados bibliográficos do Senac São Paulo com acervos que abrangem um rico universo temático, que inclui comércio, serviços, formação profissional, tecnologia educacional, educação, meio ambiente, trabalho, turismo, administração, beleza, hotelaria, informática, saúde, moda, decoração, varejo, design e fotografia.</li>
</ul>
Todos os itens dos acervos, que contemplam publicações, vídeos, CD-ROMS e softwares são atualizados permanentemente.
			</td>
	  	  </tr>
		</table>
		<br />
		
		<!-- Conteudo da pagina -->
	
  	  </xsl:otherwise>
	</xsl:choose>

       
  </xsl:template>
</xsl:stylesheet>
