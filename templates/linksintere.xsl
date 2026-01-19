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

   		<table width="30%" cellspacing="0" cellpadding="0" align="center">
	  	  <tr>
			<td class="tdTabin" align="center">
<p><img src="{$dir_img}SubTit-BibliVitua.gif" /></p>

<p><b><a href="http://www.mercurio.senac.br/" target="_blank">Base Mercúrio</a></b><br/>
A Base de Dados Mercúrio é constituída por dados bibliográficos do Departamento Nacional do Senac e de seus Departamentos Regionais.</p>
<p>A Base Mercúrio é atualizada periodicamente e seu universo temático compreende as áreas de comércio, serviços, formação profissional, trabalho, turismo, administração, moda, beleza, hotelaria, saúde, decoração, varejo, design de interiores e fotografia, entre outras.</p>
<p>A Base é composta por livros, periódicos, normas técnicas, catálogos técnicos e outros documentos bibliográficos, além de materiais especiais, como fitas de vídeo, discos óticos, disquetes e fotografias.</p>
<p>Todos os títulos dispõem de resumos indicativos e são associados a palavras-chave, como nome de autores, datas, títulos, entre outras, que dinamizam a busca de dados. </p>
 
<p><b><a href="http://agricola.nal.usda.gov/" target="_blank">Agricola (National Agricultural Library, EUA)</a></b><br/>
Base de dados referencial de acesso gratuito na internet cobrindo as áreas de Ciências Agrárias, Ciências Biológicas e Ciências Ambientais. É composta pelo NAL Online Public Access Catalog, o catálogo da National Agricultural Library, e pela Article Citation Database. Indexa livros, periódicos, artigos de periódicos, capítulos de livros, relatórios de pesquisa, audiovisuais e outras publicações. Inclui documentos publicados desde o século 15 até o presente. Destaquehuah para a atualização diária. </p>
 
<p><b><a href="http://www.biblioteca.unesp.br/" target="_blank">Athena (banco de dados Bibliográficos da Unesp)</a></b><br/>
O Portal da Biblioteca Digital vem para solidificar e reunir o vasto conteúdo das 29 Bibliotecas depositárias da produção científica da Unesp em um único Portal. Isto possibilita e facilita o acesso ao texto completo deste valioso material, de forma gratuita. </p>
 
<p><b><a href="http://dibd.esalq.usp.br/peri.htm" target="_blank">Base de Dados de Literatura Periódica em Ciências Agrárias (PERI)</a></b><br/>
Seu objetivo é facilitar o acesso às informações sobre Agricultura e ciências afins selecionadas da Internet, tornando-se assim um valioso instrumento de apoio ao desenvolvimento do ensino e da pesquisa na área. </p>
 
<p><b><a href="http://www.teses.usp.br/" target="_blank">Biblioteca de Teses e Dissertações</a></b><br/>
Criada para disponibilizar as teses e dissertações defendidas na USP para consulta ou download. Assim, as comunidades brasileiras e mundial poderão ter uma versão digital completa de teses e dissertações que lhes interessarem. E tudo isso de graça! </p>
 
<p><b><a href="http://bdtd.ibict.br/bdtd/" target="_blank">Biblioteca Digital de Teses e Dissertações - IBICT</a></b><br/>
Reúne trabalhos de três universidades: USP, Universidade Federal de Santa Catarina (UFSC) e Pontifícia Universidade Católica do Rio de Janeiro (PUC-RJ). </p>
 
<p><b><a href="http://www.cjf.gov.br/bvirtual/" target="_blank">Biblioteca Jurídica Virtual</a></b><br/>
 É um repositório comentado de informações disponíveis na internet, composta por uma seleção abrangente de links jurídicos nacionais e estrangeiros, classificados por categorias. </p>
 
<p><b><a href="http://www.bn.br/" target="_blank">Biblioteca Nacional</a></b><br/>
Depositária do patrimônio bibliográfico e documental do Brasil, a Biblioteca Nacional tem o objetivo de garantir a todos os cidadãos, desta e das futuras gerações, o acesso a toda memória cultural que integra seu acervo. </p>
 
<p><b><a href="http://www.prossiga.br/estudosculturais/pacc/" target="_blank">Biblioteca Virtual de Estudos Culturais</a></b><br/>
Seleção de sites comentados que privilegia uma perspectiva interdisciplinar no estudo da cultura urbana contemporânea e suas relações com a política. </p>
 
<p><b><a href="http://www5.prossiga.br/literatura/index.html" target="_blank">Biblioteca Virtual de Literatura</a></b><br/>
É um veículo de divulgação e informação destinado a especialistas e pesquisadores, alunos e professores das diversas literaturas e também a leitores e usuários da rede em geral. Com especial atenção à Literatura Brasileira, a BVL ocupa-se ainda das demais literaturas em língua portuguesa e das literaturas latino-americanas e abrange todas as outras literaturas. A literatura dramática está incluída, vinculada às atividades que a levam à cena. </p>
 
<p><b><a href="http://www4.prossiga.br/Saude-Reprodutiva/centro.html" target="_blank">Biblioteca Virtual de Saúde Reprodutiva</a></b><br/>
A BVSR tem como público-alvo privilegiado a comunidade de pesquisadores e especialistas que investigam a Saúde Reprodutiva, mas também dirige-se aos ativistas, organizações sociais e indivíduos que se interessem e trabalhem com esta temática. </p>
 
<p><b><a href="http://www4.prossiga.br/csociais/index.html" target="_blank">Biblioteca Virtual em Ciências Sociais</a></b><br/>
Serviços de informação que reúnem outros endereços virtuais por temas ou por tipologia da informação. Relacionam-se também fontes de referência sobre esta categoria. </p>
 
<p><b><a href="http://www.bl.uk/" target="_blank">British Library (catálogo de acesso público)</a></b><br/>
É a biblioteca nacional do Reino Unido uma das maiores bibliotecas do mundo. Com cópias de cada publicação produzida no próprio Reino Unido e Irlanda. A coleção inclui mais de 150 milhões de artigos, manuscritos, mapas, jornais, desenhos, partituras de músicas, patentes e livros. </p>
 
<p><b><a href="http://www.ibict.br/secao.php?cat=CCN" target="_blank">CCN (Catálogo Coletivo Nacional de Publicações Seriadas)</a></b><br/>
É uma rede cooperativa de unidades de informação localizadas no Brasil com o objetivo de reunir, em um único Catálogo Nacional de acesso público, as informações sobre publicações periódicas técnico científicas reunidas em centenas de catálogos distribuídos nas diversas bibliotecas do país. </p>
 
<p><b><a href="http://www.britannica.com/" target="_blank">Enciclopédia Britânica</a></b><br/>
Sediada em Chicago, Illinois, é um fornecedor principal de produtos da aprendizagem e do conhecimento. Uma das fontes as mais confiadas do mundo da informação em tópicos imgináveis - das origens do universo aos eventos atuais e tudo dentro no meio. </p>
 
<p><b><a href="http://www.eric.ed.gov/" target="_blank">ERIC (via Educational Resources Information Center)</a></b><br/>
Biblioteca digital de acesso gratuito na área de Educação com mais de 1,1 milhão de documentos. Indexa artigos de periódicos, livros, teses, apresentações audiovisuais, documentos governamentais e outras publicações. Inclui textos completos de mais de 100 mil documentos publicados pelo ERIC. O período disponível online é de 1966 até o presente. </p>
 
<p><b><a href="http://www.bibvirt.futuro.usp.br/index.html" target="_blank">Escola do Futuro</a></b><br/>
A Biblioteca Virtual do Estudante de Língua Portuguesa é um projeto que visa oferecer recursos educacionais úteis para estudantes e professores desde o ensino infantil até o universitário, ajudando a suprir a carência de bibliotecas escolares no país e de materiais de qualidade em língua portuguesa na Internet, além de estimular o interesse pela leitura. </p>
 
<p><b><a href="http://ep.espacenet.com/" target="_blank">espa@cenet (European Patent Office)</a></b><br/>
Base de dados de acesso gratuito com cobertura internacional contendo referências e resumos de 45 milhões de documentos de patentes de 71 países, inclusive do Brasil. Inclui textos completos de documentos a partir de 1836 até o presente. </p>
 
<p><b><a href="http://www1.ibge.gov.br/home/disseminacao/biblioteca/acervo.shtm" target="_blank">IBGE (Instituto Brasileiro de Geografia e Estatística)</a></b><br/>
Reúne em seus acervos registros bibliográficos e documentários, correntes e históricos, de informações estatísticas e geocientíficas, produzidos pelo IBGE e instituições afins, nacionais e internacionais. </p>
 
<p><b><a href="http://www.ipeadata.gov.br/ipeaweb.dll" target="_blank">IPEAData (Instituto de Pesquisa Econômica Aplicada)</a></b><br/>
É uma base de dados macroeconômicos sobre o Brasil organizada pelo Instituto de Pesquisa Econômica Aplicada (IPEA). Contém mais de 5000 séries – sendo 2500 de uso público com acesso gratuito na Internet. </p>
 
<p><b><a href="http://www.ipef.br/" target="_blank">IPEF (Instituto de Pesquisas e Estudos Florestais)</a></b><br/>
Criado em 1968, é uma associação sem fins lucrativos cuja missão é a promoção do desenvolvimento científico, tecnológico e sustentável do setor florestal. </p>
 
<p><b><a href="http://www.prossiga.br/bvtematicas/" target="_blank">Prossiga (Bibliotecas Virtuais Temáticas)</a></b><br/> 
São coleções referenciais que reúnem e organizam informações, presentes na Internet, sobre determinadas áreas do conhecimento. Elas são desenvolvidas por meio da parceria do IBICT com Instituições que desejam organizar e difundir seus conteúdos temáticos no ambiente/web.</p> 
 
<p><b><a href="http://www.unicamp.br/bc" target="_blank">SBU (Sistema de Bibliotecas da Unicamp)</a></b><br/>
É composto pela Biblioteca Central, coordenadora do sistema, e 19 bibliotecas seccionais. O acervo das bibliotecas é formado por livros, periódicos, teses nas áreas de Artes, Biomédicas, Exatas, Humanidades e Tecnológicas. </p>
 
<p><b><a href="http://www.sidra.ibge.gov.br/bda/" target="_blank">SIDRA (Sistema de Informação do IBGE)</a></b><br/>
O objetivo do Banco de Dados Agregados do IBGE é armazenar tabelas contendo os dados agregados das pesquisas que o IBGE realiza. </p>
 
<p><b><a href="http://alecrim.inf.ufsc.br/bdnupill/" target="_blank">Textos literários em Meio Eletrônico</a></b><br/>
Com a utilização de recursos informatizados para o trabalho científico/intelectual em Letras, o NUPILL - Núcleo de Pesquisas em Informática, Lingüística e Literatura - desenvolve pesquisas relacionadas com as interfaces entre essas áreas. </p>
 
<p><b><a href="http://sunsite.berkeley.edu/" target="_blank">The Berkeley Digital Library SunSite</a></b><br/>
A biblioteca SunSITE de Berkeley Digital constrói coleções digitais e serviços ao fornecer a informação e a sustentação aos colaboradores digitais da biblioteca worldwide. </p>
 
<p><b><a href="http://www.ipl.org/" target="_blank">The Internet Public Library</a></b><br/>
É uma organização de serviços públicos e um ambiente de learning/teaching da University of Michigan School de informação.</p> 
 
<p><b><a href="http://www.uspto.gov/patft/index.html" target="_blank">USPTO (US Patent and Trademark Office)</a></b><br/>
Base de dados de acesso gratuito contendo o texto completo de patentes e de pedido de patentes americanas a partir de 1790 até a presente data. </p>
<br/>
<p><img src="{$dir_img}SubTit-PeriOnline.gif" /></p>

<p><b><a href="http://www.etde.org/etdeweb" target="_blank">ETDEWEB - ETDE World Energy Base (International Energy Agency)</a></b><br/>
Base de dados de acesso gratuito produzida pelo programa Energy Technology Data Exchange com mais de 3,4 milhões de registros e mais de 110 mil textos completos disponíveis cobrindo todas as tecnologias na área de Energia. Inclui publicações a partir de 1974. </p>
 
<p><b>MEDLINE / PubMed (National Library of Medicine, EUA)</b><br/>
Base de dados de acesso gratuito cobrindo as áreas de Ciências da Saúde e Ciências Biológicas com mais de 14 milhões de documentos. Indexa mais de 4.800 periódicos de 70 países nas áreas de Medicina, Enfermagem, Odontologia, Ciências da Saúde e Medicina Veterinária. O período disponível online é de 1953 até o presente. As opções de acesso são: <a href="http://www.ncbi.nlm.nih.gov/entrez/query.fcgi" target="_blank">National Library of Medicine</a> e <a href="http://www.bireme.br" target="_blank">BIREME</a></p>
 
<p><b><a href="http://www.periodicos.capes.gov.br/" target="_blank">Portal Brasileiro de Informação Científica</a></b><br/>
O Portal .periodicos. CAPES oferece acesso aos textos completos de artigos de mais de 9095 revistas internacionais, nacionais e estrangeiras, e a mais de 90 bases de dados com resumos de documentos em todas as áreas do conhecimento. Inclui também uma seleção de importantes fontes de informação acadêmica com acesso gratuito na internet. </p>
 
<p><b><a href="http://www.scielo.br/" target="_blank">Scielo (Scientific Eletronic Library Online)</a></b><br/>
Estão disponíveis 298 periódicos de acesso gratuito na internet publicados no Brasil, Chile, Cuba, Venezuela, México, Costa Rica e Espanha, cobrindo as áreas de Ciências Biológicas, Ciências da Saúde, Ciências Agrárias, Ciências Exatas e da Terra, Engenharias, Ciências Sociais Aplicadas, Ciências Humanas e Letras e Artes. </p>
 
<p><b><a href="http://www.techknowlogia.org/" target="_blank">Techknowlogia (Online Journal)</a></b><br/>
Jornal internacional das tecnologias para o avanço do conhecimento e da aprendizagem. </p>
 <br/>
<p><img src="{$dir_img}SubTit-LegisEdu.gif" /></p>

<p><b><a href="http://portal.mec.gov.br/setec/index.php?option=content&amp;task=view&amp;id=236&amp;Itemid=351" target="_blank">A Nova Educação Profissional</a></b><br/>
As transformações sociais que vêm ocorrendo nesta transição de séculos passam por mudanças profundas no mundo do trabalho. </p>
 
<p><b><a href="http://www.fnde.gov.br/home/index.jsp?arquivo=/proep/proep.html" target="_blank">Programa de Expansão da Educação Profissional</a></b><br/>
 É uma iniciativa do Ministério da Educação - MEC, em parceria com o Ministério do Trabalho e Emprego - MTb, que busca desenvolver ações integradoras da educação com o trabalho, a ciência e a tecnologia, objetivando a implantação de um novo modelo de educação profissional, que proporcione a ampliação de vagas, a diversidade de ofertas e a definição de cursos adequada às demandas do mundo do trabalho e às exigências da moderna tecnologia. </p>
 
<p><b><a href="http://www.cg.org.br/" target="_blank">Comitê Gestor Internet/Brasil</a></b><br/>
O Comitê Gestor tem como atribuições principais: fomentar o desenvolvimento de serviços Internet no Brasil; recomendar padrões e procedimentos técnicos e operacionais para a Internet no Brasil; coordenar a atribuição de endereços Internet, o registro de nomes de domínios, e a interconexão de espinhas dorsais; coletar, organizar e disseminar informações sobre os serviços Internet. </p>

			</td>
	  	  </tr>
		</table>
		<br />
		
		<!-- Conteudo da pagina -->
	
  	  </xsl:otherwise>
	</xsl:choose>

       
  </xsl:template>
</xsl:stylesheet>
