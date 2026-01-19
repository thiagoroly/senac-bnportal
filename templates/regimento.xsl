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
			<p align="center"><b>Regimento da Biblioteca Contempory Informática</b></p>


<p><b>TÍTULO I</b><br/>
Da Constituição e dos Fins</p>


<p>Art. 1º	A Biblioteca Contempory Informática, órgão suplementar subordinado à Vice-Direção, funciona em consonância com a Coordenação Geral de Ensino, de Pesquisa e Extensão dos cursos, na definição de técnicas, metodologias, padrões e normas para o processamento, disseminação e recuperação da informação.</p>

<p>Art. 2º	A DSI- Disseminação Seletiva da Informação tem por finalidade subsidiar os serviços informacionais de apoio ao ensino, pesquisa e extensão, tendo, para tanto, as seguintes funções básicas:<br/>
Selecionar, adquirir, receber, conferir, classificar, catalogar, organizar, manter atualizado e disseminar o material bibliográfico e audiovisual dos assuntos referentes aos programas de ensino, pesquisa e extensão de interesse da comunidade técnico-científica;<br/>
Prover serviços e produtos de informações ao corpo docente, discente e técnico-administrativo;<br/>
Manter intercâmbio com pessoas e instituições de interesse da CONTEMPORY INFORMÁTICA, com o objetivo de estimular a colaboração científica, técnica, cultural, literária e artística.</p>
 

<p>Art. 3º	A Biblioteca Contempory Informática da empresa CONTEMPORY INFORMÁTICA- rege-se por regimento próprio, aprovado em instância superior e pelos órgãos superiores competentes.</p>

<p><b>CAPÍTULO II</b><br/>
Dos Órgãos Componentes</p>

<p>Art. 4º	A Biblioteca CONTEMPORY INFORMÁTICA  funciona de forma monolítica quanto à infra-estrutura física, a coleção do acervo, no que tange aos materiais bibliográficos e audiovisuais, e aos recursos humanos, materiais e financeiros.</p>

<p>§ 1° Cabe à Biblioteca a gestão centralizada da prestação de serviços e produtos de informação da empresa CONTEMPORY INFORMÁTICA.</p>

<p>§ 2° São órgãos da DSI - Disseminação Seletiva da Informação:<br/>
              A Comissão de Biblioteca;<br/>
              Conselho Editorial;<br/>
              A Chefia;<br/>
              Setor de Atendimento ao Usuário; e,<br/>
              Setor de Processos Técnicos.</p>

<p><b>CAPÍTULO III</b><br/>
Da Comissão da Biblioteca</p>

<p>Art. 5º	A Comissão da Biblioteca é constituída pela Vice-Diretoria, Direção da empresa,  Coordenação de Cursos e pela Chefia da Biblioteca.</p>

<p>Art. 6º	São atribuições da Comissão de Biblioteca:<br/>
Participar do planejamento das atividades da DSI;<br/>
Estabelecer prioridades na implantação de serviços e produtos disponíveis, considerando as necessidades prioritárias;<br/>
Emitir pareceres sobre propostas específicas da DSI;<br/>
Participar da política de seleção e aquisição do acervo;<br/>
Participar da avaliação e do planejamento das atividades da DSI.</p>


<p><b>CAPÍTULO IV</b><br/>
Do Conselho Editorial</p>

<p>Art. 7º	O Conselho Editorial é constituído por pares acadêmicos/especialistas nos assuntos de interesse dos cursos de graduação, pós-graduação, de pesquisa, de extensão e pela Chefia da Biblioteca.</p>

<p>Art. 8º	São atribuições do Conselho Editorial:<br/>
Definir produtos bibliográficos e audiovisuais a serem editados;<br/>
Estabelecer prioridades quanto aos produtos a serem editados;<br/>
Normalizar os documentos gerados no meio acadêmico e as publicações oficiais empresa CONTEMPORY INFORMÁTICA.</p>

<p><b>CAPÍTULO V</b><br/>
Da Chefia</p>

<p>Art. 9º	A Chefia da DSI é exercida por Bacharel em Biblioteconomia, registrado no Conselho Regional de Biblioteconomia da 7ª Região.</p>

<p>Art.10.	O Bibliotecário-chefe é nomeado pela Direção Geral da empresa CONTEMPORY INFORMÁTICA.</p>

<p>Art. 11. São atribuições do Bibliotecário-chefe:<br/>
Administrar todas as atividades da DSI;<br/>
Participar da Comissão de Biblioteca;<br/>
Participar de Conselho Editorial;<br/>
Submeter ao (a) Diretor (a) Geral e ao a Vice-Diretor (a)  os planos das atividades da DSI;<br/>
Propor ao(a) Diretor(a) Administrativo(a) a definição das atribuições dos funcionários da Biblioteca Central;<br/>
Selecionar funcionários administrativos para a Biblioteca;<br/>
Promover reuniões técnicas e administrativas com os funcionários da DSI;<br/>
Supervisionar as atividades técnicas específicas;<br/>
Encaminhar aos órgãos competentes as solicitações de materiais bibliográficos e audiovisuais, bem como equipamentos e outros materiais de uso da DSI;<br/>
Coordenar a elaboração de manuais de organização, atribuição e rotinas da DSI;<br/>
Coordenar a elaboração de relatórios mensais e anuais da DSI;<br/>
Elaborar e fazer cumprir o Regulamento e o Regimento da DSI;<br/>
Zelar para que seja mantida a disciplina nas dependências da DSI;<br/>
Realizar palestras sobre o uso da DSI nos diversos cursos da Instituição;<br/>
Promover palestras, exposições e outras atividades técnico-culturais no recinto da DSI.</p>

<p><b>CAPÍTULO VI</b><br/>
Do Setor de Atendimento ao Usuário</p>

<p>Art. 12. O Setor de Atendimento ao Usuário é órgão vinculado à Chefia da Biblioteca, sob a responsabilidade de um Bacharel em Biblioteconomia que responde pela circulação do acervo, seu controle, pelo intercâmbio técnico-cultural e pela disseminação da informação.</p>

<p>Art. 13. São atribuições do Setor de Atendimento ao Usuário:<br/>
Orientar e auxiliar o usuário na utilização dos catálogos;<br/>
Orientar os usuários, levando-os às fontes de referências de que necessitam;<br/>
Realizar empréstimos e consultas de documentos do acervo;<br/>
Realizar empréstimos entre Bibliotecas;<br/>
Promover busca de documentos em outras Bibliotecas e na rede co-irmãs;<br/>
Manter contato com a Secretaria Executiva do Programa - COMUT;<br/>
Redigir pesquisas bibliográficas;<br/>
Promover o treinamento do usuário.</p>


<p>Normalizar os documentos gerados no meio acadêmico, de acordo com normas da Associação Brasileira de Normas Técnicas - ABNT;<br/>
Elaborar serviços de alerta;<br/>
Fornecer cópias de documentos aos usuários;<br/>
Manter exposição de obras e outros materiais bibliográficos e audiovisuais mais recentes, adquiridos pela Biblioteca Central;<br/>
Apoiar a realização de estudos de usuários que visem a avaliação dos serviços para seu melhor atendimento;<br/>
Identificar as obras que necessitam de desinfecção, encadernação e restauração;<br/>
Providenciar encadernações quando necessárias;<br/>
Manter controles estatísticos de todas as atividades do setor.</p>

<p><b>CAPÍTULO VII</b><br/>
Do Setor de Processos Técnicos</p>

<p>Art. 14. O Setor de Processos Técnicos é órgão vinculado à Chefia da Biblioteca, que responde pelo processamento técnico de todo o material bibliográfico e audiovisual da Instituição.</p>

<p>Art. 15. São atribuições do Setor de Processos Técnicos:<br/>
Selecionar, adquirir, registrar, catalogar, classificar e indexar o material bibliográfico e audiovisual, de acordo com as políticas de gestão de acervo e normas internacionais para catalogação e classificação, bem como vocabulários controlados e thesaurus adotados na DSI;<br/>
Realizar o processo técnico automatizado de acordo com o sistema estabelecido;<br/>
Alimentar vocabulários controlados e thesaurus;<br/>
Alimentar e manter atualizado o catálogo dos usuários e os produtos e serviços de Biblioteca;<br/>
Indexar, quando relevante, os artigos de publicações periódicas, de acordo com os sistemas estabelecidos;<br/>
Manter controle estatístico das atividades técnicas realizadas.</p>
			</td>
	  	  </tr>
		</table>
		<br />
		
		<!-- Conteudo da pagina -->
	
  	  </xsl:otherwise>
	</xsl:choose>

       
  </xsl:template>
</xsl:stylesheet>
