<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:include href="paginacao.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>

  <xsl:template name="upper-case">
    <xsl:param name="param" />

	<xsl:variable name="vLowercaseChars_CONST">áàâãäéèêëíìîïóòôõöúùûüýçñabcdefghijklmnopqrstuvwxyz</xsl:variable>
    <xsl:variable name="vUppercaseChars_CONST">ÁÀÂÃÄÉÈÊËÍÌÎÏÓÒÔÕÖÚÙÛÜÝÇÑABCDEFGHIJKLMNOPQRSTUVWXYZ</xsl:variable>
	
	<xsl:value-of select="translate($param, $vLowercaseChars_CONST, $vUppercaseChars_CONST)"/>
  </xsl:template>

  <!-- Autores Detalhe -->
  <xsl:template match="record" mode="autores_detalhe">
	<xsl:if test="nome != ''"><b><label message="nome"></label>: </b> <xsl:text> </xsl:text><xsl:value-of select="nome"/><br/></xsl:if>
	<xsl:if test="desc_tipo != ''"><b><label message="tipo"></label>: </b> <xsl:text> </xsl:text><xsl:value-of select="desc_tipo"/><br/></xsl:if>
	<xsl:if test="qualif != ''"><b><label message="qualif"></label>: </b> <xsl:text> </xsl:text><xsl:value-of select="qualif"/><br/></xsl:if>
	<xsl:if test="nasc_morte != ''">
		<xsl:choose>
			<xsl:when test="tipo = 'PF'"><b><label message="nascMorte"></label>: </b> <xsl:text> </xsl:text></xsl:when>						
			<xsl:otherwise><b><label message="data"></label>: </b> <xsl:text> </xsl:text></xsl:otherwise>
		</xsl:choose>
		<xsl:value-of select="nasc_morte"/><br/>
	</xsl:if>
	<xsl:if test="local != ''"><b><label message="local"></label>: </b> <xsl:text> </xsl:text><xsl:value-of select="local"/><br/></xsl:if>
	<xsl:if test="email != ''"><b><label message="email"></label>: </b> <xsl:text> </xsl:text><xsl:value-of select="email"/><br/></xsl:if>
	<xsl:if test="url != ''"><b><label message="site"></label>: </b> <xsl:text> </xsl:text><xsl:value-of select="url"/><br/></xsl:if>
	<xsl:if test="fonte != ''"><b><label message="fontes"></label>: </b> <xsl:text> </xsl:text><xsl:value-of select="fonte"/><br/></xsl:if>
  </xsl:template>
  
  <!-- Autores Principais -->
  <xsl:template match="autores" mode="principal">
  	<xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="varexp_default" select="./parent::record/parent::obras/parent::record/geral/record/exp_default" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />

    <xsl:text> </xsl:text>
    <xsl:for-each select="record[tipo_entrada = 1 or tipo_entrada = 2]">
    	<label id="lblaut{position()}[{cod_record}]" class="LabelAutor">
	  		<a class="LinksLista" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;'+escape('{tit1}')+'&quot;/AUTOR', 'vbibltit0', 'Resp', true, onCarregadoBusca)">
   				<xsl:value-of select="nome"/>
			</a>
			<div id="detlblaut{position()}[{cod_record}]" class="detalheDisp" nowrap="nowrap" style="display:none">
				<xsl:apply-templates select="." mode="autores_detalhe"/>
				<div id="subdetlblaut{position()}[{cod_record}]" nowrap="nowrap" style="display:none; margin-top:5px;"></div>
			</div>			
	    </label>
   		<xsl:if test="qualif != '' and tipo_entrada = 2"><xsl:text> (</xsl:text><xsl:value-of select="qualif"/>)</xsl:if>
   		<xsl:if test="nasc_morte != ''"><img src="{$dir_img}refTransparente.gif"/><xsl:text> [</xsl:text><xsl:value-of select="nasc_morte"/>]</xsl:if>
   		<xsl:choose>
   			<xsl:when test="position() != last()"><xsl:text>; </xsl:text></xsl:when>
			<xsl:otherwise><xsl:text>.</xsl:text></xsl:otherwise>
   		</xsl:choose>
    </xsl:for-each>   
  </xsl:template>
  
  <!-- Autores Secundarios -->
  <xsl:template match="autores" mode="secundario">
  	<xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="varexp_default" select="./parent::record/parent::obras/parent::record/geral/record/exp_default" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
    <xsl:text> </xsl:text>

    <xsl:for-each select="record[tipo_entrada = 3 or tipo_entrada = 4 or tipo_entrada = 5]">
   		<xsl:if test="qualif != '' and tipo_entrada = 4">
   			<xsl:value-of select="qualif"/><xsl:text>: </xsl:text>
   		</xsl:if>
		<label id="lblsec{position()}[{cod_record}]" class="LabelAutor">
	  		<a class="LinksLista" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;'+escape('{tit1}')+'&quot;/AUTOR', 'vbibltit0', 'Resp', true, onCarregadoBusca)">
   				<xsl:value-of select="nome"/>
			</a>
			<div id="detlblsec{position()}[{cod_record}]" class="detalheDisp" nowrap="nowrap" style="display:none">
				<xsl:apply-templates select="." mode="autores_detalhe"/>
				<div id="subdetlblsec{position()}[{cod_record}]" nowrap="nowrap" style="display:none; margin-top:5px;"></div>
			</div>
	    </label>
    	<xsl:if test="qualif != '' and tipo_entrada = 3"><xsl:text> (</xsl:text><xsl:value-of select="qualif"/>)</xsl:if>
    	<xsl:if test="nasc_morte != ''"><img src="{$dir_img}refTransparente.gif"/><xsl:text> [</xsl:text><xsl:value-of select="nasc_morte"/>]</xsl:if>
		<xsl:choose>
   			<xsl:when test="position() != last()"><xsl:text>; </xsl:text></xsl:when>
			<xsl:otherwise><xsl:text>.</xsl:text></xsl:otherwise>
   		</xsl:choose>
    </xsl:for-each>   
  </xsl:template>  
  
  <!-- Todos os Autores -->
  <xsl:template match="autores">
  	<xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="varexp_default" select="./parent::record/parent::obras/parent::record/geral/record/exp_default" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
    <tr >
        <td valign="top" nowrap="nowrap" class="CamposDadosCompletos"><label message="autor_es"></label>:</td>
        <td>
		    <xsl:for-each select="record">
		    	<xsl:if test="qualif != '' and tipo_entrada = 4">
		   			<xsl:value-of select="qualif"/><xsl:text>: </xsl:text>
		   		</xsl:if>
				<label id="lblaut{position()}[{cod_record}]" class="LabelAutor">
			  		<a class="LinksLista" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;'+escape('{tit1}')+'&quot;/AUTOR', 'vbibltit0', 'Resp', true, onCarregadoBusca)">
		   				<xsl:value-of select="nome"/>
					</a>
					<div id="detlblaut{position()}[{cod_record}]" class="detalheDisp" nowrap="nowrap" style="display:none">
						<xsl:apply-templates select="." mode="autores_detalhe"/>
						<div id="subdetlblaut{position()}[{cod_record}]" nowrap="nowrap" style="display:none; margin-top:5px;"></div>
					</div>
			    </label>
		   		<xsl:if test="qualif != '' and (tipo_entrada = 2 or tipo_entrada = 3)"><xsl:text> (</xsl:text><xsl:value-of select="qualif"/>)</xsl:if>
		   		<xsl:if test="nasc_morte != ''"><img src="{$dir_img}refTransparente.gif"/><xsl:text> [</xsl:text><xsl:value-of select="nasc_morte"/>]</xsl:if>
				<br/>				
		    </xsl:for-each>
		</td>
	</tr>
  </xsl:template>
 
  <!-- Titulo -->
  <xsl:template match="record" mode="titulo">
	<xsl:variable name="varmodelo_resultado" select="./parent::record/parent::obras/parent::record/geral/record/modelo_resultado" />
    <xsl:text> </xsl:text>
    <xsl:for-each select=".">
	  <font class="td_tabin">
	  	<xsl:if test="((tipo != 'ART') or (tipo != 'PLV') or (tipo != 'PTD')) and ($varmodelo_resultado = 1)">
	  	  <xsl:attribute name="class">Destaque</xsl:attribute>
	  	</xsl:if>
	  	<xsl:if test="titulo_artigo != ''">
	  	  <xsl:value-of select="titulo_artigo"/><xsl:text> </xsl:text>
	  	</xsl:if> 
	  	<xsl:value-of select="titulo_inicio"/>
	  </font> 
	  <xsl:if test="titulo_subtit != ''"><xsl:text>: </xsl:text><xsl:value-of select="titulo_subtit"/></xsl:if>
	  <xsl:if test="concat(titulo_artigo, titulo_inicio, titulo_subtit) != ''">.</xsl:if>    
    </xsl:for-each>
  </xsl:template> 
  
  <!-- Editores -->  
  <xsl:template match="editores">
  	<xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="varexp_default" select="./parent::record/parent::obras/parent::record/geral/record/exp_default" />
	<xsl:variable name="varmodelo_resultado" select="./parent::record/parent::obras/parent::record/geral/record/modelo_resultado" />
	<xsl:text> </xsl:text>
   	<xsl:for-each select="record">
	  <label id="lble{cod_record}{position()}" class="Label">
	  	<a class="LinksLista" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;'+escape('{tit1}')+'&quot;/EDITOR', 'vbibltit0', 'Resp', true, onCarregadoBusca)">
   	   	  <xsl:value-of select="nome"/>
	    </a>
		<div id="detlble{cod_record}{position()}" class="detalheDisp" nowrap="nowrap" style="display:none">
		  <xsl:if test="nome != ''"><b><label message="nome"></label>: </b><xsl:value-of select="nome"/><br/></xsl:if>
		  <xsl:if test="razao != ''"><b><label message="razaoSocial"></label>: </b><xsl:value-of select="razao"/><br/></xsl:if> 
		  <xsl:if test="contato != ''"><b><label message="contato"></label>: </b><xsl:value-of select="contato"/><br/></xsl:if> 
		  <xsl:if test="telefone != ''"><b><label message="telefone"></label>: </b><xsl:value-of select="telefone"/><br/></xsl:if> 
		  <xsl:if test="fax != ''"><b><label message="fax"></label>: </b><xsl:value-of select="fax"/><br/></xsl:if> 
		  <xsl:if test="email != ''"><b><label message="email"></label>: </b><xsl:value-of select="email"/><br/></xsl:if> 
		  <xsl:if test="www != ''"><b><label message="site"></label>: </b><xsl:value-of select="www"/><br/></xsl:if>
		</div>			
	  </label>
	  <xsl:choose>
	  	<xsl:when test="$varmodelo_resultado = 1">
	  		<xsl:if test="position() != last()">;<xsl:text> </xsl:text></xsl:if><xsl:if test="position() = last()">,</xsl:if>
	    </xsl:when>
		<xsl:otherwise>
			<xsl:if test="position() != last()"><br/></xsl:if>
	    </xsl:otherwise>
	  </xsl:choose>
   	</xsl:for-each>
  </xsl:template>  
  
  <!-- Editor, Localização e data --> 
  <xsl:template match="record" mode="imprenta">
    <xsl:text> </xsl:text>
	<xsl:choose>
	  <xsl:when test="(count(editores/record) = 0) and (string-length(local) = 0)"><xsl:text>[S.l. : s.n.], </xsl:text></xsl:when>
	  <xsl:when test="string-length(local) = 0"><xsl:text>[S.l.]: </xsl:text><xsl:apply-templates select="editores"/><xsl:text> </xsl:text></xsl:when>
	  <xsl:when test="count(editores/record) = 0"><xsl:value-of select="local"/><xsl:text>: [s.n.], </xsl:text></xsl:when>
	  <xsl:otherwise>
		<xsl:value-of select="local"/><xsl:text>: </xsl:text><xsl:apply-templates select="editores"/><xsl:text> </xsl:text>
	  </xsl:otherwise>
	</xsl:choose>
	<xsl:choose>
	  <xsl:when test="data_pub != ''">
	  	<xsl:value-of select="data_pub"/><xsl:text>.</xsl:text>
	  </xsl:when>
	  <xsl:otherwise>
	     <xsl:text> [S.d.].</xsl:text>
	  </xsl:otherwise>
	</xsl:choose>
  </xsl:template>  
  
  <!-- Localização e data --> 
  <xsl:template match="record" mode="local_data">
    <xsl:text> </xsl:text>
	<xsl:choose>
	  <xsl:when test="(string-length(local) != 0) and (string-length(data_pub) != 0)"><xsl:apply-templates select="local"/><xsl:text>, </xsl:text><xsl:apply-templates select="data_pub"/><xsl:text>.</xsl:text></xsl:when>
	  <xsl:when test="string-length(local) != 0"><xsl:apply-templates select="data_pub"/><xsl:text>.</xsl:text></xsl:when>
	  <xsl:when test="string-length(data_pub) != 0"><xsl:apply-templates select="local"/><xsl:text>.</xsl:text></xsl:when>
	</xsl:choose>
  </xsl:template> 

  <!-- Distribuidores -->  
  <xsl:template match="distribuidores">
	<xsl:text> </xsl:text>
    <xsl:variable name="tot_edi" select="count(record)"/>
   	<xsl:for-each select="record">
   	  <xsl:value-of select="nome"/>
   	  <xsl:if test="position() != $tot_edi">;<xsl:text> </xsl:text></xsl:if><xsl:if test="position() = $tot_edi">,</xsl:if>
   	</xsl:for-each>
  </xsl:template>
  
  <!-- Instrutores -->  
  <xsl:template match="instituicoes">
	<xsl:text> </xsl:text>
    <xsl:variable name="tot_edi" select="count(record)"/>
   	<xsl:for-each select="record">
   	  <xsl:value-of select="nome"/>
   	  <xsl:if test="position() != $tot_edi">;<xsl:text> </xsl:text></xsl:if><xsl:if test="position() = $tot_edi">,</xsl:if>
   	</xsl:for-each>
  </xsl:template>  
  
  <!-- Fabricantes -->  
  <xsl:template match="fabricantes">
	<xsl:text> </xsl:text>
    <xsl:variable name="tot_edi" select="count(record)"/>
   	<xsl:for-each select="record">
   	  <xsl:value-of select="nome"/>
   	  <xsl:if test="position() != $tot_edi">;<xsl:text> </xsl:text></xsl:if><xsl:if test="position() = $tot_edi">,</xsl:if>
   	</xsl:for-each>
  </xsl:template>
  
  <!-- Fonte -->
  <xsl:template match="record" mode="fonte">
	<xsl:text> </xsl:text>
	<xsl:if test="fonte != ''">
		<xsl:text> In: </xsl:text>
		<font class="Destaque">
			<xsl:value-of select="fonte" />
			<xsl:if test="substring(fonte, string-length(fonte), 1) != '.'"><xsl:text>.</xsl:text></xsl:if>
		</font>
	</xsl:if>
  </xsl:template>  
  
  <!-- Campos com "ponto" no final -->
  <xsl:template match="colacao|notas|edicao|data_pub|fonte|fasc_data|fasc_ano|periodicidade|issn|duracao|local|grau|descricao" mode="point">
    <xsl:text> </xsl:text><xsl:value-of select="."/>
    <xsl:if test="substring(., string-length(.), 1) != '.'">
      <xsl:text>.</xsl:text>
    </xsl:if>  
  </xsl:template>
  
  <!-- Campos com "ponto" no final -->
  <xsl:template match="colacao|edicao">
    <xsl:apply-templates select="." mode="point"/>  
  </xsl:template>
  
  <!-- Campo-Conteudo -->
  <xsl:template name="tabela">
	<xsl:param name="label"/>
	<xsl:param name="campo"/>
	<xsl:if test="string-length($campo) != 0">
	  <tr >
	    <td valign="top" nowrap="nowrap" class="CamposDadosCompletos"><xsl:copy-of select="$label"/>:</td>
	    <td>
	      <xsl:apply-templates select="$campo"/>
	    </td>
	  </tr>
	</xsl:if>
  </xsl:template>
  
  <!-- Links -->
  <xsl:template match="links">
	<xsl:text> </xsl:text>
   	<xsl:for-each select="record">
   	  <a class="LinksLista" target="_blank" href="{url}"><xsl:value-of select="descricao"/></a>
   	  <xsl:if test="position() != last()">;<xsl:text> </xsl:text></xsl:if><xsl:if test="position() = last()">.</xsl:if>
   	</xsl:for-each>
  </xsl:template>
  <!-- Links Disponiveis -->
  <xsl:template match="links" mode="disponivel">
	<xsl:text> Disponível: </xsl:text>
	<xsl:apply-templates select="."/>
  </xsl:template>
  <!-- Links Tabela -->
  <xsl:template match="links" mode="tabela">
    <tr >
	  <td valign="top" nowrap="nowrap" class="CamposDadosCompletos">Link(s):</td>
	  <td>
	   	<xsl:apply-templates select="."/>
	  </td>
	</tr>
  </xsl:template>  
  
  <!-- Campos com "virgula" no final -->  
  <xsl:template match="fasc_volume|fasc_numero">  
	<xsl:if test="name() = 'fasc_volume'"><xsl:text> v. </xsl:text></xsl:if>
	<xsl:if test="name() = 'fasc_numero'"><xsl:text> n. </xsl:text></xsl:if>
	<xsl:value-of select="."/><xsl:text>,</xsl:text>
  </xsl:template>  
  
  <!-- Grau - Instituicao -->  
  <xsl:template match="record" mode="grau_instituicao">
    <xsl:choose>
      <xsl:when test="(string-length(grau) != 0) and (count(instituicoes/record) != 0)">
        <xsl:text> </xsl:text><xsl:value-of select="grau"/><xsl:text> -</xsl:text>
      </xsl:when>
      <xsl:otherwise>
    	<!-- grau --><xsl:apply-templates select="grau" mode="point"/>
      </xsl:otherwise>
    </xsl:choose>
    <!-- instituicao --><xsl:apply-templates select="instituicoes"/>
  </xsl:template>
  
  <!-- Identidade Visual -->
  <xsl:template match="anexos" mode="id_visual">
	<!-- Variaveis -->
	<xsl:variable name="dir_doc" select="./parent::record/parent::obras/parent::record/geral/record/dir_doc" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
	<xsl:variable name="varlogado" select="./parent::record/parent::obras/parent::record/geral/record/logado" />

	<xsl:for-each select="record">
		<xsl:if test="id_visual = 1">
			<a style="position:relative" href="{$dir_doc}{caminho}">
				<!-- Se for acesso restrito e que esteja deslogado -->
				<xsl:choose>
					<xsl:when test="(forma_acesso = 1) and ($varlogado = 'False')">
						<xsl:attribute name="href"><xsl:text>javascript: alert(message.msg19)</xsl:text></xsl:attribute>
					</xsl:when>
					<xsl:otherwise>
						<!-- Verifica se é imagem compativel para usar o LightBox -->
						<xsl:if test="(extensao = 'JPG')or(extensao = 'JPEG')or(extensao = 'JPE')or(extensao = 'GIF')or(extensao = 'PNG')or(extensao = 'PDF')or(extensao = 'BMP')">
							<xsl:attribute name="rel"><xsl:text>lightbox</xsl:text></xsl:attribute>
						</xsl:if>
					</xsl:otherwise>
				</xsl:choose>
				<!-- Imagem -->
				<img src="{$dir_doc}{caminho_thumb}" width="100" height="120" class="RefFotos">
					<xsl:attribute name="alt"><xsl:value-of select="descricao"/></xsl:attribute>
					<xsl:attribute name="title"><xsl:value-of select="descricao"/></xsl:attribute>
					<xsl:choose>
						<!-- Se for acesso restrito e que esteja deslogado --> 
						<xsl:when test="(forma_acesso = 1) and ($varlogado = 'False')">
							<xsl:attribute name="src">
								<xsl:value-of select="$dir_img"/>
								<xsl:choose>
									<!-- Documento Restrito -->
									<xsl:when test="extensao = 'PDF'">
										<xsl:text>refDocRestrita.gif</xsl:text>
									</xsl:when>
									<!-- Imagem Restrita -->
									<xsl:otherwise>
										<xsl:text>refImagemRestrita.gif</xsl:text>
									</xsl:otherwise>
								</xsl:choose>
							</xsl:attribute>							
						</xsl:when>
						<xsl:otherwise>
							<xsl:variable name="caminho_thumb_upper">
								<xsl:call-template name="upper-case">
					          		<xsl:with-param name="param" select="caminho_thumb"/>
					        	</xsl:call-template>
							</xsl:variable>
							<xsl:choose>
								<!-- Se a extensão da imagem for que o browser interpreta --> 
								<xsl:when test="contains($caminho_thumb_upper, '.JPG') or contains($caminho_thumb_upper, '.JPEG') or contains($caminho_thumb_upper, '.JPE') or contains($caminho_thumb_upper, '.GIF') or contains($caminho_thumb_upper, '.PNG') or contains($caminho_thumb_upper, '.BMP')">
									<xsl:if test="string-length(caminho_thumb) = 0">
					  					<xsl:attribute name="src"><xsl:value-of select="$dir_img"/><xsl:text>refSemThumb.gif</xsl:text></xsl:attribute>
									</xsl:if>
								</xsl:when>
								<!-- Se for PDF -->
								<xsl:when test="extensao = 'PDF'">
									<xsl:attribute name="src"><xsl:value-of select="$dir_img"/><xsl:text>refPdf.gif</xsl:text></xsl:attribute>  	
								</xsl:when>
								<!-- Se a extensão da imagem não for que o browser interpreta -->
								<xsl:otherwise>
									<xsl:attribute name="src"><xsl:value-of select="$dir_img"/><xsl:text>refImagem.gif</xsl:text></xsl:attribute>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:otherwise>
					</xsl:choose>
				</img>
				<!-- Extensões de imagens que não são interpretadas pelo browser -->
				<xsl:if test="(extensao != 'JPG')and(extensao != 'JPEG')and(extensao != 'JPE')and(extensao != 'GIF')and(extensao != 'PNG')and(extensao != 'PDF')and(extensao != 'BMP')">
					<xsl:if test="string-length(caminho_thumb) = 0">		
						<div class="extensao"><xsl:value-of select="extensao"/></div>
					</xsl:if>
				</xsl:if>
			</a>
		</xsl:if>
	</xsl:for-each>
  </xsl:template>
  
  <!-- Anexos -->
  <xsl:template match="anexos">
	<!-- Variaveis -->
	<xsl:variable name="dir_doc"   select="./parent::record/parent::obras/parent::record/geral/record/dir_doc" />
	<xsl:variable name="dir_img"   select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
	<xsl:variable name="varlogado" select="./parent::record/parent::obras/parent::record/geral/record/logado" />
	<xsl:variable name="varalias"  select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="total"     select="count(record)" />
	
	<xsl:for-each select="record[position()=1]">
		<!-- Link -->
		<a style="position:relative" href="{$dir_doc}{caminho}">
			<!-- Se tive apenas uma imagem
			<xsl:choose>
				<xsl:when test="$total = 1">
					Se for acesso restrito e que esteja deslogado
					<xsl:choose>
						<xsl:when test="(forma_acesso = 1) and ($varlogado = 'False')">
							<xsl:attribute name="href"><xsl:text>javascript: alert(message.msg19)</xsl:text></xsl:attribute>
						</xsl:when>
						<xsl:otherwise>
							Verifica se é imagem compativel para usar o LightBox
							<xsl:choose>
								<xsl:when test="(extensao = 'JPG')or(extensao = 'JPEG')or(extensao = 'JPE')or(extensao = 'GIF')or(extensao = 'PNG')or(extensao = 'PDF')or(extensao = 'BMP')">
									<xsl:attribute name="rel"><xsl:text>lightbox</xsl:text></xsl:attribute>
								</xsl:when>
								Nao nao for, abre em uma nova aba
								<xsl:otherwise>
									<xsl:attribute name="target"><xsl:text>_blanck</xsl:text></xsl:attribute>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:otherwise>
					</xsl:choose>		
				</xsl:when>
				Se tiver mais de uma imagem
				<xsl:otherwise>-->
					<xsl:attribute name="href">javascript: void(0)</xsl:attribute>
					<xsl:attribute name="onclick">ctygNextPag( '?acao=anexo&amp;cod_acervo=<xsl:value-of select="codigo"/>&amp;alias=<xsl:value-of select="$varalias"/>', 'vbiblane0', 'Resp', true, onCarregadoImagens)</xsl:attribute>
				<!--</xsl:otherwise>
			</xsl:choose>-->
			<!-- Image -->
			<input type="image" style="margin-right:15px" message="visualizarImagens" align="absmiddle" border="0" src="{$dir_img}refFoto.gif" />
		</a>
	</xsl:for-each>
  </xsl:template>
  
  <!-- Documentos -->
  <xsl:template match="documentos">
  	<!-- Variaveis -->
	<xsl:variable name="dir_doc" select="./parent::record/parent::obras/parent::record/geral/record/dir_doc" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
	<xsl:variable name="varlogado" select="./parent::record/parent::obras/parent::record/geral/record/logado" />
	<xsl:variable name="varalias"  select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="total"     select="count(record)" />
	
	<xsl:for-each select="record[position()=1]">
		<!-- Link -->
		<a class="LinksLista" href="javascript:void(0)" onclick="windowOpen('{$dir_doc}{caminho}', 'Documentos')">
			<!-- Se tive apenas um documento 
			<xsl:choose>
				<xsl:when test="$total = 1">
					Se for acesso restrito e que esteja deslogado
					<xsl:choose>
				  		<xsl:when test="(forma_acesso = 1) and ($varlogado = 'False')">
				  			<xsl:attribute name="onclick"><xsl:text>alert(message.msg19);</xsl:text></xsl:attribute>	  			
				  		</xsl:when>
						<xsl:otherwise>
							<xsl:if test="string-length(msg_alerta) != 0">
							 	<xsl:attribute name="onclick"><xsl:text>if(confirm('</xsl:text><xsl:value-of select="msg_alerta"/><xsl:text>')){windowOpen('</xsl:text><xsl:value-of select="$dir_doc"/><xsl:value-of select="caminho"/><xsl:text>')}</xsl:text></xsl:attribute>
							</xsl:if>
						</xsl:otherwise>
					</xsl:choose>
					
				</xsl:when>
				Se tiver mais de um documento
				<xsl:otherwise>-->
					<xsl:attribute name="onclick">myLightbox.popup('?acao=anexo&amp;cod_acervo=<xsl:value-of select="codigo"/>&amp;documento=1&amp;alias=<xsl:value-of select="$varalias"/>', 'vbibldoc0', 'popup', 320, 270, onCarregadoLocalizacao)</xsl:attribute>
				<!--</xsl:otherwise>
			</xsl:choose>-->
			<!-- Image -->
			<input type="image" message="visualizarDocumentos" align="absmiddle" border="0" src="{$dir_img}refClips.gif" 
			 id="{codigo}docs"/> <label class="LinksLista" for="{codigo}docs" style="margin-right:15px;cursor:pointer;" > Visualizar Documentos</label>
		</a>
	</xsl:for-each>
  </xsl:template>
  
  <!-- Imprenta -->
  <xsl:template match="record" mode="imprenta-tabela">
  	<xsl:if test="tipo != 'ART' and tipo != 'HEM' and tipo != 'PEV' and tipo != 'PLV' and tipo != 'PTA' and tipo != 'PTC' and tipo != 'PTD' and tipo != 'PTF' and tipo != 'PTR' and tipo != 'AIN' and tipo != 'RCT'">
  	  <xsl:if test="string-length(local) != 0 or count(editores/record) != 0 or string-length(data_pub) != 0 or string-length(edicao) != 0">
      <tr >
        <td nowrap="nowrap" class="CamposDadosCompletos"><label message="imprenta"></label>:</td>
        <td>
	  	  <xsl:value-of select="local"/>
	  	  <xsl:if test="local != 0 and (count(editores/record) != 0 or string-length(data_pub) != 0)">
			<xsl:text>: </xsl:text>
	  	  </xsl:if>
	  	  <xsl:apply-templates select="editores"/>
	  	  <xsl:if test="count(editores/record) != 0 and string-length(data_pub) != 0">
			<xsl:text>, </xsl:text>
	  	  </xsl:if>
		  <xsl:apply-templates select="data_pub" mode="point"/>
  	  	  <xsl:apply-templates select="edicao" mode="point"/>
        </td>
      </tr>
	  </xsl:if>
	</xsl:if>
  </xsl:template>
  
  <!-- Fonte -->
  <xsl:template match="record" mode="fonte-tabela">
  	<xsl:if test="fonte != ''">
	    <xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
  		<!-- Fonte -->
	    <tr >
	      <td nowrap="nowrap" class="CamposDadosCompletos"><label message="fonte"></label>:</td>
	      <td>
	      	<!--<xsl:choose>
	      	  <xsl:when test="tipo != 'ART'">
				<xsl:value-of select="titulo_fonte|fonte" /> 
			  </xsl:when>
	      	  <xsl:otherwise>-->
			  
					<xsl:value-of select="fonte" />
					<xsl:if test="fasc_ano != ''">, <label message="anoMin"></label> <xsl:value-of select="fasc_ano" />
					</xsl:if>
					<xsl:if test="fasc_volume != ''">, v. <xsl:value-of select="fasc_volume" />
					</xsl:if>
					<xsl:if test="fasc_numero != ''">, n. <xsl:value-of select="fasc_numero" />
					</xsl:if>
					<xsl:if test="fasc_data != ''">, <xsl:value-of select="fasc_data" />
					</xsl:if>.
					
	      	  	
				<!--<xsl:if test="local != ''">, <xsl:apply-templates select="local"/>
				</xsl:if>
				<xsl:if test="fasc_ano != ''">, ano <xsl:value-of select="fasc_ano" />
				</xsl:if>
				<xsl:if test="fasc_volume != ''">, v. <xsl:value-of select="fasc_volume" />
				</xsl:if>
				<xsl:if test="fasc_numero != ''">, n. <xsl:value-of select="fasc_numero" />
				</xsl:if>
				<xsl:if test="colacao">, <xsl:value-of select="colacao" />
				</xsl:if>
				<xsl:if test="data_pub != ''">, <xsl:value-of select="data_pub" />
				</xsl:if>.-->
			<!--</xsl:otherwise>
	      	</xsl:choose>-->
		  </td>
	    </tr>
	</xsl:if>
  </xsl:template>
  
  <!-- Assuntos -->
  <xsl:template match="assuntos">
    <xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="varexp_default" select="./parent::record/parent::obras/parent::record/geral/record/exp_default" />
	<xsl:for-each select="record">
	  [<label id="lblass{position()}[{cod_record}]" class="LabelAssunto">
	  	<a class="RefAssunto" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;'+escape('{tit1}')+'&quot;/ASSUNTO', 'vbibltit0', 'Resp', true, onCarregadoBusca)"> 
		<xsl:value-of select="nome"/> 
		</a>
		<div id="detlblass{position()}[{cod_record}]" class="detalheDisp" nowrap="nowrap" style="display:none">
		</div>
	  </label>]
    </xsl:for-each>
  </xsl:template>
  <!-- Assuntos Tabela -->
  <xsl:template match="assuntos" mode="tabela">
    <tr >
      <td valign="top" nowrap="nowrap" class="CamposDadosCompletos"><label message="assunto_s"></label>:</td>
      <td>
        <xsl:apply-templates select="."/>
      </td>
    </tr>
  </xsl:template>
  <!-- Assuntos h6 -->
  <xsl:template match="assuntos" mode="h6">
    <h6 style="clear:both; width:100%;">
      <xsl:apply-templates select="."/>
    </h6>
  </xsl:template>	
  
  <!-- Comentarios -->
  <xsl:template name="comentarios">
  	<xsl:param name="comentarios" />
  	<xsl:param name="geral" />
	<xsl:param name="codigo" />
	<xsl:param name="position" />
	
	<xsl:if test="$geral/mostra_comentario = 1">
 		<xsl:variable name="varalias" select="$geral/alias" />
  	 	<xsl:variable name="dir_img" select="$geral/dir_img" />	
			
		<!-- Hanking dos comentarios (estrelas) -->
	  	<label id="lbls{$codigo}{$position}" class="Label">
			<div class="refStarGray" style="height:14px;">  		
				<div class="refStar" id="refStar{$codigo}"  style="width:50px;" >
					<xsl:attribute name="style">
						<xsl:choose>
							<xsl:when test="count($comentarios/record) != 0">
								width:<xsl:value-of select="(sum($comentarios/record/avaliacao) div count($comentarios/record)) * 14.8"/>px; 
							</xsl:when>
							<xsl:otherwise>
								width:0px;
							</xsl:otherwise>
						</xsl:choose>
					</xsl:attribute><xsl:text> </xsl:text>
				</div>
			</div>
			<div id="detlbls{$codigo}{$position}" class="detalheDisp" nowrap="nowrap" style="display:none">
				<xsl:choose>
					<xsl:when test="count($comentarios/record) != 0">
						<xsl:variable name="var_comentarios" select="$comentarios/record"/>
						<xsl:variable name="var_tot_coment" select="count($var_comentarios)"/>
						
						<div style="width:115px;">
							<div>
								<div style="float:left;text-align:right;width:45px;">
									<xsl:value-of select="format-number( (100 * count($var_comentarios[avaliacao=5])) div $var_tot_coment, '#.##0,0')"/>%
								</div>
								<div style="float:left;text-align:left;padding-left:3px;">- <label message="excelente"></label></div>
							</div>
							<div>
								<div style="float:left;text-align:right;width:45px;">
									<xsl:value-of select="format-number( (100 * count($var_comentarios[avaliacao=4])) div $var_tot_coment, '#.##0,0')"/>%
								</div>
								<div style="float:left;text-align:left;padding-left:3px;">- <label message="otimo"></label></div>
							</div>
							<div>
								<div style="float:left;text-align:right;width:45px;">
									<xsl:value-of select="format-number( (100 * count($var_comentarios[avaliacao=3])) div $var_tot_coment, '#.##0,0')"/>%
								</div>
								<div style="float:left;text-align:left;padding-left:3px;">- <label message="bom"></label></div>
							</div>
							<div>
								<div style="float:left;text-align:right;width:45px;">
									<xsl:value-of select="format-number( (100 * count($var_comentarios[avaliacao=2])) div $var_tot_coment, '#.##0,0')"/>%
								</div>
								<div style="float:left;text-align:left;padding-left:3px;">- <label message="regular"></label></div>
							</div>
							<div>
								<div style="float:left;text-align:right;width:45px;">
									<xsl:value-of select="format-number( (100 * count($var_comentarios[avaliacao=1])) div $var_tot_coment, '#.##0,0')"/>%
								</div>
								<div style="float:left;text-align:left;padding-left:3px;">- <label message="ruim"></label></div>
							</div>														
						</div>
					</xsl:when>
					<xsl:otherwise>
						<div style="width:115px;">
						0,0% - <label message="excelente"></label><br/>
						0,0% - <label message="otimo"></label><br/>														
						0,0% - <label message="bom"></label><br/>
						0,0% - <label message="regular"></label><br/>
						0,0% - <label message="ruim"></label>
						</div>
					</xsl:otherwise>
				</xsl:choose>
			</div>			
		</label>
		<!-- Icone comentario -->
		<div style="float: right;margin-right:10px;" id="comentario">
			<input type="image" message="comentariosSobreObra" src="{$dir_img}refComentario.gif" align="absmiddle" onclick="myLightbox.popup('?acao=lista&amp;alias={$varalias}&amp;view=vbiblcmt0&amp;codigo={$codigo}&amp;paginar=0&amp;order=cod_comentario desc', 'vbiblcmt0', 'popup', 447, 350, onCarregadoLocalizacao)"/>
		</div>
	</xsl:if>
  </xsl:template>	
  
  <!-- Rastro dos Clusters -->
  <xsl:template name="rastro">
  	<xsl:param name="geral" />
	
	<xsl:variable name="dir_img" select="$geral/dir_img" />
	<xsl:variable name="varalias" select="$geral/alias" />
  	<xsl:variable name="varexp_default" select="$geral/exp_default" />
	
  	<div class="CabecResul" style="margin:2px;padding:3px;">
		<!-- consulta -->
		<a class="LinksLista" href="javascript:ctygNextPag('?acao=geral&amp;uv=vbibltip1:tipos:descricao;vbiblsenacuni0:unidades:nome_unidade;vbiblidi0:idiomas:nome;vbiblaco0:areas:nome&amp;alias={$varalias}', 'consulta', 'Resp', true, onCarregadoConsulta)"><label message="consulta"></label></a>
		<!-- rastro -->
		<xsl:choose>
			<xsl:when test="count($geral/exp/record) != 0">
				<xsl:for-each select="$geral/exp/record">
					<xsl:text> » </xsl:text>
					<xsl:variable name="varposition" select="position()"/>
					<xsl:variable name="paramsExp">
						<xsl:for-each select="./parent::exp/record">
							<xsl:if test="position() &lt;= $varposition">
								<xsl:text>&amp;exp[]=</xsl:text><xsl:value-of select="valor"/>
							</xsl:if>
						</xsl:for-each>
					</xsl:variable>
					<a class="LinksLista" style="whitespace:nowrap" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}{$paramsExp}&amp;exp_default={$varexp_default}', 'vbibltit0', 'Resp', true, onCarregadoBusca)">
						<xsl:if test="position() = last()">
							<xsl:attribute name="style">whitespace:nowrap; font-weight:bold;</xsl:attribute>
						</xsl:if>
						<xsl:choose>
						<xsl:when test="(contains(valor,'&quot;') = 'true') and (position() > 1)">
							<xsl:value-of select="substring-before(substring-after(valor,'&quot;'),'&quot;')"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="valor"/>
						</xsl:otherwise>
						</xsl:choose>
					</a>
				</xsl:for-each>
			</xsl:when>
			<xsl:otherwise>
				<xsl:text> » </xsl:text>
				<a class="LinksLista" style="whitespace:nowrap; font-weight:bold;" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]={$geral/exp}&amp;exp_default={$varexp_default}', 'vbibltit0', 'Resp', true, onCarregadoBusca)">
					<xsl:value-of select="$geral/exp"/>
				</a>				
			</xsl:otherwise>			
		</xsl:choose>
	</div>
  </xsl:template>

  <!-- Resultado da Busca -->
  <xsl:template match="obras">
  	<!-- Variaveis -->
	<xsl:variable name="dir_doc" select="./parent::record/geral/record/dir_doc" />
	<xsl:variable name="dir_img" select="./parent::record/geral/record/dir_img" />
	<xsl:variable name="varalias" select="./parent::record/geral/record/alias" />
	<xsl:variable name="varlogado" select="./parent::record/geral/record/logado" />
	<xsl:variable name="varcod_consult" select="./parent::record/geral/record/cod_consult" />
	<xsl:variable name="varid_visual" select="./parent::record/geral/record/id_visual" />
	<xsl:variable name="varmodelo_resultado" select="./parent::record/geral/record/modelo_resultado" />
	<xsl:variable name="varlogin_instituicao" select="./parent::record/geral/record/login_instituicao" />
	
	<input type="hidden" id="pagina" value="{./parent::record/geral/record/pagina_atual}"/>
	
	<!-- Novo modelo de paginacao.xsl //-->
	<xsl:variable name="params">'vbibltit2', 'RespResultado', true, onCarregadoBusca</xsl:variable>
		
	<xsl:variable name="paginacao">
		<xsl:call-template name="paginacao">
		    <xsl:with-param name="geral" select="./parent::record/geral/record"/>
			<xsl:with-param name="params" select="$params"/>
			<xsl:with-param name="label"><xsl:if test="./parent::record/geral/record/acao = 'NOVA_AQUISICAO'"><label message="novasAquisicoes"></label></xsl:if></xsl:with-param>
		</xsl:call-template>
	</xsl:variable>
	<!-- Novo modelo de paginacao.xsl //-->
	
				<table cellpadding="3" cellspacing="2" border="0" align="center" width="100%">
		          <tr class="CabecResul">
		            <td>
		              	<!-- Novo modelo de paginacao.xsl //-->
						<xsl:copy-of select="$paginacao" />
		              	<!-- Novo modelo de paginacao.xsl //-->
		            </td>
		          </tr>
				  <tr class="CabecResul">
		            <td>
		          	  <!--INICIAO DA PAGINACAO//-->
		              <table cellpadding="0" cellspacing="0" border="0" width="100%">
		                <tr class="CabecResul">
							<td width="40%" align="left" nowrap="nowrap">
								<label message="selecionar"></label>:
							  <a href="javascript:marcarTodosCheckImpressao()" class="LinksLista" style="font-weight: normal">
		                       	<label message="todos"></label>
							  </a><xsl:text>, </xsl:text>
							  <a href="javascript:limparTodosCheckImpressao()" class="LinksLista" style="font-weight: normal">
		                       	<label message="nenhum"></label>
							  </a><xsl:text>, </xsl:text>
							  <a href="javascript:inverterTodosCheckImpressao()" class="LinksLista" style="font-weight: normal; margin-right:10px;">
							  	<label message="inverterSelecao"></label>
							  </a>
							</td>
						    <td width="60%" align="right">
		                      <a href="javascript:imprimirRef()" class="LinksLista" style="font-weight: normal">
		                       	<span message="imprimirSelecionados"><img src="{$dir_img}refImpressoraPequena.gif" align="absmiddle" style="border:0px"/></span> 
								<!--<xsl:text> Imprimir Selecionados da Página Atual</xsl:text>-->
							  </a>
							</td>
		                </tr>
		              </table>
		              <!--FINAL DA PAGINACAO//-->
		            </td>
		          </tr>		  
		          <tr class="MioloResul">
		            <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
		                <tr class="TrResul">
		                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
		                      <!--     Cortar aqui     //-->
		                      <xsl:for-each select="record">
		                        <tr class="ResulImpar" id="Ref{position()}">
		                          <xsl:if test="position() mod 2 = 0">
		                            <xsl:attribute name="class">ResulPar</xsl:attribute>
		                          </xsl:if>
								  <xsl:if test="$varid_visual = 1">
			                          <td width="35" valign="top">
										  <!-- Identidade Visual -->
										  <xsl:choose>
										  	<xsl:when test="anexos/record/id_visual = 1">
											  <xsl:apply-templates select="anexos" mode="id_visual"/> 
					                        </xsl:when>
										  	<xsl:otherwise>
											  <span message="semIdentidadeVisual"><img src="{$dir_img}refSemIdVisual.gif" width="100" height="120" class="RefFotos" /></span>
										  	</xsl:otherwise>
										  </xsl:choose>
										  <!-- Identidade Visual -->
									  </td>
								  </xsl:if>
		                          <td width="35" valign="top">
									<!-- Links Imagens -->
								    <table cellpadding="3" cellspacing="0" border="0">
								      <!-- Check para imprimir referencia -->
									  <tr align="center">
			                            <td><input type="checkbox" id="imprimirRef{position()}" class="imprimirRef" style="cursor:pointer;" message="marcarReferencias" /></td>
			                          </tr>
									  <!-- Check para imprimir referencia -->
									  <!-- Dados Completos -->
		                              <tr align="center">
		                                <td><input type="image" hspace="3" message="dadosCompletos" border="0" src="{$dir_img}refDadosCompletos.gif" onclick="ctygNextPag( '?alias={$varalias}&amp;view=vbibltit1&amp;acao=dados_completos&amp;cod_acervo={codigo}', 'vbibltit1', 'Resp', true, onCarregadoDadosCompletos)"/>
		                                </td>
		                              </tr>
									  <!-- Dados Completos -->
									  <!-- Reserva -->
		                       		  <!--<xsl:if test="count(unidades/record) > 0">-->
										<xsl:if test="tipo != 'EBK' and tipo != 'DEL'">
			                              <tr align="center">
			                                <td class="reserva" id="rsv{codigo}">
			                                  <span message="carregandoReserva" style="display:none"><img src="{$dir_img}loading2.gif" class="caregandoReserva"/></span>
											  <input type="image" hspace="3" message="verificarReserva" border="0" src="{$dir_img}refReservar.gif" onclick="onClickVerificaReserva({codigo})" />
			                                </td>
			                              </tr>
			                            </xsl:if>
		  							  <!--</xsl:if>-->
									  <!-- Reserva -->
									  <!-- Solicitar Empréstimo entre bibliotecas -->
									  
									  <!-- Recurso comentado a partir de solicitação da Camila - 10/03 - Alcir -->
									  <!--
									  <tr align="center">
			                             <td id="seb{codigo}">
			                                <span message="carregandoReserva" style="display:none"><img src="{$dir_img}loading2.gif" class="caregandoReserva"/></span>
											<input type="image" hspace="3" message="solicitarEmprestimoEntreBibliotecas" border="0" src="{$dir_img}refEmpBib.gif" onclick="onClickVerificaSolicitacaoEmpBib({codigo})" />
			                             </td>
			                          </tr>
									  -->
									  
									  <!-- Solicitar Empréstimo entre bibliotecas -->
									  <!-- Localização -->
		                              <tr align="center">
		                                <td><a style="cursor:pointer;" onClick="javascript:myLightbox.popup('?acao=imprimir_localizacao&amp;alias={$varalias}&amp;view=vbiblloc0&amp;cod_acervo={codigo}&amp;order=codigo', 'vbiblloc0', 'popup', 250, 270, onCarregadoLocalizacao);" > <span message="imprimeBoleto"><img src="{$dir_img}refImpressora.gif" border="0"/></span> </a> </td>
		                              </tr>
									  <!-- Situação dos registros da obra -->
									  <xsl:if test="count(situacao_registros/record) > 0">
									  	<tr align="center">
		                                  <td>
		                                  	<input id="btnSitReg_{position()}" type="image" hspace="3" src="{$dir_img}refSituacaoObra.gif" border="0" message="situacaoDosRegistros" onClick="abrevolumes(this);" />
											<!-- Lista de Registros -->
											<div id="idSitReg_{position()}" style="display:none;" class="listRegistros" >
											  <table cellpadding="4" cellspacing="0" border="0" width="100%">
						                  	  <tr class="CabecResul" id="Ref{position()}" style="margin-bottom:2px">
						                  	  	<td><label message="status"></label></td>
						                  	  	<td><label message="registro"></label></td>
												<td><label message="nome"></label></td>
												<td nowrap="nowrap"><label message="dtDevolucao"></label></td>
						                      </tr>
											  <tr style="height:4px"></tr>
						                      <!--     Cortar aqui     //-->
						                      <xsl:for-each select="situacao_registros/record">
						                        <tr class="ResulImpar" id="Ref{position()}">
						                          <xsl:if test="position() mod 2 = 0">
						                            <xsl:attribute name="class">ResulPar</xsl:attribute>
						                          </xsl:if>
												  <td nowrap="nowrap"><xsl:value-of select="status" /></td>
												  <td><xsl:value-of select="cod_item" /></td>
												  <td nowrap="nowrap"><xsl:value-of select="nome" /></td>
												  <td><xsl:value-of select="dt_previsao" /></td>
												</tr>
											  </xsl:for-each>
											  </table>
											</div>
										  </td>
		                              	</tr>	
									  </xsl:if>
		                            </table>
									<!-- Imagens -->
								  </td>
								  
		                          <td valign="top" align="left">
		                          	
									<!-- comentarios -->
									<xsl:call-template name="comentarios">
										<xsl:with-param name="comentarios" select="comentarios"/>
									    <xsl:with-param name="geral" select="./parent::obras/parent::record/geral/record"/>
										<xsl:with-param name="codigo" select="codigo"/>
										<xsl:with-param name="position" select="position()"/>
									</xsl:call-template>
									
									<!-- chamada -->
		                            <h5 class="Destaque"> 	
										<xsl:value-of select="sequencial"/>)<xsl:text> </xsl:text><xsl:value-of select="descricao"/>
										<xsl:choose>
											<xsl:when test="count(classificacoes/record) > 0">
												<xsl:for-each select="classificacoes/record[sequencial=1]">
													<xsl:text> - </xsl:text><xsl:value-of select="classificacao" />
													<xsl:if test="cutter != ''"><xsl:if test="classificacao!=''"><xsl:text> </xsl:text></xsl:if><xsl:value-of select="cutter" /></xsl:if>
											        <xsl:if test="complemento != ''"><xsl:if test="concat(classificacao,cutter) != ''"><xsl:text> </xsl:text></xsl:if><xsl:value-of select="complemento" /></xsl:if>
											    </xsl:for-each>
											</xsl:when>
											<xsl:otherwise>
												<xsl:if test="concat(classificacao,cutter,complemento) != ''">
													<xsl:text> - </xsl:text><xsl:value-of select="classificacao" />
													<xsl:if test="cutter != ''"><xsl:if test="classificacao!=''"><xsl:text> </xsl:text></xsl:if><xsl:value-of select="cutter" /></xsl:if>
											        <xsl:if test="complemento != ''"><xsl:if test="concat(classificacao,cutter) != ''"><xsl:text> </xsl:text></xsl:if><xsl:value-of select="complemento" /></xsl:if>
											    </xsl:if>
											</xsl:otherwise>
										</xsl:choose>
										
										<br/>
		                            </h5>
		                            <!-- chamada -->
									
		                          	<!-- Modelo: Referencia Bibliografica -->
									<xsl:if test="$varmodelo_resultado = 1">
			                            <!-- Referencia -->
			                            <h6 style="clear:both; width:100%;">
				                          
				                            <xsl:if test="(tipo = 'LIV') or (tipo = 'LIT') or (tipo = 'PLV') or (tipo = 'HEM') or (tipo = 'PTD')">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
											  <!-- fonte --><xsl:apply-templates select="." mode="fonte"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- editores, local e data --><xsl:apply-templates select="." mode="imprenta"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>	                              
				                            </xsl:if>
						
				                            <xsl:if test="(tipo = 'HEM')">
				                           	  <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- fonte --><font class="Destaque"><xsl:apply-templates select="fonte" mode="point"/></font>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- volume --><xsl:apply-templates select="fasc_volume"/>
				                              <!-- numero --><xsl:apply-templates select="fasc_numero"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>	                              
				                            </xsl:if>

				                            <xsl:if test="(tipo = 'ART')">
				                           	  <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- fonte --><font class="Destaque"><xsl:apply-templates select="fonte" mode="point"/></font>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- volume --><xsl:apply-templates select="fasc_volume"/>
				                              <!-- numero --><xsl:apply-templates select="fasc_numero"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="fasc_data" mode="point"/>	                              
				                            </xsl:if>

				                            <xsl:if test="(tipo = 'FAS')">
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- volume --><xsl:apply-templates select="fasc_volume"/>
				                              <!-- numero --><xsl:apply-templates select="fasc_numero"/>
				                              <!-- data --><xsl:apply-templates select="fasc_data" mode="point"/> 	                              
				                              <!-- ano --><xsl:apply-templates select="fasc_ano" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- periodicidade --><xsl:apply-templates select="periodicidade" mode="point"/>	                              
				                              <!-- links --><xsl:apply-templates select="links"/>
				                            </xsl:if>
				                            
											<xsl:if test="(tipo = 'PER')">
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- editores --><xsl:apply-templates select="editores"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- periodicidade --><xsl:apply-templates select="periodicidade" mode="point"/>	                              
				                              <!-- issn --><xsl:apply-templates select="issn" mode="point"/>
				                            </xsl:if>
				                            
				                            <xsl:if test="tipo = 'FVD'">
					                          <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- distribuidores --><xsl:apply-templates select="distribuidores"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:if>	  
				                            
				                            <xsl:if test="(tipo = 'DVD') or (tipo = 'VDL')">
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- distribuidores --><xsl:apply-templates select="distribuidores"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- duracao --><xsl:apply-templates select="duracao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:if>
				                            
				                            <xsl:if test="tipo = 'DEL'">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- editores, local e data --><xsl:apply-templates select="." mode="imprenta"/>
				                              <!-- links --><xsl:apply-templates select="links" mode="disponivel"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:if>
				                            
				                            <xsl:if test="tipo = 'FTS'">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:if>
				                            
				                            <xsl:if test="tipo = 'NTC'">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- local e data --><xsl:apply-templates select="." mode="local_data"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:if>
				                            
				                            <xsl:if test="(tipo = 'CDR') or (tipo = 'DQT') or (tipo = 'SOF')">
											  <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- distribuidores --><xsl:apply-templates select="distribuidores"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:if>
				                            
				                            <xsl:if test="tipo = 'APO'">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- instituicoes --><xsl:apply-templates select="instituicoes"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:if>
				                            
				                            <xsl:if test="(tipo = 'MAN') or (tipo = 'CAT') or (tipo = 'OBJ') or (tipo = 'FOL')">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- editores, local e data --><xsl:apply-templates select="." mode="imprenta"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:if>
				                            
				                            <xsl:if test="(tipo = 'EQP') or (tipo = 'MGA')">
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- fabricantes --><xsl:apply-templates select="fabricantes"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                            </xsl:if>
				                            
				                            <xsl:if test="tipo = 'RPA'">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                            </xsl:if>
				                            
				                            <xsl:if test="(tipo = 'TRA') or (tipo = 'MON') or (tipo = 'DIS')">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:if>
				                            
				                            <xsl:if test="tipo = 'TES'">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- data --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- grau - instituicao --><xsl:apply-templates select="." mode="grau_instituicao"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>
				                            </xsl:if>
			                            
				                            <xsl:if test="tipo = 'RFR'">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- editores, local e data --><xsl:apply-templates select="." mode="imprenta"/>
				                            </xsl:if>
				                            
				                            <xsl:if test="(tipo = 'CDS') or (tipo = 'FTA')">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- local --><xsl:apply-templates select="local" mode="point"/>
				                              <!-- distribuidores --><xsl:apply-templates select="distribuidores"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- duracao --><xsl:apply-templates select="duracao" mode="point"/>
				                            </xsl:if>
				                            
				                            <xsl:if test="tipo = 'SDE'">
				                              <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- data de publicacao --><xsl:apply-templates select="data_pub" mode="point"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                            </xsl:if>
				                            <!-- Não há visualização desenvolvida para este tipo -->
				                            <xsl:if test="(tipo != 'LIV') and (tipo != 'LIT') and (tipo != 'PLV') and (tipo != 'HEM') and (tipo != 'PTD') and (tipo != 'ART') and (tipo != 'HEM') and (tipo != 'FAS') and (tipo != 'PER') and (tipo != 'FVD') and (tipo != 'DVD') and (tipo != 'VDL') and (tipo != 'FTS') and (tipo != 'CDR') and (tipo != 'DQT') and (tipo != 'SOF') and (tipo != 'APO') and (tipo != 'MAN') and (tipo != 'CAT') and (tipo != 'OBJ') and (tipo != 'FOL') and (tipo != 'EQP') and (tipo != 'MGA') and (tipo != 'RPA') and (tipo != 'TRA') and (tipo != 'MON') and (tipo != 'TES') and (tipo != 'DIS') and (tipo != 'RFR') and (tipo != 'CDS') and (tipo != 'FTA') and (tipo != 'SDE') and (tipo != 'DEL') and (tipo != 'NTC')">
											  <!-- autores principais --><xsl:apply-templates select="autores" mode="principal"/>
				                              <!-- titulo --><xsl:apply-templates select="." mode="titulo"/>
				                              <!-- autores secundarios --><xsl:apply-templates select="autores" mode="secundario"/>
											  <!-- fonte --><xsl:apply-templates select="." mode="fonte"/>
				                              <!-- edicao --><xsl:apply-templates select="edicao" mode="point"/>
				                              <!-- editores, local e data --><xsl:apply-templates select="." mode="imprenta"/>
				                              <!-- colacao --><xsl:apply-templates select="colacao" mode="point"/>
				                              <!-- notas --><xsl:apply-templates select="notas" mode="point"/>	 
				                            </xsl:if>
				                            
			                            </h6>
			                            <!-- Referencia -->
									</xsl:if>
									
									<!-- Modelo: Campo Conteudo -->
									<xsl:if test="$varmodelo_resultado = 2">
									  <h6 style="clear:both; width:100%;">
										  <table width="100%">
				                            <!-- Autores -->
											<xsl:apply-templates select="autores"/>
											<!-- Título -->
											<tr >
										      <td nowrap="nowrap" width="1%" class="CamposDadosCompletos"><label message="titulo"></label>:</td>
										      <td>
												<xsl:apply-templates select="." mode="titulo"/>									      	
										      </td>
										    </tr>
											<!-- fonte -->
											<xsl:apply-templates select="." mode="fonte-tabela"/>
					                        <!-- imprenta 
										  	<xsl:apply-templates select="." mode="imprenta-tabela"/>-->
											<!-- local -->
										    <xsl:call-template name="tabela">
									  			<xsl:with-param name="label"><label message="local"></label></xsl:with-param>
												<xsl:with-param name="campo" select="local"/>
											</xsl:call-template>												 
											<!-- editores -->
										    <xsl:call-template name="tabela">
										  		<xsl:with-param name="label"><label message="editor_es"></label></xsl:with-param>
												<xsl:with-param name="campo" select="editores"/>
											</xsl:call-template>
											<!-- data -->
											<xsl:call-template name="tabela">
											  <xsl:with-param name="label"><label message="data"></label></xsl:with-param>
											  <xsl:with-param name="campo" select="data_pub"/>
											</xsl:call-template>
											<!-- edicao 
											<xsl:call-template name="tabela">
											  <xsl:with-param name="label">Edição</xsl:with-param>
											  <xsl:with-param name="campo" select="edicao"/>
											</xsl:call-template>-->
											<!-- descricao fisica --> 
											<xsl:if test="string-length(fonte) = 0">
											  <xsl:call-template name="tabela">
												<xsl:with-param name="label"><label message="descricaoFisica"></label></xsl:with-param>
												<xsl:with-param name="campo" select="colacao"/>
											  </xsl:call-template>
											</xsl:if>
											<!-- assuntos -->
										  	<xsl:apply-templates select="assuntos" mode="tabela"/>
			                      		  </table>
									  </h6>
									</xsl:if>
									
									<h6 style="clear:both; width:100%;">
										<!-- Anexos de Imagens -->
										<xsl:apply-templates select="anexos"/>
										<!-- Anexos de Imagens -->										
										
										<!-- Anexos de Documentos -->
										<xsl:apply-templates select="documentos"/>
										<!-- Anexos de Documentos -->
										
										<!-- Links -->
			                            <xsl:if test="count(links/record) != 0">
			                              <input type="image" message="visualizarLinks" align="absmiddle" border="0" src="{$dir_img}refLink.gif" onClick="myLightbox.popup('?acao=links&amp;cod_acervo={codigo}&amp;alias={$varalias}', 'vbibllnk0', 'popup', 320, 270, onCarregadoLocalizacao)" id="{codigo}links"/> <label class="LinksLista" for="{codigo}links" style="margin-right:15px;cursor:pointer;" > Material Anexo</label>
			                            </xsl:if>
										<!-- Links -->
										
										<!-- Partes -->
			                            <xsl:if test="count(partes/record) != 0">
										   	<a class="LinksLista" style="margin-right:15px" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]={codigo}/CODFONTE', 'vbibltit0', 'Resp', true, onCarregadoBusca)">
										      <span message="verPartesDaObra"><img src="{$dir_img}refParte.gif" align="absmiddle" class="LinksLista" style="border:0px" /></span> <xsl:text> </xsl:text><label message="parte_s"></label> 
										   	</a><xsl:text> </xsl:text>
			                            </xsl:if>
			                            <!-- Partes -->
										
										<!-- Todo -->
			                            <xsl:if test="cod_fonte &gt; 0">
										   	<a class="LinksLista" style="margin-right:15px" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]={cod_fonte}/CODIGO', 'vbibltit0', 'Resp', true, onCarregadoBusca)">
										   	  <xsl:if test="tipo = 'ART'">
										   	  	<xsl:attribute name="href">javascript:ctygNextPag( '?acao=dados_completos&amp;view=vbibltit1&amp;alias=<xsl:value-of select="$varalias"/>&amp;cod_acervo=<xsl:value-of select="cod_fonte"/>', 'vbibltit1', 'Resp', true, onCarregadoDadosCompletos)</xsl:attribute> 
										   	  </xsl:if>
										      <span message="verFonteDaParte"><img src="{$dir_img}refTodo.gif" align="absmiddle" class="LinksLista" style="border:0px" /></span> <xsl:text> </xsl:text><label message="fonte"></label> 
										   	</a><xsl:text> </xsl:text>
			                            </xsl:if>
			                            <!--  Todo -->
									</h6>
									
									<!-- Disponibilidade -->
									<xsl:if test="tipo != 'EBK' and tipo != 'DEL'">
										<h6 style="clear:both; width:100%;">
											<a class="LinksLista" href="javascript:verificaDisponibilidade({codigo}, '{$varalias}', 'popup{sequencial}')">
											  <span message="verifiqueDisponibilidade"><img src="{$dir_img}refDisponibilidade.gif" align="absmiddle" class="LinksLista" style="border:0px" /></span> <xsl:text> </xsl:text><label message="verifiqueDisponibilidade"></label>
											</a>
											<div id="popup{sequencial}" style="display:none;margin-top:7px;margin-left:15px;"></div>
											<br/>                              
										</h6>
									</xsl:if>
		                            <!-- Disponibilidade -->
									
		                            <!-- Assuntos -->
									<xsl:if test="$varmodelo_resultado = 1">
  									  <xsl:apply-templates select="assuntos" mode="h6"/>
									</xsl:if>
		                            <!-- Assuntos -->
		                          </td>
		                        </tr>
		                      </xsl:for-each>
		                      <!--     Cortar aqui     //-->
		                    </table></td>
		                </tr>
		              </table></td>
		          </tr>
		          <tr class="RodapeResul">
		            <td>
			          	<!-- Novo modelo de paginacao.xsl //-->
						<xsl:copy-of select="$paginacao" />
		              	<!-- Novo modelo de paginacao.xsl //-->
		            </td>
		          </tr>
		        </table>	
  </xsl:template>
  <!-- Resultado da Busca -->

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
//-->
 	<xsl:variable name="geral" select="records/record/geral/record" />

	<xsl:variable name="dir_doc" select="$geral/dir_doc" />
    <xsl:variable name="dir_img" select="$geral/dir_img" />
    <xsl:variable name="dir_xsl" select="$geral/dir_xsl" />
    <xsl:variable name="dir_js"  select="$geral/dir_js"  />
    <xsl:variable name="dir_css" select="$geral/dir_css" />

    <xsl:variable name="varalias" select="$geral/alias" />
	<!-- Expressao -->
	<xsl:variable name="varexp">
		<xsl:choose>
			<xsl:when test="count($geral/exp/record) > 0">
				<xsl:value-of select="$geral/exp/record/valor"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$geral/exp"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<!-- Expressao -->
	<!-- Lista de parametros de expressoes -->
	<xsl:variable name="varexpList">
		<xsl:if test="count($geral/exp/record) = 0">
			<xsl:text>&amp;exp[]=</xsl:text><xsl:value-of select="$geral/exp"/>
		</xsl:if>
		<xsl:for-each select="$geral/exp/record">
			<xsl:text>&amp;exp[]=</xsl:text><xsl:value-of select="valor"/>
		</xsl:for-each>		
	</xsl:variable>
	<!-- Lista de parametros de expressoes -->
	<xsl:variable name="varexp_default" select="$geral/exp_default" />
	<xsl:variable name="varrefinar_busca" select="$geral/refinar_busca" />
	<xsl:variable name="varbusca_no_resultado" select="$geral/busca_no_resultado" />
	<xsl:variable name="varcod_consult" select="$geral/cod_consult" />
	<xsl:variable name="varbusca_avancada" select="$geral/busca_avancada" />
	
	
	<input type="hidden" id="varrefinar_busca" value="{$varrefinar_busca}"/>
	<input type="hidden" id="varbusca_no_resultado" value="{$varbusca_no_resultado}"/>
	<input type="hidden" id="varexp" value="{$varexp}"/>
	<input type="hidden" id="varexp_default" value="{$varexp_default}"/>
	<input type="hidden" id="varexpList" value="{$varexpList}"/>
	<input type="hidden" id="varcod_consult" value="{$varcod_consult}"/>	
	
	<!-- Filtro Unidade Novas Aquisicoes -->
	<xsl:if test="count(records/record/listas/record/unidades/record) > 1 and $geral/acao = 'NOVA_AQUISICAO'">
		<xsl:variable name="cod_unidade" select="records/record/geral/record/unidade"/>
		
		<table align="center">
	      <tr><td class="td_tabin">
	    	<label message="unidade"></label>:<xsl:text> </xsl:text>
	      </td>
	      <td>
	    	<div id="optionUnidades">
	    	 	<xsl:element name="select">
			  	  <xsl:attribute name="class">Select</xsl:attribute>
			  	  <xsl:attribute name="name">cbunidade</xsl:attribute>  	  
			  	  <xsl:attribute name="id">cbunidade</xsl:attribute>
			  	  <xsl:attribute name="OnChange">cty.vbibltit0.onChangeUnidade( '<xsl:value-of select="$geral/tipo" />', '<xsl:value-of select="$geral/view" />' )</xsl:attribute>
			  	  <xsl:element name="option">
			   	    <xsl:attribute name="value">-1</xsl:attribute>
					<xsl:attribute name="message">todas</xsl:attribute>
			   	  </xsl:element>
				  <!-- Lista das categorias dos usuarios na combobox -->
			   	  <xsl:for-each select="records/record/listas/record/unidades/record">
			   	  	<xsl:element name="option">
			   	  	  <xsl:attribute name="value"><xsl:value-of select="cod_unidade" /></xsl:attribute>
					  <xsl:if test="$cod_unidade = cod_unidade">
					  	<xsl:attribute name="selected">selected</xsl:attribute>
					  </xsl:if>
			   	  	  <xsl:value-of select="nome_unidade" />
			   	  	</xsl:element>
			   	  </xsl:for-each>    	  
				</xsl:element> 
	    	</div>
	      </td></tr>
	    </table>	
	    <br />
	</xsl:if>	
	<!-- Filtro Unidade Novas Aquisicoes -->	
	
    <xsl:choose>
      <!-- mensagem ou erro -->
      <xsl:when test="count(records/record/obras) = 0">
          <xsl:apply-templates select="$geral/erro" mode="consulta"/>
      </xsl:when>
	  <!-- mensagem ou erro -->
      <xsl:otherwise>
      	
		<!-- Expressao consultada -->
	    <xsl:if test="$varexp != ''">
	      	<xsl:if test="$varbusca_no_resultado = 0">
	      		<div class="Expressao" > <label message="resultadoDaBuscaPor"></label><xsl:text> </xsl:text> <b> <xsl:value-of select="$varexp"/> </b> </div>
				<br />
	      	</xsl:if>
	    </xsl:if>
		<!-- Expressao consultada -->
		
		<!-- Consulta no resultado de busca -->
		<xsl:if test="$geral/acao != 'NOVA_AQUISICAO'">
			<div style="">
				<xsl:choose>
					<xsl:when test="$varbusca_avancada = 0"><xsl:attribute name="style">height:88px;!height:90px;</xsl:attribute></xsl:when>
					<xsl:otherwise><xsl:attribute name="style">height:205px;!height:207px;</xsl:attribute></xsl:otherwise>
				</xsl:choose>
				<img src="{$dir_img}loadingBarra.gif" style="margin-top:30px"/>
				<div id="RespConsulta" style="display:none;margin-bottom:2px;"></div>
			</div>
		</xsl:if>
		<!-- Consulta no resultado de busca -->
		
		<table cellpadding="0" cellspacing="0" border="0" align="center" width="100%">
		  <!-- Rastro dos clusters -->
		  <xsl:if test="$varrefinar_busca = 1">
			<tr>
			  <td valign="top" colspan="2">
			  	<xsl:call-template name="rastro">
				  <xsl:with-param name="geral" select="$geral"/>
				</xsl:call-template>
			  </td>
			</tr>
		  </xsl:if>
		  <!-- Rastro dos clusters -->
		
		  <tr>
		  	<!-- Refinar busca (Clusters) -->
			<td valign="top">
			  <xsl:if test="$varrefinar_busca = 1">
				<xsl:attribute name="style">width:190px;</xsl:attribute>
				<table cellpadding="3" cellspacing="2" border="0" align="center" width="100%">
		          <tr class="CabecResul">
		            <td><label message="refinarPesquisa"></label></td>
		          </tr>
		          <tr class="MioloResul">
		            <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
		                <tr class="TrResul">
		                  <td id="RespRefinarBusca"></td>
		                </tr>
		              </table>
					</td>
		          </tr>
		        </table>			    
			  </xsl:if>
			</td>
			<!-- Refinar busca (Clusters) -->
			
			<!-- Resultado das busca -->
			<td id="RespResultado" valign="top">
			  <xsl:apply-templates select="records/record/obras"/>
			</td>
			<!-- Resultado das busca -->
		  </tr>
		</table>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
</xsl:stylesheet>