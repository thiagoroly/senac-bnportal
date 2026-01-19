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
			<p><img src="{$dir_img}ImgRegula.jpg" hspace="8" vspace="8" align="left"/>Prezado usuário,</p>

<p>Você está em uma das três bibliotecas do Centro Universitário Senac, que, com as demais 46 bibliotecas das unidades da rede do Senac São Paulo, formam um conjunto equivalente a mais de 10 mil metros quadros formatados para atender aos nossos clientes e também à comunidade, no Estado de São Paulo.</p>

<p>As portas estão abertas para quem deseja realmente solidificar o conhecimento, a fim de se tornar mais competitivo e de se posicionar no mercado de trabalho. É nesse sentido que os acervos bibliográficos, à sua disposição, chegam a mais de 150 mil volumes. Este material apresenta-se em vários formatos e ganha ainda mais importância pelo seu grau de atualização e modernidade. As prateleiras estão sendo ocupadas permanentemente, com as novidades que o mercado lança nas áreas contemporâneas em que o Senac atua: jornalismo, fotografia, publicidade, cinema, design de multimídia, informática, moda, saúde, terceiro setor, turismo, hotelaria, gastronomia, meio ambiente, educação, idiomas, administração e negócios.</p>

<p>Áreas, portanto, que vislumbram uma oportunidade no mercado de trabalho. Para entrar em contato com esse universo, você pode visitar, fisicamente, as bibliotecas e dispor de toda informação. Outra forma de ter contato com isso tudo é acessar o catálogo on-line. Não importa como, esteja sempre por perto e aproveite o nosso acervo.</p>

<p>Seja bem-vindo!</p>

<b>Acesso </b>
<ul> 
<li> A consulta ao acervo e o acesso às estantes estão disponíveis a toda comunidade; </li>
<li>A recolocação do material bibliográfico consultado nas estantes é feita apenas por funcionários da biblioteca; </li>
<li>O empréstimo do material bibliográfico só é permitido aos inscritos na Biblioteca e mediante a apresentação da carteira de identificação; </li>
</ul>

Ficam à disposição apenas para consulta, nas instalações da biblioteca, obras de referência como: 
<ul>
<li>enciclopédias, dicionários, atlas, trabalhos de alunos; </li>
<li>periódicos correntes, publicações temporariamente reservadas para uso em disciplinas, obras raras ou </li>
<li>especiais, obras de valor histórico, novas aquisições em exposição, títulos em software e cd-rom;</li>
<li>As obras didáticas destinadas ao uso exclusivo do corpo docente não ficam disponíveis para consulta; </li>
<li>Bolsas, sacolas e similares devem ser deixados no guarda-volumes instalado na biblioteca. O aluno é: </li>
<li>responsável pela chave correspondente ao guarda-volumes em que está acondicionado o seu material. </li>
</ul>

A utilização dos guarda-volumes é facultado a todos os visitantes e enquanto estiverem nas dependências da biblioteca. A não devolução acarretará no pagamento de multa de R$50,00 (cinqüenta reais) por dia.

<p><b>Inscrição </b></p>
 
<p><b>Carteira STB </b><br/>
O aluno matriculado nos cursos do Centro Universitário Senac Campus Santo Amaro será inscrito automaticamente na biblioteca. O empréstimo para o mesmo será efetuado mediante apresentação da carteira de identificação STB. No caso de perda ou extravio da carteira do STB o aluno deverá providenciar uma 2ª via junto ao STB. </p>

<p><b>Opção (1) </b><br/>
Para alunos sem a carteira da STB será preciso adquirir por R$ 5,00 (cinco reais) a Carteira de Identificação da Biblioteca. Para isso é necessário apresentar documento de identidade, uma foto 3x4 ou 2x2 recente, pagamento da taxa de inscrição junto a Tesouraria e assinatura de um Termo de Responsabilidade junto. </p>

<p><b>Ex-alunos e Público externo (2) </b><br/>
Para retirar materiais do acervo devem fazer sua inscrição diretamente na Biblioteca. Para isso, é necessário apresentar documento de identidade, comprovante de residência, uma foto 3x4 ou 2x2 recente, pagamento da taxa de inscrição e assinar o Termo de Responsabilidade*. </p>

<p><b>Taxas de pagamento: </b><br/>
- R$ 10,00 para inscrição mensal; <br/>
- R$ 50,00 para inscrição semestral; <br/>
- R$ 100,00 para inscrição anual. </p>

<p>(1) No caso de extravio é fornecido um novo Cartão de Identificação, mediante o pagamento de taxa para 2ª via, cujo valor será de R$ 5,00. </p>

<p>(2) Para o Público Externo menor de 14 anos ou maior de 65 anos a taxa de inscrição não será cobrada.</p>

<b>Empréstimos </b>
<ul> 
<li>O empréstimo de material bibliográfico é permitido apenas aos usuários inscritos na Biblioteca, respeitando as condições de empréstimo de cada categoria de usuário e devem apresentar o Cartão de Identificação no ato da retirada;</li>
<li>O usuário pode fazer reserva de obras que estão emprestadas. Nesse caso, a obra fica à disposição por um dia após a data prevista para a devolução. Não é possível pedir a reserva de uma obra que esteja em seu próprio poder;</li>
<li>O usuário pode renovar o empréstimo de uma obra desde que ela não tenha sido reservada. Livros com tarja vermelha não são emprestados, exceto como consulta;</li>
<li>Os professores que quiserem que determinado material bibliográfico, destinado à suplementação das aulas, deixe de circular, devem fazer o pedido, por escrito, com antecedência mínima de sete dias;</li>
<li>O empréstimo entre Bibliotecas externas deve ser solicitado no balcão de atendimento e obedece às normas de utilização estabelecidas pelas mesmas.</li>
</ul>

<p><b>Condições dos empréstimos </b></p>

<p align="center"><img src="{$dir_img}Tab-Regula.gif" hspace="8" vspace="8"/></p>

<b>Reprografia </b>
 
<p>De acordo com a Lei Federal nº 9.610, de 19 de fevereiro de 1998, que altera, atualiza e consolida a legislação sobre direitos autorais, é proibida a reprodução dos materiais bibliográficos, exceto nos casos previstos no Capítulo IV da citada lei:
“CAPÍTULO IV DAS LIMITAÇÕES AOS DIREITOS AUTORAIS Art 46. </p>

<p>Não constitui ofensa aos direitos autorais:<br/> 
<b>I - a reprodução: </b><br/>
d) de obras literárias, artísticas ou científicas, para uso exclusivo de deficientes visuais, sempre que a reprodução, sem fins comerciais, seja feita mediante o sistema Braille ou outro procedimento em qualquer suporte para esses destinatários; </p>

<p>II - a reprodução, em um só exemplar, de pequenos trechos, para uso privado do copista, desde que feita por este, sem intuito de lucro; </p>

<p>III - a citação em livros, jornais, revistas ou qualquer outro meio de comunicação, de passagens de qualquer obra, para fins de estudo, crítica ou polêmica, na medida justificada para o fim a atingir, indicando-se o nome do autor e a origem da obra;" </p>

<p>Os serviços oferecidos na Central de cópias da Biblioteca são: <br/>
Cópia reprográfica monocromática A3 e A4; <br/>
Cópia reprográfica colorida A3 e A4; <br/>
Impressão monocromática A3 e A4; <br/>
Impressão colorida A3 e A4; <br/>
Digitalização de documentos; <br/>
Gravação de CD e DVD; <br/>
Encadernação; <br/>
Plotagem.</p>
 
O usuário é responsável pelas obras em seu poder e deve devolvê-las no prazo fixado: 
<ul>
<li>A devolução fora do prazo implica em multa em espécie no valor de R$ 2,00, cobrada por dia e por material. EXEMPLO: 30 dias em atraso corresponderão a pagamento de multa no valor de R$ 60,00;</li> 
<li>Títulos não devolvidos ou multas não pagas, durante o semestre, serão registrados no cadastro do cliente;</li> 
<li>Todo usuário em débito com a Biblioteca ficará impedido de usufruir do serviço de empréstimo domiciliar;</li>
<li>Títulos danificados ou extraviados devem ser substituídos pelo usuário, mediante aprovação da Diretora da Biblioteca;</li> 
<li>Para oferecer um ambiente adequado a todos os usuários, não é permitido fumar, consumir ou portar alimentos e nem utilizar telefones celulares e congêneres dentro das instalações da Biblioteca;</li>
<li>No município de São Paulo, a utilização de telefones celulares e congêneres pode ser punida com uma multa de até 200 UFIRs (congelada em R$ 1,0641 em agosto de 2002 quando da sua extinção), de acordo com a Lei Municipal nº 12.511, de 4 de novembro de 1997;</li>
<li>Cooperar e compartilhar com os outros usuários e funcionários do Senac durante a permanência na Biblioteca, a fim de que se mantenha um bom clima e que todos possam desenvolver com harmonia e democracia suas pesquisas, leituras e trabalhos.</li>
</ul>

As sugestões, críticas e elogios relativos ao funcionamento dos serviços das bibliotecas são recebidas e encaminhadas por meio do “Canal Aberto”, disponível em todas as unidades e neste portal
 


 
 
			</td>
	  	  </tr>
		</table>
		<br />
		
		<!-- Conteudo da pagina -->
	
  	  </xsl:otherwise>
	</xsl:choose>


       
  </xsl:template>
</xsl:stylesheet>
