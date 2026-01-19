<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  <xsl:template match="/">
  
  <xsl:variable name="dir_doc" select="records/record/geral/record/dir_doc" />
  <xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl" />
    <xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />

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
			<td class="tdTabin" align="center"><b>Como fazer uma busca mais eficiente?</b> 

<p>Para fazer uma busca mais eficiente, o BNPortal possui, além dos campos específicos para determinadas informações como material, autor, título, editor, assunto, tema livre e idioma, operadores de busca que ajudam a você informar exatamente o que está procurando.</p> 

<p><b>O que são os operadores de busca?</b></p> 

<p>Os operadores de busca são símbolos que você deve utilizar para informar os critérios da consulta do BNPortal. Com eles você diz exatamente o que quer e o que não quer que apareça como resultado.</p> 

<p><b>Busca por Remissivas?</b></p>  

<p>Para busca por remissivas utilizar aspas (")<br/>
Ex.: "Casamento" ver matrimônio</p>

<p>Veja abaixo a tabela dos operadores de busca que o BNPortal suporta:</p>
</td>
	  	  </tr>
		</table>
		<br />
		<table width="80%" cellspacing="0" border="0" cellpadding="2" align="center">
	  	  <tr class="tdTabin">
			<td align="center"><b>Oper.</b></td>
			<td align="center"><b>Sign.</b></td>
			<td><b>Exemplo</b></td>
			<td><b>Resultado</b></td>
	  	  </tr>
		  <tr class="tdTabin" bgcolor="#EFEFEF">
			<td align="center">+</td>
			<td align="center">OU</td>
			<td>água + solo</td>
			<td>tenha água, solo ou os dois</td>
	  	  </tr>
		  <tr class="tdTabin">
			<td align="center">^</td>
			<td align="center">NÃO</td>
			<td>água ^ solo</td>
			<td>tenha água e não tenha solo</td>
	  	  </tr>
		  <tr class="tdTabin" bgcolor="#EFEFEF">
			<td align="center">*</td>
			<td align="center">E</td>
			<td>água * solo</td>
			<td>tenha água e solo</td>
	  	  </tr>
		  <tr class="tdTabin">
			<td align="center">$</td>
			<td align="center"></td>
			<td>educ$</td>
			<td>que tenha palavras iniciadas por educ</td>
	  	  </tr>
		  <tr class="tdTabin" bgcolor="#EFEFEF">
			<td align="center">/</td>
			<td class="tdTabin" align="center"></td>
			<td>água/autor</td>
			<td>que tenha água no campo autor</td>
	  	  </tr>
		  <tr class="tdTabin">
			<td align="center">""</td>
			<td align="center"></td>
			<td>"água no solo"</td>
			<td>que tenha a frase água no solo</td>
	  	  </tr>
		</table>
		<br />

        <table width="80%" cellspacing="0" cellpadding="0" align="center">
	  	  <tr>
			<td class="tdTabin" align="center">		
		     <p><b>Renovação</b></p>
  		     <p>Procedimento de extensão do prazo de empréstimo realizado.</p>
	         <p>Necessário fazer login no Portal.</p>
             <p>Não será atendida sob as seguintes condições:</p>
             
			 1- Permitindo até 3 renovações consecutivas<br />
			 2- Limite excedido de solicitações.<br />
             3- Pendência de atraso.<br />
             4- Pendência de multa.<br />
			</td>
		  </tr>
		</table>
		<br />  	   

        <table width="80%" cellspacing="0" cellpadding="0" align="center">
	  	  <tr>
			<td class="tdTabin" align="center">		
		     <p><b>Reserva</b></p>
  		     <p>É uma solicitação de título em que todos exemplares estejam emprestados no momento e tem como objetivo prever uma retirada futura.</p>
	         <p>Necessário fazer login no Portal.</p>
             <p>Não será atendida sob as seguintes condições:</p>
			 1- Exemplar disponível no acervo.<br />
			 2- Pendência de atraso.<br />
             3- Pendência de multa.<br />
             4- Títulos de outras unidades do Senac.<br /> 
             <p>Por exemplo, os usuários matriculados da Unidade Tiradentes não podem reservar livros da Unidade Tatuapé e vice-versa. </p>
             
             <p>Para saber mais <a href="{$dir_xsl}TutorialReservaRenovacao-22-04.pdf" target="_blank">clique aqui</a>!</p>
             
             <p><b>Empréstimo entre bibliotecas Senac - SP</b></p>
             
             <p>Para solicitar um título de outra unidade, utilizar o formulário de Empréstimo entre Bibliotecas  (<font size="4"><a href="{$dir_xsl}formulario_empretimos_biblioteca.doc?v=1" target="_blank">disponível aqui</a></font>) e entregar no balcão de atendimento de sua unidade.  </p>
			                                                                                                                                                                                                                                            
			 <p>Leia com atenção as instruções abaixo, em caso de dúvidas entre em contato com a biblioteca responsável pelo material que você deseja consultar, reservar ou renovar. <font size="4"><a href="  http://www.sp.senac.br/jsp/login/default.jsp?template=1778.dwt&amp;testeira=1782" target="_blank">Clique aqui</a></font>.  </p>  
             
<p><b>Empréstimo entre bibliotecas Externas (inclusive de outros Senac)</b></p>

Condições do empréstimo para Instituição Solicitante
<ul>
<li>Instituições conveniadas (estamos abertos a novos convênios)</li>
<li>Solicitante - apresentar formulário de empréstimo entre bibliotecas da instituição solicitante. Este documento deverá estar assinado e carimbado (com CRB do bibliotecário responsável). </li>
<li>Aceitamos pedidos através do e-mail, desde que a biblioteca solicitante esteja previamente cadastrada em nosso sistema.</li>
</ul>


<p><b>Dados necessários para cadastro de bibliotecas</b></p>

<p>Cadastramento</p>

<p>Biblioteca solicitante deve enviar e-mail oficial com os seguintes dados:</p>

	(a) Nome completo da Instituição Mantenedora<br />
	(b) Nome completo da biblioteca<br />
	(c) Nome do bibliotecário responsável (com número de CRB)<br />
	(d) Endereço (logradouro, CEP, cidade, estado)<br />
	(e) Número do CNPJ da instituição mantenedora<br />
	(f) Contato (telefone, e-mail)

			</td>
		  </tr>
		</table>  	   
		
		
		<!-- Conteudo da pagina -->
	
  	  </xsl:otherwise>
	</xsl:choose>

       
  </xsl:template>
</xsl:stylesheet>
