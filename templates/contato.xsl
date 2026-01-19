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
    <xsl:variable name="alias"   select="records/record/geral/record/alias"   />
	<xsl:variable name="varversao"   select="records/record/geral/record/versao" />
	<xsl:variable name="varsaudacao">
		<xsl:if test="string-length(records/record/geral/record/nome_pessoa) != 0">
			<xsl:value-of select="records/record/geral/record/saudacao"/>, <xsl:value-of select="records/record/geral/record/nome_pessoa"/> (<xsl:value-of select="records/record/geral/record/matricula"/>).	
		</xsl:if>
	</xsl:variable>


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
<p>Leia com atenção as instruções abaixo, em caso de dúvidas entre em contato com a biblioteca responsável pelo material que você deseja consultar, reservar ou renovar. <font size="4"><a href="http://www.sp.senac.br/jsp/login/default.jsp?template=1778.dwt&amp;testeira=1782" target="_blank">Clique aqui</a></font>.  </p>

<p><b>Instruções de utilização: </b></p>

<p><b>Acesso à conta no Portal</b></p>

<p>Inserir login e senha.</p>

<p><b>Problemas de acesso?</b></p>

<blockquote>
1- Rever digitação, letras maiúsculas e minúsculas.<br />
2 -Se persistir problema <font size="4"><a href="http://www.sp.senac.br/jsp/default.jsp?newsID=a13118.htm&amp;unit=CNAL" target="_blank">clique aqui</a></font>
</blockquote>

<p><b>Renovação</b></p>

<p>É uma solicitação de extensão do prazo de empréstimo realizado.</p>

<p>Necessário fazer login no Portal.</p>

<p>Não será atendida sob as seguintes condições:</p>
<blockquote>
1- Limite excedido de solicitações. <br />
2- Pendência de atraso. <br />
3- Pendência de multa.
</blockquote>

<p><b>Reserva</b></p>

<p>É uma solicitação de título em que todos exemplares estejam emprestados no momento. </p>

<p>Necessário fazer login no Portal.</p>

<p>Não será atendida sob as seguintes condições:</p>
<blockquote>

1- Exemplar disponível no acervo.<br />
2- Pendência de atraso.<br />
3- Pendência de multa.<br />
4- Títulos que não sejam em formato de livros.<br />
5- Títulos de outras unidades do Senac. 
</blockquote>

<p>Por exemplo, os usuários matriculados da Unidade Tiradentes não podem reservar livros da Unidade Tatuapé e vice-versa. Para solicitar um título de outra unidade, utilizar o formulário de Empréstimo entre Bibliotecas (<font size="4"><a href="http://host.contempory.com/bnportal/senacsp/imagens/SenacSPFormEEB.pdf" target="_blank">disponível aqui</a></font>) e entregar no balcão de atendimento de sua unidade. </p>


</td>
	  	  </tr>
		</table>
		<br />
		
		<!-- Conteudo da pagina -->
	
  	  </xsl:otherwise>
	</xsl:choose>

       
  </xsl:template>
</xsl:stylesheet>
