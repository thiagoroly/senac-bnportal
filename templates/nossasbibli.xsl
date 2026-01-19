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
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli01.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Centro Universitário Senac - Campus Santo Amaro</b> <br/>
Av. Engenheiro Eusébio Stevaux, 823<br/>
Tel: (11) 5682-7453 / 7458 / 7459 <br/>
E-mail: <a href="mailto:campussantoamaro.biblioteca@sp.senac.br">campussantoamaro.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca abriga um acervo de 90 mil itens, entre livros, periódicos, mapas, CD-ROMs, CDs, DVDs e fitas VHS. Com 6 mil m2 de área construída, é a segunda maior do Estado em tamanho, perdendo apenas para a da Unicamp. Moderna, ampla e com belíssimo projeto arquitetônico, possui equipamentos e recursos que propiciam ótimo ambiente para o aprendizado, troca de experiências e informações. São três andares e um elevador para uso de deficientes físicos. Todos os espaços foram projetados para possibilitar o acesso a portadores de necessidades especiais, com espaço adequado entre as estantes e mobiliário ergonômico. São 200 computadores disponibilizados, 30 destes localizados em um laboratório onde serão ministrados cursos de como consultar a base de dados on-line da biblioteca e pesquisar na Internet.</p>
 
</td>
  </tr>
 			<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli02.jpg" hspace="15" vspace="8" border=""/></td>
			<td class="tdTabin"><b>Centro Universitário Senac - Campus Águas de São Pedro</b><br/>
Parque Dr. Otavio de Moura Andrade, s/nº <br/>
Tel: (19) 3482-1211 Ramal 395 <br/>
E-mail: <a href="mailto:campusaguasdesaopedro.biblioteca@sp.senac.br">campusaguasdesaopedro.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca possui um acervo com cerca de 21 mil livros nacionais e estrangeiros, trabalhos de alunos, slides, prospectos, revistas, jornais, vídeos, mapas, CD-ROMs e bases de dados internacionais, além de produtos e serviços como levantamento bibliográfico, empréstimo entre bibliotecas, orientações em pesquisas e venda de publicações.</p>
 
</td>
</tr>
			<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli03.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Centro Universitário Senac - Campus Campos do Jordão</b> <br/>
Av. Frei Orestes Girardi, 3549 <br/>
Tel: (12) 3668 3001 <br/>
E-mail: <a href="mailto:campuscamposdojordao.biblioteca@sp.senac.br">campuscamposdojordao.biblioteca@sp.senac.br</a> 
  
<p>Aberta de segunda a sábado, a biblioteca atende, além da comunidade universitária, o público em geral. Seu acervo é composto por mais de 11 mil itens, entre exemplares de livros nacionais e estrangeiros, títulos de periódicos, filmes de lazer, fitas de video técnicas. Oferece acesso à internet e às bases de dados nacionais e internacionais, comutação bibliográfica, ambiente agradável para leitura e estudo individual, além de uma praça para estudo em grupo.</p>
 
</td>
</tr>
			<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli04.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Francisco Matarazzo</b> <br/>
Av. Francisco Matarazzo, 249 <br/>
Tel: (11) 3879-3656 <br/>
E-mail: <a href="mailto:franciscomatarazzo.biblioteca@sp.senac.br">franciscomatarazzo.biblioteca@sp.senac.br</a> 
  
<p>O acervo periodicamente atualizado é composto por mais de 15 mil itens de livros, revistas, jornais, CD-ROMs, fitas de vídeo, DVDs, mapas, fitas cassete relacionados a área de turismo, hotelaria, gastronomia, eventos e meio ambiente dispostos em ambiente agradável que inclui sala para consulta em grupo e individual, TV, vídeo e DVD.</p>
 
</td>
</tr>
			<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli05.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Lapa Tito</b> <br/>
Rua Tito, 54 <br/>
Tel: (11) 6888-5521 / 5522 <br/>
E-mail: <a href="mailto:lapatito.biblioteca@sp.senac.br">lapatito.biblioteca@sp.senac.br</a> 
  
<p>Com seu acervo voltado para as áreas de informática, administração e negócios, a biblioteca do Senac Lapa Tito é composta por cerca de 10 mil obras, entre livros nacionais e estrangeiros, jornais, revistas, CD-ROM e trabalhos de alunos. Possui espaço para consulta ao acervo, sala para estudo individual, duas salas para estudo coletivo e laboratório com 25 computadores para pesquisa on-line e acesso a bases de dados eletrônicas de periódicos, e-books e normas (ABNT, ISO, entre outras). Mais que facilitar o acesso, caracteriza-se como um espaço cultural de produção de informação e conhecimento.</p>
 
</td>
</tr>
			<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli06.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Jabaquara</b> <br/>
Av. do Café, 298 <br/>
Tel: (11) 2146-9561 / 9562 <br/>
E-mail: <a href="mailto:jabaquara.biblioteca@sp.senac.br">jabaquara.biblioteca@sp.senac.br</a> 
  
<p>O acervo é composto de livros, periódicos técnicos e de atualidades, jornais, atlas, CD-ROMs, fitas de vídeos, hemeroteca e outros materiais em várias áreas e atualizados constantemente. Dispõe de mesas para estudo individual e sala para estudo em grupo, equipamentos de vídeo e TV, computadores para acesso à internet e às bases de dados e periódicos eletrônicos. Além do acervo e das instalações, são oferecidos: empréstimo entre bibliotecas e serviço de comutação bibliográfica.</p>
</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli07.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin">
			<b>Senac Lapa Scipião </b><br/>
Rua Scipião, 67 <br/>
Tel.: (11) 3475-2200 <br/>
E-mail: <a href="lapascipiao.biblioteca@sp.senac.br">lapascipiao.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca possui um grande e atualizado acervo, principalmente nas áreas de artes e comunicação, composto por livros, fitas de vídeos, DVDs, jornais e revistas nacionais e estrangeiras. Também está disponível, a alunos e pesquisadores, uma coleção de materiais raros e publicações de época, publicações autografadas por conhecidos profissionais como: Sebastião Salgado, Naomy Rosemblum e Guto Lacaz. Além de amplo espaço para consulta, disponibiliza bases de dados eletrônicos de periódicos científicos em diversas línguas.</p>
			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli08.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b> Senac Lapa Faustolo</b> <br/>
R. Faustolo, 1.347 <br/>
Tel.: (11) 2185-9800 <br/>
Fax.: (11) 2185-9802 <br/>
E-mail: <a href="mailto:lapafaustolo.biblioteca@sp.senac.br">lapafaustolo.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca disponibiliza a seus usuários cerca de quatro mil volumes entre livros, periódicos nacionais, internacionais, além de clipping especializado, bureaux de tendências, fitas de vídeo de desfiles de moda e documentários. Os usuários têm acesso a uma infra-estrutura, que envolve: o acervo informatizado, TV, vídeo-cassete, DVD e computadores conectados à internet e sala de leitura. Através da Modateca é possível realizar pesquisas em trajes de época, coleção de chapéus, acessórios e bandeiras de tecido.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli09.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Tiradentes </b><br/>
Av. Tiradentes, 822 <br/>
Tel: (11) 3329 6244 <br/>
E-mail: <a href="mailto:tiradentes.biblioteca@sp.senac.br">tiradentes.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca possui um acervo especializado na área da saúde e uma coleção de obras raras. Os clientes usufruem de sua infra-estrutura que engloba: acervo com acesso automatizado, salas de estudo individual e em grupo, TV, vídeo-cassete, DVD e computadores para pesquisa. O espaço, além de possuir assinaturas de bases de dados nacionais e internacionais com texto completo, promove treinamentos para os clientes.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli10.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Penha</b> <br/>
R. Francisco Coimbra, 403 <br/>
Tel: (11) 6647 5151 <br/>
E-mail: <a href="mailto:penha.biblioteca@sp.senac.br">penha.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca reúne livros, vídeos e periódicos relacionados a temas como gestão, marketing, captação de recursos, administração, responsabilidade social, cooperativismo, educação, sociologia, legislação, ética, entre outros assuntos relacionados ao Terceiro Setor. O Acervo conta com mais de 3500 livros, 179 periódicos e cerca de 700 vídeos que podem ser consultados na própria biblioteca ou pela Internet.</p>
			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli11.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Santa Cecília</b> <br/>
Alameda Barros, 910 <br/>
Tel: (11) 2178-0221 <br/>
E-mail: <a href="mailto:santacecilia.biblioteca@sp.senac.br">santacecilia.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca do Santa Cecília possui um acervo de aproximadamente 7 mil volumes, entre livros, CD-rom’s, DVD’ s e periódicos nacionais e internacionais. Especializada em Design de Interiores, Paisagismo e Visual Merchandising, mantém um critério minucioso para a constituição e seleção do acervo. Disponibiliza aos alunos empréstimos, Internet livre, TV com vídeo e DVD, acesso à base de dados Usefashion, auxílio à pesquisa e descontos na aquisição de publicações da Editora Senac.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli12.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Consolação </b><br/>
R. Dr. Vila Nova, 228, 2º andar <br/>
Tel: (11) 2189-2100 <br/>
E-mail: <a href="mailto:consolacao.biblioteca@sp.senac.br">consolacao.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca está com novas instalações, totalmente reformada e ampliada em um espaço com 223 m². A infra-estrutura oferece: mesas para estudo individual e em grupo, TVs com vídeo cassete e DVD, computadores para acesso à internet e um acervo com cerca de 18 mil títulos, entre livros, CD-ROMs, DVDs, periódicos, vídeos-aula, dicionários especializados, nas áreas de educação, idiomas e informática. Os serviços aos clientes são: empréstimos pessoais e entre bibliotecas, acesso à bases de dados nacionais e internacionais e apoio à pesquisa. <br/>
O espaço também é um Authorized Prometric Testing Center (APTC), que opera sob a licença da Thomson Corporation e oferece os exames oficiais de certificação das principais empresas dos mercados de hardware, software e telecomunicações. São oferecidos testes de certificação em um ambiente seguro para mais de 60 líderes no mercado de informática, como Microsoft, Cisco, Oracle, CompTIA, Novell e outros.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli13.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Nove de Julho</b> <br/>
Rua Dr. Plínio Barreto, 285 – 4o. andar <br/>
Tel.: (11) 2182 6900 <br/>
E-mail: <a href="mailto:novedejulho.biblioteca@sp.senac.br">novedejulho.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca disponibiliza um acervo atualizado com mais de 4 mil volumes, em diversos suportes, como livros, fitas de vídeo, DVDs, revistas e jornais. As principais áreas de abrangência da coleção são: administração, marketing, varejo, negócios, economia, finanças e comércio exterior. Em ambiente agradável, dá apoio nas pesquisas bibliográficas, além de selecionar, coletar, organizar, armazenar, recuperar e disseminar informações para o corpo docente, discente e comunidade acadêmica.</p>

 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli14.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac 24 de maio</b> <br/>
R. 24 de Maio, 208, 2º andar <br/>
Tel: (11) 2161-0500 <br/>
E-mail: <a href="mailto:24demaio.biblioteca@sp.senac.br">24demaio.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca é especializada nas áreas de Administração, Contabilidade, Gestão Empresarial, Secretariado, Marketing e Logística. O espaço, remodelado e agradável, agrega mesas para leitura e estudo e um acervo de cinco mil itens, entre livros, jornais, revistas e fitas de vídeo. Os serviços prestados são: empréstimo de materiais aos usuários e entre bibliotecas, orientações à pesquisa e computadores para acesso a Internet.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli15.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Guarulhos</b> <br/>
R. Padre Celestino, 108 <br/>
Tel: (11) 2187-3366 <br/>
E-mail: <a href="mailto:guarulhos.biblioteca@sp.senac.br">guarulhos.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca possui um acervo com 950 títulos para empréstimo a usuários inscritos, além de revistas e jornais, computadores com acesso à Internet para pesquisas educacionais, digitação de trabalhos e distribuição das publicações da Editora Senac São Paulo.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli16.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Itaquera</b> <br/>
Av. Itaquera, 8266 <br/>
Tel: (11) 6944 5488 <br/>
E-mail: <a href="mailto:itaquera.biblioteca@sp.senac.br">itaquera.biblioteca@sp.senac.br</a> 
  
<p>O acervo da biblioteca é composto por livros, apostilas, fitas de vídeo, periódicos e projetos de alunos, relacionados as áreas de atuação da unidade. Os materiais podem ser consultados e emprestados. O espaço também oferece acesso à internet e às bases de dados, distribui as publicações da Editora Senac São Paulo, além de ter um ambiente agradável para leitura.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli17.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Osasco</b> <br/>
R. Dante Batiston, 248 <br/>
Tel: (11) 3685-8100 <br/>
E-mail: <a href="mailto:osasco.biblioteca@sp.senac.br">osasco.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca oferece um ambiente propício à pesquisa, consulta e enriquecimento cultural. Disponibiliza à comunidade um acervo com livros, mapas, revistas, jornais, fitas em VHS, CD-ROMs. Possui cinco computadores com acesso a internet, mesas para estudo, mesa de design, TV e vídeo cassete. Realiza também a distribuição das publicações da Editora Senac São Paulo.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli18.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Santana</b> <br/>
R. Voluntários da Pátria, 3167 <br/>
Tel: (11) 6973 0311 <br/>
E-mail: <a href="mailto:santana.biblioteca@sp.senac.br">santana.biblioteca@sp.senac.br</a> 
  
<p>Biblioteca com acervo de 3300 exemplares entre livros, fitas de vídeo, softwares, jornais e revistas. Com instalações modernas e amplas, oferece a seus usuários, computadores para acesso à internet, aparelho de TV, vídeo cassete e espaço para leitura, pesquisa e troca de informações.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli19.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Santo Amaro</b> <br/>
R. Dr. Antônio Bento, 393 <br/>
Tel: (11) 5523 8822 <br/>
E-mail: <a href="mailto:santoamaro.biblioteca@sp.senac.br">santoamaro.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca conta com materiais de suporte aos cursos oferecidos pela unidade como livros, apostilas, fitas de vídeo e periódicos nacionais e importados, além de computadores para o auxilio às pesquisas.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli20.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Santo André</b> <br/>
Av. Ramiro Colleoni, 110 <br/>
Tel: (11) 4994 8811 <br/>
E-mail: <a href="mailto:santoandre.biblioteca@sp.senac.br">santoandre.biblioteca@sp.senac.br</a> 
  
<p>Espaço destinado à pesquisa, onde os frequentadores e visitantes encontram mais de 700 títulos de livros, revistas e jornais, além de seis microcomputadores conectados à Internet e TV a cabo.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli21.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Vila Prudente</b> <br/>
Rua do Orfanato, 316 <br/>
Tel: (11) 272-6588 <br/>
E-mail: <a href="mailto:vilaprudente.biblioteca@sp.senac.br">vilaprudente.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca possui em seu acervo livros, apostilas, fitas de vídeo e periódicos nacionais, devidamente catalogados e organizados, com livre acesso para consulta e empréstimo. A infraestrutura oferece uma agradável e arejada sala de leitura e estudo com capacidade para dezesseis pessoas e duas cabines de estudo individuais. O espaço também dispõe de três computadores conectados à internet, onde os usuários podem realizar pesquisas gratuitamente e digitar trabalhos durante 30 minutos por dia; dois aparelhos de vídeo cassete e duas televisões com fones de ouvido completam as possibilidades de acesso a informação.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli22.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Tatuapé</b><br/>
Rua Coronel Luiz Americano, 130 <br/>
Tel: (11) 2191-2900 <br/>
E-mail: <a href="mailto:tatuape.biblioteca@sp.senac.br">tatuape.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca possui um acervo de 1.200 itens, entre livros, periódicos, CD-ROMs, DVDs, fitas de vídeo e projetos desenvolvidos pelos alunos dos cursos técnicos. Também são oferecidos serviços como levantamentos bibliográficos, empréstimo de livros, orientação em pesquisa e espaço para leitura e estudo. Para o desenvolvimento de diversas atividades neste espaço, dispomos de equipamentos como TV, vídeo cassete, DVD e computadores para acesso à internet.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli23.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Araçatuba</b> <br/>
Rua João Arruda Brasil, 500 <br/>
Tel: (18) 3623-8740 <br/>
E-mail: <a href="mailto:aracatuba.biblioteca@sp.senac.br">aracatuba.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca possui acervo voltado para os cursos oferecidos pela unidade, composto de livros, fitas de vídeo, revistas e jornais. Está disponível para consulta em um ambiente confortável e climatizado, com orientação bibliográfica para os usuários. Além disso, sua infra-estrutura oferece também sala de leitura, computadores com acesso a internet, TV e vídeo cassete.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli24.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Araraquara</b> <br/>
R. João Gurgel, 1935 <br/>
Tel: (16) 3336-2444 <br/>
E-mail: <a href="mailto:araraquara.biblioteca@sp.senac.br">araraquara.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca proporciona uma infra-estrutura para pesquisas e consultas para educadores, estudantes, profissionais e comunidade em geral, por meio de sala de leitura e computadores com acesso à internet. O espaço ainda tem à disposição dos interessados um acervo de livros em várias áreas, revistas, jornais, softwares, além de fitas de vídeos. Todos os itens dos acervos são atualizados permanentemente.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli25.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Barretos</b> <br/>
Avenida 21, 087 Centro - Barretos - SP <br/>
Tel.: (17) 3322-9011 <br/>
E-mail: <a href="mailto:barretos.biblioteca@sp.senac.br">barretos.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca possui um rico acervo composto por mais de 500 títulos entre livros, periódicos e CD-ROMs, assim como acesso à Internet, TVs e vídeos, suportes que contribuem para a aprendizagem dos estudantes e da comunidade.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli26.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Bauru </b><br/>
Av. Nações Unidas, 10/22 <br/>
Tel: (14) 227-0702 <br/>
E-mail: <a href="mailto:bauru.biblioteca@sp.senac.br">bauru.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca é um espaço para pesquisa, consulta e estudos, à disposição de educadores, alunos, colaboradores e da comunidade. Recebe, organiza e dissemina informações com o objetivo de dar suporte às atividades educacionais promovidas pela unidade. Possui computadores conectados à Internet disponíveis para os alunos e cerca de dois mil títulos, entre livros, fitas de vídeo, periódicos e CD-ROMs, abrangendo as áreas de atuação do Senac.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli27.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Bebedouro</b> <br/>
Rua Tobias Lima, 1370 <br/>
Tel: (17) 3342-8100 <br/>
E-mail: <a href="mailto:bebedouro.biblioteca@sp.senac.br">bebedouro.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca possui um acervo composto por mais de 1.800 itens, entre exemplares de livros, periódicos e fitas de vídeo técnicas. Entre as obras, encontram-se assuntos referentes ao comércio, meio ambiente, turismo, administração, beleza, hotelaria, informática, saúde, design e fotografia. O usuário encontra acesso gratuito à Internet e aos serviços de impressão, além de um ambiente agradável para a leitura e pesquisa.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli28.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Botucatu</b> <br/>
Rua Dr. Rafael Sampaio, 85 <br/>
Tel: (14) 3882-2536 <br/>
E-mail: <a href="mailto:botucatu.biblioteca@sp.senac.br">botucatu.biblioteca@sp.senac.br</a> 
  
<p>Inaugurada recentemente, a biblioteca também está à disposição da comunidade. Conta com um acervo de 800 livros catalogados, periódicos, jornais diários, CD-ROMs, fitas de vídeos, computadores com acesso à Internet e scanner. Com esta estrutura, o espaço passa a ser mais uma fonte de referência e pesquisa para o incentivo e aperfeiçoamento da aprendizagem.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli29.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Campinas</b> <br/>
R. Sacramento, 490 <br/>
Tel: (19) 3737-8300 <br/>
E-mail: <a href="mailto:campinas.biblioteca@sp.senac.br">campinas.biblioteca@sp.senac.br</a> 
  
<p> A biblioteca recebe aproximadamente 600 visitantes por dia, entre público interno e externo. Oferece aos usuários um acervo com 4.755 exemplares, sendo quase três mil títulos entre livros, VHSs, DVDs, CD-Roms, mapas, periódicos técnicos e de atualidades, jornais e informativos que atendem às diversas áreas de atuação da unidade. Também estão disponíveis mesas para estudo individual e em grupo, uma sala de estudos com TV, vídeo, DVD e nove computadores com acesso à Internet, para consultas e execução de trabalhos. Disponibiliza ainda serviços de impressão, digitalização, gravação de CDs e orientação sobre o uso dos recursos de acesso à informação.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli30.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Catanduva</b><br/>
Rua Santos, 300 <br/>
Tel: (17) 3522-7279 <br/>
E-mail: <a href="mailto:catanduva.biblioteca@sp.senac.br">catanduva.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca é um espaço muito requisitado na unidade. Reúne um acervo constantemente atualizado nas áreas de saúde holística, estética, saúde hospitalar, gestão, marketing, administração, responsabilidade social, educação, legislação, ética, terceiro setor, saúde ocupacional, saúde ambiental, entre outros. Conta com cerca de 1400 títulos de livros, 140 fitas de vídeos, CD-ROMs, mapas, projetos e periódicos, que podem ser consultados no local ou emprestados. Possui aparelhos de TV e vídeo, além de computadores com acesso à Internet.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli31.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Franca </b><br/>
 R. Alfredo Lopes Pinto, 1345 <br/>
Tel: (16) 3723 9944 <br/>
E-mail: <a href="mailto:franca.biblioteca@sp.senac.br">franca.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca abriga um acervo com mais de três mil itens, entre livros, periódicos, mapas, CD-ROMs, DVDs e fitas de vídeo. Oferece acesso à Internet e às bases de dados nacionais e internacionais. É um espaço muito agradável e possui equipamentos e recursos que propiciam ótimo ambiente para o aprendizado, troca de experiências e informações. Aberta para toda a comunidade, o seu horário de funcionamento é de segunda a sexta-feira, das 13h às 22h, e aos sábados, das 8h às 12h. Os portadores de necessidade especiais têm fácil acesso ao local.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli32.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Guaratinguetá </b><br/>
Avenida Dr. João Baptista Rangel de Camargo, 50 <br/>
Tel: (12) 3122-2499 <br/>
E-mail: <a href="mailto:guaratingueta.biblioteca@sp.senac.br">guaratingueta.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca é um espaço destinado à pesquisa e estudo e é composto por mais de 600 livros e vários títulos de periódicos, fitas de vídeo, e CD-ROMs. Computadores conectados à Internet, TV, aparelho de vídeo e sala de leitura, compõem a infra-estrutura que está à disposição de clientes, educadores, colaboradores e comunidade.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli33.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Itapetininga </b><br/>
R. Dom Joaquim, 495 <br/>
Tel: (15) 272-5463<br/>
E-mail: <a href="mailto:itapetininga.biblioteca@sp.senac.br">itapetininga.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca está em um espaço amplo e agradável onde podem ser realizados estudos, pesquisas e consultas, pelos alunos, docentes e comunidade. Compõem o acervo: livros, apostilas, periódicos, jornais e fitas de vídeo. Oferece o serviço de empréstimo domiciliar de livros e acesso à internet aos usuários cadastrados, bem como consulta no local de livros, periódicos e fitas de vídeo. Além disso, proporciona orientação individualizada ao usuário.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli34.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Itapira</b><br/> 
Rua Alfredo Pujol, 230 - Centro<br/>
Tel.: (19) 3863-2835<br/>
 E-mail: <a href="mailto:itapira@sp.senac.br">itapira@sp.senac.br</a> 
  
<p>A biblioteca é um local muito agradável e silencioso. Possui um acervo com centenas de títulos, incluindo livros, CDs, fitas de vídeos e DVDs, disponíveis para consulta e empréstimo aos alunos e educadores, nas áreas de Farmácia, Informática, Moda, Beleza, Logística, Hotelaria, Gastronomia, entre outras. O espaço conta ainda com jornais, revistas e três computadores com acesso à Internet para pesquisas e digitação de trabalhos.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli35.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Jaú</b><br/>
R. São Sebastião, 145 <br/>
Tel: (14) 3622-2272 <br/>
E-mail: <a href="mailto:jau.biblioteca@sp.senac.br">jau.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca possui computadores com acesso à Internet e um acervo de mais de 1.300 mil títulos entre livros, periódicos, vídeos e CD-ROMs, disponíveis para consulta e empréstimo, abrangendo as áreas de Informática, Gestão Educacional, Comunicação e Artes, Administração e Negócios, Saúde, Beleza, Design de Interiores, Turismo e Hotelaria, Educação Ambiental e Gestão do Terceiro Setor. Sala de leitura, TV e vídeo-cassete completam a infra-estrutura.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli36.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Jaboticabal</b> <br/>
R. 24 de Maio, 831 <br/>
Tel: (16) 3204-3204 Ramal 111 <br/>
E-mail: <a href="mailto:jaboticabal.biblioteca@sp.senac.br">jaboticabal.biblioteca@sp.senac.br</a> 
  
<p>Além de contar com uma extensa bibliografia das áreas de atuação da unidade, a biblioteca possui um em seu o acervo, apostilas, periódicos nacionais, softwares educacionais, fitas de vídeo e CD-ROMs. Computadores com acesso à internet e espaço para leitura compõem o espaço de atendimento aos clientes.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli37.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Jundiaí</b> <br/>
R. Vicente Magaglio, 50 <br/>
Tel: (11) 4586-8228 <br/>
E-mail: <a href="mailto:jundiai.biblioteca@sp.senac.br">jundiai.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca possui um acervo de aproximadamente 960 títulos, incluindo livros, apostilas, periódicos, softwares educacionais, fitas de vídeo e cassete (Inglês e Espanhol) e CD-ROMs.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli38.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Limeira</b> <br/>
R. Quadros Sobrinho, 1 <br/>
Tel: (19) 3451-4488 <br/>
E-mail: <a href="mailto:limeira.biblioteca@sp.senac.br">limeira.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca conta com oito terminais de computadores ligados à Internet, 1.645 títulos entre livros, vídeos e CD-ROMs e cerca de 300 exemplares entre jornais e revistas. Além de contar exibições de documentários, é um importante espaço para apresentações culturais e exposições de arte. Há também um mural com dicas de saúde, trabalho, qualidade de vida e entretenimento que traz até o que está em cartaz nos cinemas da cidade.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli39.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Marília</b> <br/>
R. Paraíba, 125 <br/>
Tel: (14) 3433-8933 <br/>
E-mail: <a href="mailto:marilia.biblioteca@sp.senac.br">marilia.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca possui uma infra-estrutura ampla que conta com três microcomputadores com acesso à internet, scanners, vários títulos de livros, de fitas de vídeos e de periódicos para o desenvolvimento educacional. A troca de informações diária com alunos e professores, propiciando um ambiente agradável para o aprender.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli40.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Piracicaba</b> <br/>
R. Monsenhor Manoel Francisco Rosa, 900 <br/>
Tel: (19) 3434-9700 <br/>
E-mail: <a href="mailto:piracicaba.biblioteca@sp.senac.br">piracicaba.biblioteca@sp.senac.br</a> 
  
<p>A unidade disponibiliza para clientes, educadores e população em geral um espaço criado para complementar o trabalho educacional oferecido pela Unidade. A biblioteca conta atualmente com um acervo de 1600 livros, 25 títulos de periódicos, 350 fitas de vídeo, 18 mapas, 70 projetos e 3 computadores com acesso gratuito à Internet. </p>

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli41.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Presidente Prudente</b> <br/>
 Av. Manoel Goulart, 2881 <br/>
Tel:(18) 222-9122 <br/>
E-mail: <a href="mailto:presidenteprudente.biblioteca@sp.senac.br">presidenteprudente.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca possui um acervo de 2500 títulos e quatro computadores à disposição de pesquisas. Atende as áreas de Administração e Negócios, Decoração, Design e Criação, Hotelaria, Iniciação em Informática, Internet, Marketing e Vendas, Meio Ambiente, Programação de Computador, Redes e Hardware, Rádio e Áudio, Saúde, Saúde e Segurança no Trabalho, Telecomunicações, Teatro, Turismo, Urbanismo e Paisagismo, incluindo obras Literárias.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli42.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Ribeirão Preto</b> <br/>
Av. Capitão Salomão, 2133 <br/>
Tel: (16) 2111-1200<br/> 
E-mail: <a href="mailto:ribeiraopreto.biblioteca@sp.senac.br">ribeiraopreto.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca está em um novo e moderno espaço de 214,50 m2 com um mezanino onde 17 computadores estão disponíveis para pesquisa, consulta e estudos, que está à disposição de educadores, clientes, colaboradores e comunidade. O acervo é composto por mais de 2200 itens, entre livros, apostilas, periódicos nacionais, softwares educacionais, fitas de vídeo e CD-ROMs. Entre os serviços oferecidos estão: consulta ao acervo, empréstimo domiciliar de livros e periódicos, acesso à Internet, uso de microcomputadores para digitação de trabalhos e impressão, jornais diários e orientação individualizada ao cliente.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli43.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Rio Claro</b> <br/>
Avenida Dois, 720 <br/>
Tel: (19) 3524-6631 <br/>
E-mail: <a href="mailto:rioclaro.biblioteca@sp.senac.br">rioclaro.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca abriga um acervo de 800 itens, entre livros, periódicos, CD-ROMs e fitas de vídeo. Possui microcomputadores com acesso à internet, televisão e aparelho de vídeo. Apesar de pequena em dimensão, é de fácil acesso, arejada e confortável, dispondo de um local apropriado e convidativo para que o usuário desfrute e desenvolva o prazer pela leitura e pela pesquisa.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli44.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Santos</b> <br/>
Avenida Conselheiro Nébias, 309 / 313 <br/>
Tel: (13) 3222-4940 <br/>
E-mail: <a href="mailto:santos.biblioteca@sp.senac.br">santos.biblioteca@sp.senac.br</a> 
  
<p>A Biblioteca do Senac Santos está de portas abertas ao público em geral, de segunda a sexta-feira, das 13 às 21 horas, e aos sábados, das 9 às 12h45. Possui um acervo com mais de 1.400 títulos, que abrangem as áreas de Administração e Negócios, Artes, Beleza, Gastronomia, Hotelaria, Informática e Saúde, além de jornais, revistas, CDs, Cds-rom, fitas de vídeo e DVDs. Conta, ainda, com os mais modernos recursos tecnológicos para facilitar e estimular pesquisas, inclusive com acesso à Internet, o que proporciona acesso rápido às bases de dados nacionais e internacionais. Os interessados também encontram um ambiente propício para o desenvolvimento de trabalhos, pois são disponibilizadas quatro mesas projetadas para estudos individuais e em grupo.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli45.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac São Carlos</b> <br/>
R. Episcopal, 700 <br/>
Tel: (16) 3371 8228 <br/>
E-mail: <a href="mailto:saocarlos.biblioteca@sp.senac.br">saocarlos.biblioteca@sp.senac.br</a> 
  
<p> A biblioteca é um espaço para pesquisa, consultas, leitura, estudos, utilização de computadores e acesso à internet. Tudo isso está à disposição de educadores, clientes, colaboradores e outras pessoas interessadas. O local recebe, organiza e dissemina informações com o objetivo de dar suporte às atividades educacionais promovidas pela instituição. Compõem o acervo: livros, dicionários, atlas, apostilas, revistas, softwares educacionais, fitas de vídeo, CD-ROMs e projetos desenvolvidos pelos alunos. Entre os serviços oferecidos, estão: consulta, empréstimos e orientação individualizada e empréstimo domiciliar de livros, revistas, fitas de vídeo e CD-ROMs aos usuários cadastrados.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli46.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac São João da Boa Vista</b> <br/>
Rua São João, 204 <br/>
Tel: (19) 3623-2702  Ramal 35 <br/>
E-mail: <a href="mailto:sjboavista@sp.senac.br">sjboavista@sp.senac.br</a> 
  
<p>A biblioteca possui um acervo com mais de mil títulos, incluindo: livros, CD-ROMs e fitas de vídeos para empréstimo aos usuários cadastrados. Além disso, tem revistas, jornais, computadores com acesso à Internet para pesquisas educacionais e digitação de trabalhos e TV com vídeo. As obras são especializadas nas áreas de Informática, Saúde, Saúde Ocupacional, Estética, Administração e Negócios, Saúde Holística e Beleza.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli47.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac São José dos Campos </b><br/>
R. Saigiro Nakamura, 400 <br/>
Tel: (12) 3929-2300 <br/>
E-mail: <a href="mailto:sjcampos.biblioteca@sp.senac.br">sjcampos.biblioteca@sp.senac.br</a> 
  
<p> A biblioteca tem um acervo com três mil volumes: dois mil títulos de livros, 450 fitas de vídeos, 37 periódicos nacionais, 50 CD-ROMs. Computadores conectados à internet, impressora e scanner propiciam aos clientes a realização de pesquisas e trabalhos. Moderno e amplo, o espaço possui recursos e equipamentos que viabilizam o aprendizado e a troca de experiências e informações em um ótimo ambiente.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli48.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac São José do Rio Preto</b> <br/>
 R. Jorge Tibiriçá, 3518 <br/>
Tel: (17) 2139-1677 <br/>
E-mail: <a href="mailto:sjriopreto.biblioteca@sp.senac.br">sjriopreto.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca inaugurada em 2005, com um espaço de 201 m², oferece uma infra-estrutura com mesas e salas para estudo individual ou em grupo, TVs com vídeo cassete e DVD e seis computadores para acesso à Internet. Seu acervo é composto por cerca de 3.000 títulos, entre livros, jornais, revistas, apostilas, fitas de vídeo e projetos de alunos, relacionados às áreas de atuação da unidade.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli49.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"><b>Senac Sorocaba</b> <br/>
R. Coronel Nogueira Padilha, 2392 <br/>
Tel: (15) 3227-2929 <br/>
E-mail: <a href="mailto:sorocaba.biblioteca@sp.senac.br">sorocaba.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca desenvolve programações culturais que enriquecem, integram e complementam a programação desenvolvida pela unidade. O espaço também possui acervo de livros, periódicos e fitas de vídeo.</p>
 

			</td>
</tr>
<tr>
				<td colspan="2"><img src="{$dir_img}LinhaPonti.gif" vspace="8" /></td>
				
            </tr>
			 <tr>
			<td align="center" valign="top"><img src="{$dir_img}NossasBibli50.jpg" hspace="15" vspace="8" border="0"/></td>
			<td class="tdTabin"> 
			<b>Senac Taubaté</b><br/> 
R. Nelson Freire Campello, 202<br/> 
Tel: (12) 232-5066 <br/>
E-mail: <a href="mailto:taubate.biblioteca@sp.senac.br">taubate.biblioteca@sp.senac.br</a> 
  
<p>A biblioteca possui quatro computadores com acesso à Internet, uma TV, um vídeo e um acervo de 650 títulos, incluindo livros, períódicos, fitas de vídeo e CD-ROMs.</p>
 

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
