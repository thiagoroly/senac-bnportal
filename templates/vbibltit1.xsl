<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>

  <xsl:template name="upper-case">
    <xsl:param name="param" />

	<xsl:variable name="vLowercaseChars_CONST">áàâãäéèêëíìîïóòôõöúùûüýçñabcdefghijklmnopqrstuvwxyz</xsl:variable>
    <xsl:variable name="vUppercaseChars_CONST">ÁÀÂÃÄÉÈÊËÍÌÎÏÓÒÔÕÖÚÙÛÜÝÇÑABCDEFGHIJKLMNOPQRSTUVWXYZ</xsl:variable>
	
	<xsl:value-of select="translate($param, $vLowercaseChars_CONST, $vUppercaseChars_CONST)"/>
  </xsl:template>
  
  <!-- Pega texto e coloca as quebras de linha -->
  <xsl:template name="line-breaks">
    <xsl:param name="text"/>
    <xsl:choose>
      <xsl:when test="contains($text,'&#160;')">
        <xsl:value-of select="substring-before($text,'&#160;')"/>
        <br />
        <xsl:call-template name="line-breaks">
          <xsl:with-param name="text"  select="substring-after($text,'&#160;')"/>
        </xsl:call-template>
      </xsl:when>
      <xsl:otherwise>
        <xsl:value-of select="$text"/>
      </xsl:otherwise>
    </xsl:choose>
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

  <!-- Autores -->
  <xsl:template match="autores">
  	<xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
    <tr>
        <td valign="top" class="CamposDadosCompletos"><label message="autor_es"></label>:</td>
        <td>
        	<xsl:for-each select="record">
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
				<xsl:if test="position() != last()"><br/></xsl:if>
		    </xsl:for-each>
		</td>
	</tr>
  </xsl:template>
  
  <!-- Creditos -->
  <xsl:template match="creditos">
  	<xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
    <tr>
        <td valign="top" class="CamposDadosCompletos"><label message="credito_s"></label>:</td>
        <td>
        	<xsl:for-each select="record">
        		<xsl:if test="not (preceding-sibling::record/credito = credito)">
        			<xsl:if test="position() &gt; 1"><br/></xsl:if>
					<xsl:value-of select="credito"/><xsl:text>: </xsl:text>
				</xsl:if>
				<xsl:if test="preceding-sibling::record/credito = credito"><xsl:text>, </xsl:text></xsl:if>
				<a class="LinksLista" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;'+escape('{tit1}')+'&quot;/CREDITO', 'vbibltit0', 'Resp', true, onCarregadoBusca)">
		   		  <label id="lblcrd{position()}[{cod_record}]" class="LabelCredito">
			  		<a class="LinksLista" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;'+escape('{tit1}')+'&quot;/AUTOR', 'vbibltit0', 'Resp', true, onCarregadoBusca)">
		   			  <xsl:value-of select="nome"/>
					</a>
					<div id="detlblcrd{position()}[{cod_record}]" class="detalheDisp" nowrap="nowrap" style="display:none">
					</div>			
			      </label>
				</a>				
		    </xsl:for-each>
		</td>
	</tr>
  </xsl:template>
  
  <xsl:template match="record" mode="fonte-tabela">
  	<xsl:if test="fonte != ''">
	    <xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
  		<!-- Fonte -->
	    <tr >
	      <td nowrap="nowrap" class="CamposDadosCompletos"><label message="fonte"></label>:</td>
	      <td>
  			<xsl:value-of select="fonte" />
			<xsl:if test="fasc_ano != ''">, <label message="anoMin"></label> <xsl:value-of select="fasc_ano" />
			</xsl:if>
			<xsl:if test="fasc_volume != ''">, v. <xsl:value-of select="fasc_volume" />
			</xsl:if>
			<xsl:if test="fasc_numero != ''">, n. <xsl:value-of select="fasc_numero" />
			</xsl:if>
			<xsl:if test="fasc_data != ''">, <xsl:value-of select="fasc_data" />
			</xsl:if>.
		  </td>
	    </tr>
	</xsl:if>
  </xsl:template>

  <xsl:template match="codigo|descricao|edicao|colacao|anexo|is_cod|is_barras|colorido|duracao|data_pub|local|notas|resumo|conteudo|notas_disp|fonte_classificacao|titulo_original">
  	<tr >
      <td width="1%" class="CamposDadosCompletos" nowrap="nowrap">
      <xsl:if test="name() = 'descricao'"><label message="tipo"></label></xsl:if>
      <xsl:if test="name() = 'codigo'"><label message="codigo"></label></xsl:if>
      <xsl:if test="name() = 'edicao'"><label message="edicao"></label></xsl:if>
      <xsl:if test="name() = 'colacao'"><label message="descricaoFisica"></label></xsl:if>
      <xsl:if test="name() = 'anexo'"><label message="materialAnexo"></label></xsl:if>
	  <xsl:if test="name() = 'colorido'"><label message="cor"></label></xsl:if>
	  <xsl:if test="name() = 'duracao'"><label message="duracao"></label></xsl:if>
	  <xsl:if test="name() = 'data_pub'"><label message="data"></label></xsl:if>
	  <xsl:if test="name() = 'local'"><label message="local"></label></xsl:if>
	  <xsl:if test="name() = 'notas'"><label message="notas"></label></xsl:if>
	  <xsl:if test="name() = 'resumo'"><label message="resumo"></label></xsl:if>
	  <xsl:if test="name() = 'conteudo'"><label message="conteudo"></label></xsl:if>
      <xsl:if test="name() = 'is_cod'"><label message="isbn"></label></xsl:if>
      <xsl:if test="name() = 'is_barras'"><label message="isbnBarras"></label></xsl:if>
	  <xsl:if test="name() = 'notas_disp'"><label message="notasDisponibilidade"></label></xsl:if>
	  <xsl:if test="name() = 'fonte_classificacao'"><label message="classificacaoPeriodico"></label></xsl:if>	  
	  <xsl:if test="name() = 'titulo_original'"><label message="tituloOriginal"></label></xsl:if>:</td>
      <td>
      	<xsl:choose>
      		<xsl:when test="name() = 'colorido'">
      			<xsl:if test=". = '0'"><label message="pretoBranco"></label></xsl:if>
      			<xsl:if test=". = '1'"><label message="colorido"></label></xsl:if>
      		</xsl:when>
			<xsl:when test="name() = 'edicao' or name() = 'colacao'">
				<xsl:apply-templates select="." mode="point"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:call-template name="line-breaks">
		          <xsl:with-param name="text" select="."/>
		        </xsl:call-template>
      		</xsl:otherwise>
      	</xsl:choose>
	  </td>
    </tr>
  </xsl:template>
  
  <!-- Campos com "ponto" no final -->
  <xsl:template match="colacao|edicao|data_pub|fonte|fasc_data|fasc_ano|periodicidade|issn|duracao|local|grau|descricao" mode="point">
    <xsl:text> </xsl:text><xsl:value-of select="."/>
    <xsl:if test="substring(., string-length(.), 1) != '.'">
      <xsl:text>.</xsl:text>
    </xsl:if>  
  </xsl:template>
  
  <!-- Editores -->  
  <xsl:template match="editores">
  	<xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="varexp_default" select="./parent::record/parent::obras/parent::record/geral/record/exp_default" />
	<tr>
      <td class="CamposDadosCompletos"><label message="editor_es"></label>:</td>
      <td>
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
	   	  <xsl:if test="position() != last()"><br/></xsl:if>
   	    </xsl:for-each>
	  </td>
    </tr>
  </xsl:template>  
  
  <!-- Produtores -->  
  <xsl:template match="produtores">
	<tr>
      <td class="CamposDadosCompletos"><label message="produtor"></label>:</td>
      <td>
	    <xsl:for-each select="record">
   	      <xsl:value-of select="nome"/>
   	      <xsl:if test="position() != last()"><br/></xsl:if>
   	    </xsl:for-each>
	  </td>
    </tr>   	
  </xsl:template>

  <!-- Assuntos -->
  <xsl:template match="assuntos">
    <xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="varexp_default" select="./parent::record/parent::obras/parent::record/geral/record/exp_default" />
	
	<tr >
      <td valign="top" nowrap="nowrap" class="CamposDadosCompletos"><label message="assunto_s"></label>:</td>
      <td>
        <xsl:for-each select="record">
		  [<label id="lblass{position()}[{cod_record}]" class="LabelAssunto">
		  	<a class="RefAssunto" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;'+escape('{tit1}')+'&quot;/ASSUNTO', 'vbibltit0', 'Resp', true, onCarregadoBusca)"> 
			<xsl:value-of select="nome"/> 
			</a>
			<div id="detlblass{position()}[{cod_record}]" class="detalheDisp" nowrap="nowrap" style="display:none">
			</div>
		  </label>]
		  <xsl:if test="position() != last()"><br/></xsl:if>
	    </xsl:for-each>
      </td>
    </tr>
		
  </xsl:template>
  
  <!-- Anexos -->
  <xsl:template match="anexos">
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
    
  <!-- Documentos -->
  <xsl:template match="documentos">
  	<!-- Variaveis -->
	<xsl:variable name="dir_doc" select="./parent::record/parent::obras/parent::record/geral/record/dir_doc" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
	<xsl:variable name="varlogado" select="./parent::record/parent::obras/parent::record/geral/record/logado" />
	<tr>
        <td class="CamposDadosCompletos"><label message="documentos"></label>:</td>
        <td>
		  <xsl:for-each select="record">
		  	<a class="LinksLista" href="javascript:void(0)" onclick="windowOpen('{$dir_doc}{caminho}', 'Documentos')">
			<!-- Link -->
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
			<!-- Image -->
			<img class="LinksLista" style="margin-right:3px;" border="0" src="{$dir_img}refClips.gif" alt="{descricao}" title="{descricao}">
				<xsl:if test="(forma_acesso = 1) and ($varlogado = 'False')">
					<xsl:attribute name="src"><xsl:value-of select="$dir_img"/><xsl:text>refClipsRestrito.gif</xsl:text></xsl:attribute>	  			
				</xsl:if>
			</img>
			<!-- Caption -->
				<xsl:choose>
			  <!-- Se existir comentário faça -->
			  <xsl:when test="descricao != ''">
				  <xsl:value-of select="descricao" />
			  </xsl:when>
			  <!-- Se não existir comentário faça -->
			  <xsl:otherwise>	
				  <xsl:value-of select="arquivo" />
			  </xsl:otherwise>
			</xsl:choose><xsl:text>  </xsl:text>
			</a><br />
		  </xsl:for-each>
		</td>
    </tr>
  </xsl:template>
  
  <!-- unidades -->
  <xsl:template match="unidades">
  
  	<xsl:variable name="geral" select="./parent::record/parent::obras/parent::record/geral/record" />
  	<xsl:variable name="dir_doc" select="$geral/dir_doc" />
  	<xsl:variable name="dir_img" select="$geral/dir_img" />
  	<xsl:variable name="dir_xsl" select="$geral/dir_xsl" />
  	<xsl:variable name="dir_js"  select="$geral/dir_js"  />
  	<xsl:variable name="dir_css" select="$geral/dir_css" />
  
  	<xsl:variable name="varalias" select="$geral/alias" />
					  	
	<xsl:for-each select="./record">
		<xsl:variable name="codigo">
		  <xsl:choose>
			<xsl:when test="not(cod_fonte)"><xsl:value-of select="codigo"/></xsl:when>
			<xsl:otherwise><xsl:value-of select="cod_fonte"/></xsl:otherwise>
		  </xsl:choose>
		</xsl:variable>
		<input type="image" src="{$dir_img}pastaFechada.gif" id="img{codigo}{position()}" border="0" onclick="carregaDisponibilidade({$codigo}, '{cod_unidade}', '{$varalias}', 'sub{codigo}{position()}');"/>
		<label for="img{codigo}{position()}" id="lbl{codigo}{position()}" class="Label">
			<!-- Cores da Classifcacao -->
			<xsl:text> </xsl:text>
			<xsl:if test="string-length(cor_classif) != 0">
				<span style="width:15px; height:15px; background-color:#{cor_classif};">
					<img src="{$dir_img}refCorClassifPeq.gif" style="vertical-align: bottom;"/>
				</span>
			</xsl:if>
			<!-- Cores da Classifcacao -->
			<xsl:text> </xsl:text><xsl:value-of select="nome_unidade" />
			<!-- <xsl:text> - Disponibilidade</xsl:text> -->
			<img src="{$dir_img}loading2.gif" id="loadlbl{codigo}{position()}" style="display:none" border="0"/>
			<div id="detlbl{codigo}{position()}" class="detalheDisp" nowrap="nowrap" style="display:none">
			  <xsl:if test="nome_unidade != ''">
				<b>Unidade:</b><xsl:text> </xsl:text><xsl:value-of select="nome_unidade" /><br/>
			  </xsl:if>
			  <xsl:if test="telefone != ''">
				<b>Telefone:</b><xsl:text> </xsl:text><xsl:value-of select="telefone" /><br/>
			  </xsl:if>
			  <xsl:if test="url != ''">
				<b>Site:</b><xsl:text> </xsl:text><xsl:value-of select="url" /><br/>
			  </xsl:if>
			  <xsl:if test="email != ''">
				<b>E-Mail:</b><xsl:text> </xsl:text><xsl:value-of select="email" /><br/>
			  </xsl:if>
			  <xsl:if test="endereco != ''">
				<b>Endereço:</b><xsl:text> </xsl:text><xsl:value-of select="endereco" /><br/>
			  </xsl:if>
			</div>
		</label><img src="{$dir_img}refTransparente.gif"/>
		<xsl:if test="concat(classificacao,cutter,complemento) != ''">
			<xsl:text> [</xsl:text><a href="javascript:void(0)" class="LinksLista" onclick="ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{classificacao}&quot;/CLASS', 'vbibltit0', 'Resp', true, onCarregadoBusca)">
				<xsl:value-of select="classificacao" />
			</a>
			<xsl:if test="cutter != ''"><xsl:if test="classificacao!=''"><xsl:text> </xsl:text></xsl:if><xsl:value-of select="cutter" /></xsl:if>
	        <xsl:if test="complemento != ''"><xsl:if test="concat(classificacao,cutter) != ''"><xsl:text> </xsl:text></xsl:if><xsl:value-of select="complemento" /></xsl:if>]
	    </xsl:if>
		<br/>	
		<!-- Tive que colocar position:absolute no Style porque tem um bug no IE
		que desaparece minha div quando eu tenho mexer no style dela pelo js -->
		<div id="sub{codigo}{position()}" style="display:none;margin-bottom:7px;">
		</div>
	</xsl:for-each>
		
  </xsl:template>  
  
    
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
// -->

	<xsl:variable name="dir_doc" select="records/record/geral/record/dir_doc" />
    <xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
    <xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl" />
    <xsl:variable name="dir_js"  select="records/record/geral/record/dir_js"  />
    <xsl:variable name="dir_css" select="records/record/geral/record/dir_css" />

    <xsl:variable name="varalias" select="records/record/geral/record/alias" />
	<xsl:variable name="varid_visual" select="records/record/geral/record/id_visual" />
	<xsl:variable name="varmodelo_resultado" select="records/record/geral/record/modelo_resultado" />
	<xsl:variable name="varcod_matricula" select="records/record/geral/record/cod_matricula" />
	<xsl:variable name="varlogado" select="records/record/geral/record/logado" />
    
    <xsl:choose>
      <xsl:when test="count(records/record/obras) = 0">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>
        <xsl:for-each select="records/record/obras/record">
          <table cellspacing="2" cellpadding="3" align="center" width="100%">
            <tr class="CabecResul" align="left">
              <td>
              	<table cellpadding="0" cellspacing="0" border="0" width="100%">
	                <tr class="CabecResul">
						<td align="center">
							<a href="javascript:imprimirRef('dadosCompletos')" class="LinksLista" style="font-weight: normal">
								<span message="imprimirDadosCompletos"><img src="{$dir_img}refImpressoraPequena.gif" align="absmiddle" style="border:0px; margin-right:3px;"/></span><label message="imprimirDadosCompletos"></label>
							</a>							
						</td>
					</tr>
				</table>
			  </td>
            </tr>
            <tr class="MioloResul">
              <td>
				<table align="center" width="100%" cellspacing="0" cellpadding="3" >
                  <tr class="TrResul" id="dadosCompletos">
                  	<xsl:if test="$varid_visual = 1">
                      <td width="35" valign="top">
					    <!-- Identidade Visual -->
					  	<xsl:choose>
						  <xsl:when test="anexos/record/id_visual = 1">
							<xsl:apply-templates select="anexos"/> 
	                      </xsl:when>
						  <xsl:otherwise>
							<span message="semIdentidadeVisual"><img src="{$dir_img}refSemIdVisual.gif" width="100" height="120" class="RefFotos" /></span>
						  </xsl:otherwise>
						</xsl:choose>
					    <!-- Identidade Visual -->
						
						<!-- Cores/Classificação -->
						<xsl:if test="string-length(cor_classif) != 0">
						  <div style="display:block; margin:2px; width:100px; !width:102px; border:1px #6983B8 solid; font-family: Courier New, Courier, monospace;">
						    <table cellpadding="0" cellspacing="3" border="0">
							  <tr>
								<td width="1%">
									<div style="width:30px; height:30px; background-color:#{cor_classif};">
										<img src="{$dir_img}refCorClassif.gif"/>
									</div>
								</td>
								<td>
									<xsl:value-of select="classificacao"/>
									<xsl:if test="concat(classificacao, cutter) != ''"><br /></xsl:if>
									<xsl:value-of select="cutter"/>
								</td>							
							  </tr>								
						    </table>
						  </div>
						</xsl:if>
						<!-- Cores/Classificação -->
					  </td>
					</xsl:if>
                    <td align="left"><table align="left" width="100%" >
                        <!-- codigo -->
                        <xsl:apply-templates select="codigo"/>
						<!-- classificacao do periodico -->
                        <xsl:apply-templates select="fonte_classificacao"/>
                        <!-- tipo -->
                        <xsl:apply-templates select="descricao"/>
						<!-- titulo -->
						<tr >
					      <td class="CamposDadosCompletos"><label message="titulo"></label>:</td>
					      <td>
					      	<xsl:if test="titulo_artigo != ''">
	          					<xsl:value-of select="titulo_artigo"/><xsl:text> </xsl:text>
	              			</xsl:if> 
	              			<xsl:value-of select="titulo_inicio"/> 
	              			<xsl:if test="titulo_subtit != ''"><xsl:text>: </xsl:text><xsl:value-of select="titulo_subtit"/></xsl:if>
					      </td>
					    </tr>
                        <!-- edicao -->
                        <xsl:apply-templates select="edicao"/>
                        <!-- autores -->
						<xsl:apply-templates select="autores"/>
						<!-- creditos -->
						<xsl:apply-templates select="creditos"/>
						<!-- editores -->
						<xsl:apply-templates select="editores"/>
						<!-- fonte -->
						<xsl:apply-templates select="." mode="fonte-tabela"/>
					    <!-- titulo original -->
					    <xsl:apply-templates select="titulo_original"/>
						<!-- local -->
						<xsl:apply-templates select="local"/>
						<!-- produtor -->
						<xsl:apply-templates select="produtores"/>
						<!-- data -->
						<xsl:apply-templates select="data_pub"/>
						<!-- Somente para DVD, FVD e CDR -->
						<xsl:if test="tipo = 'DVD' or tipo = 'FVD' or tipo = 'CDR'">						
							<!-- duracao -->
							<xsl:apply-templates select="duracao"/>
							<!-- cor -->
							<xsl:apply-templates select="colorido"/>
						</xsl:if>
					    <!-- idiomas -->
                        <xsl:if test="idiomas/record/nome != ''">
                          <tr >
                            <td valign="top" class="CamposDadosCompletos"><label message="idioma_s"></label>:</td>
                            <td><table cellspacing="0" cellpadding="0">
                                <xsl:for-each select="idiomas/record">
                                  <tr >
                                    <td><a class="LinksLista" href="javascript:ctygNextPag( '?acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;'+escape('{tit1}')+'&quot;/IDIOMA', 'vbibltit0', 'Resp', true, onCarregadoBusca)"><xsl:value-of select="nome" /></a></td>
                                  </tr>
                                </xsl:for-each>
                              </table></td>
                          </tr>
                        </xsl:if>
                        <!-- colacao -->
                        <xsl:apply-templates select="colacao"/>
                        <!-- mat anexo -->
                        <xsl:apply-templates select="anexo"/>
                        <!-- isbn -->
                        <xsl:apply-templates select="is_cod"/>
                        <!-- isbn barras -->
                        <xsl:apply-templates select="is_barras"/>
                        <!-- serie -->
                        <xsl:if test="concat(serie,serie_art,volume_qta) != ''">
                          <tr >
                            <td class="CamposDadosCompletos"><label message="serie"></label>:</td>
                            <td>
                              <xsl:if test="serie_art != ''"><xsl:value-of select="serie_art"/><xsl:text> </xsl:text></xsl:if>
                              <xsl:value-of select="serie"/>
                              <xsl:if test="volume_qta != ''">
                                <xsl:if test="concat(serie_art,serie) != ''">, </xsl:if> 
                              	<xsl:value-of select="volume_qta"/>
                              </xsl:if>
                            </td>
                          </tr>
                        </xsl:if>
                        <!-- Assuntos -->
						<xsl:apply-templates select="assuntos"/>
                        <!-- notas -->
						<xsl:apply-templates select="notas"/>
                        <!-- resumo -->
						<xsl:apply-templates select="resumo"/>
						<!-- conteudo -->
						<xsl:apply-templates select="conteudo"/>
						<!-- notas de disponibilidade -->
						<xsl:apply-templates select="notas_disp"/>
                        <!-- Links -->
                        <xsl:if test="count(links/record) != 0">
                          <tr >
                            <td valign="top" class="CamposDadosCompletos"><label message="link_s"></label>:</td>
                            <td><table cellspacing="0" cellpadding="0">
                                <xsl:for-each select="links/record">
                                  <tr >
                                    <td><a target="_blank" class="LinksLista" href="{url}"><xsl:value-of select="descricao" /></a></td>
                                  </tr>
                                </xsl:for-each>
                              </table></td>
                          </tr>
                        </xsl:if>    
						<!-- Unidades -->
						<xsl:if test="tipo != 'EBK' and tipo != 'DEL' and count(unidades/record) > 0">
						  <tr>
					        <td class="CamposDadosCompletos"><label message="unidade_s"></label>:</td>
					        <td>
								<xsl:apply-templates select="unidades"/>
							</td>
					      </tr>		
						</xsl:if>
						<!-- Documentos -->
						<xsl:apply-templates select="documentos"/>
                      </table>
					</td>
                  </tr>
                </table>
			  </td>
            </tr>
            <tr class="RodapeResul" align="center">
              <td colspan="2"><table cellpadding="0" cellspacing="0" border="0">
                  <tr>
                    <td>
                    	<!--Localização-->
						<a class="LinksLista" style="cursor:pointer; margin-right:15px;" onClick="javascript:myLightbox.popup('?acao=imprimir_localizacao&amp;alias={$varalias}&amp;view=vbiblloc0&amp;cod_acervo={codigo}&amp;order=codigo', 'vbiblloc0', 'popup', 250, 270, onCarregadoLocalizacao);">
						  <span message="imprimeBoleto"><img src="{$dir_img}refImpressora.gif" border="0"/></span>
						</a>
						<!--Localização-->
						<!-- Reserva -->
						<input type="hidden" id="cod_acervo" value="{codigo}" />
					 	<!--<xsl:if test="count(unidades/record) > 0">-->
					 	  <xsl:if test="tipo != 'EBK' and tipo != 'DEL' and count(unidades/record) > 0">
					  		<span class="reserva" id="rsv{codigo}" style="margin-right:15px" >
					  		  <span message="carregandoReserva"><img src="{$dir_img}loading2.gif" class="caregandoReserva"/></span>
							  <input id="botao_{position()}" type="image" message="verificarReserva" border="0" src="{$dir_img}refReservar.gif" />
					  		</span>
						  </xsl:if>
						<!--</xsl:if>-->
						<!-- Reserva -->
						<!-- Partes -->
                        <xsl:if test="count(partes/record) != 0">
						   	<a class="LinksLista" style="margin-right:15px" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]={codigo}/CODFONTE', 'vbibltit0', 'Resp', true, onCarregadoBusca)">
						      <span message="verPartesDaObra"><img src="{$dir_img}refParte.gif" style="border:0px; margin-right: 3px;" /></span><label message="parte_s"></label> 
						   	</a><xsl:text> </xsl:text>
                        </xsl:if>
                        <!-- Partes -->
						<!-- Todo -->
						<xsl:if test="tipo != 'FAS'">
                          <xsl:if test="cod_fonte != 0">
						   	<a class="LinksLista" style="margin-right:15px" href="javascript:ctygNextPag('?acao=busca&amp;alias={$varalias}&amp;exp[]={cod_fonte}/CODIGO', 'vbibltit0', 'Resp', true, onCarregadoBusca)">
						   	  <xsl:if test="tipo = 'ART'">
						   	  	<xsl:attribute name="href">javascript:ctygNextPag( '?acao=dados_completos&amp;view=vbibltit1&amp;alias=<xsl:value-of select="$varalias"/>&amp;cod_acervo=<xsl:value-of select="cod_fonte"/>', 'vbibltit1', 'Resp', true, onCarregadoDadosCompletos)</xsl:attribute> 
						   	  </xsl:if>
						      <span message="verFonteDaParte"><img src="{$dir_img}refTodo.gif" style="border:0px; margin-right: 3px;" /></span><label message="fonte"></label> 
						   	</a><xsl:text> </xsl:text>
                          </xsl:if>
						</xsl:if>
                        <!--  Todo -->
					</td>
                  </tr>
                </table></td>
            </tr>
          </table>
          <table cellpadding="0" cellspacing="0" border="0" align="center">
            <tr align="center">
              <td><div id="resultado_sug" style="margin-left:auto; margin-right:auto; width:80%;"></div></td>
            </tr>
          </table>
        </xsl:for-each>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
</xsl:stylesheet>