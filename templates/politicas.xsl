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
<p align="center"><b>Plano de Expansão e Melhoria da Biblioteca Contempory Informática</b></p>

<p>A Biblioteca Biblioteca Contempory Informática prevê uma expansão física na ordem de 80 m2 na área do acervo, que terá um crescimento informacional de 19.080 volumes.</p>

<p>A projeção do crescimento do acervo está estimada em cerca de 20% para os títulos de livros e de 28% para os exemplares. Justifica-se esse crescimento uma vez que a Instituição prevê a criação de novos cursos e habilitações.</p>

<p>Os títulos de periódicos correntes por assinatura terão um crescimento em torno de 28%, que corresponde a um mínimo de 20 títulos especializados por ano. Quanto às fitas de vídeo, o crescimento será em torno de 32%.</p>

<p>Da mesma forma, está prevista a aquisição quantitativa de CD-ROM's  e DVD's específicos para cada área, ao longo dos próximos cinco anos, o que corresponde a um percentual de crescimento em torno de 25% no qüinqüênio. </p>

<p>Em termos de recursos humanos, o recomendado pelos padrões de Bibliotecas Universitárias é de um bibliotecário e dois auxiliares de biblioteca para cada 500 alunos matriculados na Instituição. Atualmente, o número previsto está totalmente de acordo com o número inicial de matrículas previstas no projeto.</p>
 
<p>A seguir, pode ser visualizada a política de crescimento do acervo de livros, periódicos, fitas de vídeo, CD-ROMs, DVD's bem como os Recursos Humanos da Biblioteca de 2005 a 2009.</p>

<p><b>Quadro 23: Política de crescimento da Biblioteca CONTEMPORY INFORMÁTICA 2005/ 2010</b></p>

       <table width="100%" cellspacing="0" cellpadding="2" align="center">
		  <tr class="tdTabin" bgcolor="#EFEFEF">
			<td colspan="7" align="center"><b>Livros</b></td>
		  </tr>
		  <tr class="tdTabin">
            <td align="center"><b>Acervo</b></td>
		    <td align="center"><b>2005</b></td>
		    <td align="center"><b>2006</b></td>
		    <td align="center"><b>2007</b></td>
		    <td align="center"><b>2008</b></td>
		    <td align="center"><b>2009</b></td>
		    <td align="center"><b>20010</b></td>
	      </tr>
		  <tr class="tdTabin">
			<td width="12%" bgcolor="#EFEFEF">Títulos</td>
			<td width="16%" align="center" bgcolor="#EFEFEF">20%</td>
			<td width="13%" align="center" bgcolor="#EFEFEF">2.806</td>
			<td width="15%" align="center" bgcolor="#EFEFEF">3.367</td>
	  	    <td width="14%" align="center" bgcolor="#EFEFEF">4.008</td>
	  	    <td width="15%" align="center" bgcolor="#EFEFEF">4.807</td>
	  	    <td width="15%" align="center" bgcolor="#EFEFEF">5.668</td>
  	      </tr>
		  <tr class="tdTabin" bgcolor="#EFEFEF">
			<td bgcolor="#FFFFFF">Exemplares</td>
			<td align="center" bgcolor="#FFFFFF">28%</td>
			<td align="center" bgcolor="#FFFFFF">5.333</td>
			<td align="center" bgcolor="#FFFFFF">6.826</td>
	  	    <td align="center" bgcolor="#FFFFFF">8.737</td>
	  	    <td align="center" bgcolor="#FFFFFF">11.183</td>
	  	    <td align="center" bgcolor="#FFFFFF">14.314</td>
  	      </tr>
		  <tr class="tdTabin">
			<td bgcolor="#EFEFEF">Periódicos</td>
			<td align="center" bgcolor="#EFEFEF">28%</td>
			<td align="center" bgcolor="#EFEFEF">48 </td>
			<td align="center" bgcolor="#EFEFEF">61</td>
	  	    <td align="center" bgcolor="#EFEFEF">78</td>
	  	    <td align="center" bgcolor="#EFEFEF">99</td>
	  	    <td align="center" bgcolor="#EFEFEF">126</td>
  	      </tr>
		  <tr class="tdTabin">
			<td>Fitas de vídeo</td>
			<td align="center" bgcolor="#FFFFFF">32%</td>
			<td align="center" bgcolor="#FFFFFF">20 </td>
			<td align="center" bgcolor="#FFFFFF">26</td>
	  	    <td align="center" bgcolor="#FFFFFF">34 </td>
	  	    <td align="center" bgcolor="#FFFFFF">44</td>
	  	    <td align="center" bgcolor="#FFFFFF">64</td>
  	      </tr>
		  <tr class="tdTabin">
			<td bgcolor="#EFEFEF">Folhetos</td>
			<td colspan="6" align="center" bgcolor="#EFEFEF">-</td>
		  </tr>
		  <tr class="tdTabin">
            <td>DVDs</td>
		    <td align="center" bgcolor="#FFFFFF">25%</td>
		    <td align="center" bgcolor="#FFFFFF">10</td>
		    <td align="center" bgcolor="#FFFFFF"> 12</td>
		    <td align="center" bgcolor="#FFFFFF">15</td>
		    <td align="center" bgcolor="#FFFFFF">19 </td>
		    <td align="center" bgcolor="#FFFFFF">24</td>
	      </tr>
		  <tr class="tdTabin">
		    <td bgcolor="#EFEFEF">CD-ROMs</td>
		    <td align="center" bgcolor="#EFEFEF">25%</td>
		    <td align="center" bgcolor="#EFEFEF">10</td>
		    <td align="center" bgcolor="#EFEFEF">12</td>
		    <td align="center" bgcolor="#EFEFEF">15</td>
		    <td align="center" bgcolor="#EFEFEF">19</td>
		    <td align="center" bgcolor="#EFEFEF">24</td>
	      </tr>
</table>
<br />
<br />
<table width="100%" cellspacing="0" cellpadding="2" align="center">
  <tr class="tdTabin">
            <td colspan="7" align="center" bgcolor="#EFEFEF"><b>Recursos Humanos</b></td>
          </tr>

          <tr class="tdTabin">
            <td align="center"></td>
            <td align="center"><b>2005</b></td>
            <td align="center"><b>2006</b></td>
            <td align="center"><b>2007</b></td>
            <td align="center"><b>2008</b></td>
            <td align="center"><b>2009</b></td>
            <td align="center"><b>20010</b></td>
          </tr>
          <tr class="tdTabin">
            <td width="21%" bgcolor="#EFEFEF">Bachareis em Biblioteconomia</td>
            <td width="8%" align="center" bgcolor="#EFEFEF">02</td>
            <td width="11%" align="center" bgcolor="#EFEFEF">02</td>
            <td width="14%" align="center" bgcolor="#EFEFEF">02</td>
            <td width="15%" align="center" bgcolor="#EFEFEF">04</td>
            <td width="15%" align="center" bgcolor="#EFEFEF">04</td>
            <td width="16%" align="center" bgcolor="#EFEFEF">04</td>
          </tr>
          <tr class="tdTabin">
            <td bgcolor="#FFFFFF">Auxiliares de Biblioteca</td>
            <td align="center" bgcolor="#FFFFFF">04</td>
            <td align="center" bgcolor="#FFFFFF">04 </td>
            <td align="center" bgcolor="#FFFFFF">04</td>
            <td align="center" bgcolor="#FFFFFF">08</td>
            <td align="center" bgcolor="#FFFFFF">08</td>
            <td align="center" bgcolor="#FFFFFF">08</td>
          </tr>
        </table>

<p>A justificativa para a expansão está embasada na previsão da criação de novos cursos na Instituição que, sem dúvida, aumentarão os índices de freqüência, empréstimo e consulta na Biblioteca, bem como ampliação das facilidades de acesso e de modernidade na prestação de serviços e de produtos de informação.</p>
			</td>
	  	  </tr>
		</table>
		<br />
		
		<!-- Conteudo da pagina -->
	
  	  </xsl:otherwise>
	</xsl:choose>

       
  </xsl:template>
</xsl:stylesheet>
