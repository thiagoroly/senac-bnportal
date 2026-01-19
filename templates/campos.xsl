<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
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
  
  <!-- Autores Principais -->
  <xsl:template match="autores" mode="principal">
  	<xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="varexp_default" select="./parent::record/parent::obras/parent::record/geral/record/exp_default" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />

    <xsl:text> </xsl:text>
    <xsl:for-each select="record[tipo_entrada = 1 or tipo_entrada = 2]">
    	<label id="lblaut{position()}-{cod_record}" class="LabelAutor">
	  		<a class="LinksLista" href="#acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;'+cty.escape('{tit1}')+'&quot;/AUTOR&amp;xsl=vbibltit0">
   				<xsl:value-of select="nome"/>
			</a>
			<div id="detlblaut{position()}-{cod_record}" class="detalheDisp" nowrap="nowrap" style="display:none">
				<xsl:apply-templates select="." mode="autores_detalhe"/>
				<div id="subdetlblaut{position()}-{cod_record}" nowrap="nowrap" style="display:none; margin-top:5px;"></div>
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
		<label id="lblsec{position()}-{cod_record}" class="LabelAutor">
	  		<a class="LinksLista" href="#acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/AUTOR&amp;xsl=vbibltit0">
   				<xsl:value-of select="nome"/>
			</a>
			<div id="detlblsec{position()}-{cod_record}" class="detalheDisp" nowrap="nowrap" style="display:none">
				<xsl:apply-templates select="." mode="autores_detalhe"/>
				<div id="subdetlblsec{position()}-{cod_record}" nowrap="nowrap" style="display:none; margin-top:5px;"></div>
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
    <xsl:for-each select="record">
    	<xsl:if test="qualif != '' and tipo_entrada = 4">
   			<xsl:value-of select="qualif"/><xsl:text>: </xsl:text>
   		</xsl:if>
		<label id="lblaut{position()}-{cod_record}" class="LabelAutor">
	  		<a class="LinksLista" href="#acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/AUTOR&amp;xsl=vbibltit0">
   				<xsl:value-of select="nome"/>
			</a>
			<div id="detlblaut{position()}-{cod_record}" class="detalheDisp" nowrap="nowrap" style="display:none">
				<xsl:apply-templates select="." mode="autores_detalhe"/>
				<div id="subdetlblaut{position()}-{cod_record}" nowrap="nowrap" style="display:none; margin-top:5px;"></div>
			</div>
	    </label>
   		<xsl:if test="qualif != '' and (tipo_entrada = 2 or tipo_entrada = 3)"><xsl:text> (</xsl:text><xsl:value-of select="qualif"/>)</xsl:if>
   		<xsl:if test="nasc_morte != ''"><img src="{$dir_img}refTransparente.gif"/><xsl:text> [</xsl:text><xsl:value-of select="nasc_morte"/>]</xsl:if>
		<br/>				
    </xsl:for-each>
  </xsl:template>

  <!-- Fonte da Legislação -->
  <xsl:template match="fontes">
  	<xsl:for-each select="record">
		<xsl:if test="concat(fonte,data_publicacao,paginas) != '' ">
   			<xsl:value-of select="fonte"/><xsl:text> </xsl:text>
			<xsl:value-of select="data_publicacao"/><xsl:text> </xsl:text>
			<xsl:value-of select="paginas"/><xsl:text> </xsl:text>
			<br/>
		</xsl:if>
	</xsl:for-each>
  </xsl:template>			
 
  <!-- Links do Altera / Revoga da Legislação -->
  <xsl:template name="altrevoga_links">
	<xsl:param name="cod_relacao" />
	<xsl:variable name="links" select="$cod_relacao/parent::record/parent::altrevoga/parent::record/altrevoga_links/record" />	
	<xsl:if test="count($links[cod_relacao=$cod_relacao]) > 0">
		<span class="CamposDadosCompletos" style="display:inline-block;margin-bottom:5px;margin-left:18px;">Link(s):</span><xsl:text> </xsl:text>
		<xsl:for-each select="$links[cod_relacao=$cod_relacao]">
			<a href="{url}" class="LinksLista" target="_blank"><xsl:value-of select="descricao" /></a>
			<xsl:if test="position() != last()"><xsl:text>; </xsl:text></xsl:if>
		</xsl:for-each>
		<br/>
	</xsl:if>
  </xsl:template>			
 
  <!-- Altera / Revoga da Legislação -->
  <xsl:template match="altrevoga">
  	<xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />  
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />	
  	
		    <xsl:for-each select="record">
				<xsl:choose>
					<xsl:when test="img_altera = '1'"><img src="{$dir_img}refLegs2.gif" style="vertical-align:middle;"/></xsl:when>						
					<xsl:otherwise><img src="{$dir_img}refLegs1.gif" style="vertical-align:middle;"/></xsl:otherwise>
				</xsl:choose>
				<xsl:text> </xsl:text>
		   		<a class="LinksLista" href="#acao=busca&amp;alias={$varalias}&amp;exp[]={cod_relacao}/CODIGO&amp;xsl=vbibltit0">	
					<xsl:value-of select="str_relacao"/>
					<xsl:if test="string-length(indicacao) > 0">
						<xsl:text> - </xsl:text><xsl:value-of select="indicacao"/>
					</xsl:if>
					<xsl:variable name="dados">
						<xsl:value-of select="especie"/><xsl:text> </xsl:text>	
						<xsl:value-of select="numero"/><xsl:text> </xsl:text>
						<xsl:value-of select="data_documento"/><xsl:text> </xsl:text>
					</xsl:variable>
					<xsl:if test="string-length(normalize-space($dados)) > 0">
						<xsl:text> - </xsl:text><xsl:value-of select="$dados" />
					</xsl:if>
				</a>
				<br/>				
				<xsl:call-template name="altrevoga_links">
					<xsl:with-param name="cod_relacao" select="cod_relacao"/>
				</xsl:call-template>
		    </xsl:for-each>
		
  </xsl:template> 
 
  <!-- Titulo -->
  <xsl:template match="record" mode="titulo">
 	<xsl:variable name="varmodelo_resultado" select="./parent::record/parent::obras/parent::record/geral/record/modelo_resultado" />
	<xsl:variable name="titulo_inicio">
		<xsl:choose>
			<xsl:when test="tipo = 'LEG'">
    	    	  <xsl:value-of select="especie"/><xsl:text> </xsl:text>	
	        	  <xsl:value-of select="numero"/><xsl:text> </xsl:text>
				  <xsl:value-of select="data_documento"/><xsl:text> </xsl:text>
			</xsl:when>
			<xsl:otherwise>
    	    	<xsl:if test="titulo_artigo != ''">
	        	  <xsl:value-of select="titulo_artigo"/><xsl:text> </xsl:text>
	  	        </xsl:if>
	  	        <xsl:value-of select="titulo_inicio"/>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:variable>
	<xsl:if test="$titulo_inicio != ''">
	  <font class="td_tabin">
		<xsl:if test="((tipo != 'ART') or (tipo != 'PLV') or (tipo != 'PTD')) and ($varmodelo_resultado = 1)">
		  <xsl:attribute name="class">Destaque</xsl:attribute>
		</xsl:if>
		<xsl:value-of select="$titulo_inicio"/>
	  </font>
	</xsl:if>
	<xsl:if test="titulo_subtit != ''"><xsl:text>: </xsl:text><xsl:value-of select="titulo_subtit"/></xsl:if>
	<xsl:if test="concat($titulo_inicio, titulo_subtit) != ''">.</xsl:if>
  </xsl:template> 
  
  <!-- Editores -->  
  <xsl:template match="editores">
  	<xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="varexp_default" select="./parent::record/parent::obras/parent::record/geral/record/exp_default" />
	<xsl:variable name="varmodelo_resultado" select="./parent::record/parent::obras/parent::record/geral/record/modelo_resultado" />
	<xsl:text> </xsl:text>
   	<xsl:for-each select="record">
	  <label id="lble{cod_record}{position()}" class="Label">
	  	<a class="LinksLista" href="#acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/EDITOR&amp;xsl=vbibltit0">
   	   	  <xsl:value-of select="nome"/>
	    </a>
		<!-- <xsl:if test="string-length(razao) != 0">
			<xsl:text> [</xsl:text><xsl:value-of select="razao"/><xsl:text>] </xsl:text>
		</xsl:if> -->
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
   	<xsl:for-each select="record">
   	  <xsl:value-of select="nome"/>
   	  <xsl:if test="position() != last()">;<xsl:text> </xsl:text></xsl:if><xsl:if test="position() = last()">,</xsl:if>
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
  
  <!-- Links -->
  <xsl:template match="links">
	<xsl:text> </xsl:text>
   	<xsl:for-each select="record">
   	  <a class="LinksLista" target="_blank" href="{url}"><xsl:value-of select="descricao"/></a>

	  <xsl:variable name="varmodelo_resultado" select="./parent::record/parent::obras/parent::record/geral/record/modelo_resultado" />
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
  <!-- Links Disponiveis -->
  <xsl:template match="links" mode="disponivel">
	<xsl:text> Disponível: </xsl:text>
	<xsl:apply-templates select="."/>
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
  <xsl:template match="record" mode="id_visual">
	<!-- Variaveis -->
	<xsl:variable name="dir_doc" select="./parent::obras/parent::record/geral/record/dir_doc" />
	<xsl:variable name="dir_img" select="./parent::obras/parent::record/geral/record/dir_img" />
	<xsl:variable name="varlogado" select="./parent::obras/parent::record/geral/record/logado" />
	<xsl:variable name="url_externa" select="./parent::obras/parent::record/geral/record/url_externa" />

	<xsl:choose>
	  	<xsl:when test="./anexos/record/id_visual = 1">
		  	<xsl:for-each select="./anexos/record">
			
			    <xsl:variable name="base"><xsl:choose><xsl:when test="url_externa = 1"><xsl:value-of select="$url_externa"/></xsl:when><xsl:otherwise><xsl:value-of select="$dir_doc"/></xsl:otherwise></xsl:choose></xsl:variable>
			
			
				<xsl:if test="id_visual = 1">
					<a style="position:relative" href="{$base}{caminho}">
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
						<div class="contRefFotos">
						  <img src="{$base}{caminho_thumb}" class="RefFotos">
						  <!-- <img src="{$base}{caminho_thumb}" width="100" height="120" class="RefFotos"> -->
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
									<xsl:choose>
										<!-- Se a extensão da imagem for que o browser interpreta --> 
										<xsl:when test="(extensao_thumb = 'JPG')or(extensao_thumb = 'JPEG')or(extensao_thumb = 'JPE')or(extensao_thumb = 'GIF')or(extensao_thumb = 'PNG')or(extensao_thumb = 'PDF')or(extensao_thumb = 'BMP')">
										<!-- <xsl:when test="contains($caminho_thumb_upper, '.JPG') or contains($caminho_thumb_upper, '.JPEG') or contains($caminho_thumb_upper, '.JPE') or contains($caminho_thumb_upper, '.GIF') or contains($caminho_thumb_upper, '.PNG') or contains($caminho_thumb_upper, '.BMP')"> -->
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
						</div>
						<!-- Extensões de imagens que não são interpretadas pelo browser -->
						<xsl:if test="(extensao != 'JPG')and(extensao != 'JPEG')and(extensao != 'JPE')and(extensao != 'GIF')and(extensao != 'PNG')and(extensao != 'PDF')and(extensao != 'BMP')">
							<xsl:if test="string-length(caminho_thumb) = 0">		
								<div class="extensao"><xsl:value-of select="extensao"/></div>
							</xsl:if>
						</xsl:if>
					</a>
				</xsl:if>
			</xsl:for-each>
        </xsl:when>
	  	<xsl:otherwise>
		  <span message="semIdentidadeVisual"><div class="contRefFotos"><img src="{$dir_img}refSemIdVisual.gif" width="100" height="120" class="RefFotos" /></div></span>
	  	</xsl:otherwise>
	</xsl:choose>

			
  </xsl:template>
  
  <!-- Anexos -->
  <xsl:template match="anexos" mode="link">
	<!-- Variaveis -->
	<xsl:variable name="dir_doc"   select="./parent::record/parent::obras/parent::record/geral/record/dir_doc" />
	<xsl:variable name="dir_img"   select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
	<xsl:variable name="varlogado" select="./parent::record/parent::obras/parent::record/geral/record/logado" />
	<xsl:variable name="varalias"  select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="total"     select="count(record)" />
	
	<xsl:for-each select="record[position()=1]">
		<!-- Image -->
		<input type="image" style="margin-right:15px" message="visualizarImagens" align="absmiddle" border="0" src="{$dir_img}refFoto.gif" onclick="window.location.href='#acao=anexo&amp;cod_acervo={codigo}&amp;alias={$varalias}&amp;xsl=vbiblane0'"/>
	</xsl:for-each>
  </xsl:template>
  
  <!-- Documentos -->
  <xsl:template match="documentos" mode="link">
  	<!-- Variaveis -->
	<xsl:variable name="dir_doc" select="./parent::record/parent::obras/parent::record/geral/record/dir_doc" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
	<xsl:variable name="varlogado" select="./parent::record/parent::obras/parent::record/geral/record/logado" />
	<xsl:variable name="varalias"  select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="total"     select="count(record)" />
	
	<xsl:for-each select="record[position()=1]">
		<!-- Link -->
		<a class="LinksLista" href="javascript:void(0)" onclick="">
			<xsl:attribute name="onclick">myLightbox.popup('?acao=anexo&amp;cod_acervo=<xsl:value-of select="codigo"/>&amp;documento=1&amp;alias=<xsl:value-of select="$varalias"/>', 'vbibldoc0', 'popup', 320, 270, cty.popup.onLoad)</xsl:attribute>
			<input type="image" style="margin-right:15px" message="visualizarDocumentos" align="absmiddle" border="0" src="{$dir_img}refClips.gif" />
		</a>
	</xsl:for-each>
  </xsl:template>

  <!-- Documentos -->
  <xsl:template match="documentos">
  	<!-- Variaveis -->
	<xsl:variable name="dir_doc" select="./parent::record/parent::obras/parent::record/geral/record/dir_doc" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
	<xsl:variable name="varlogado" select="./parent::record/parent::obras/parent::record/geral/record/logado" />
	<xsl:variable name="url_externa" select="./parent::record/parent::obras/parent::record/geral/record/url_externa" />
	
	  <xsl:for-each select="record">
	    
		<xsl:variable name="base"><xsl:choose><xsl:when test="url_externa = 1"><xsl:value-of select="$url_externa"/></xsl:when><xsl:otherwise><xsl:value-of select="$dir_doc"/></xsl:otherwise></xsl:choose></xsl:variable>	  
	  
	  	<a class="LinksLista" href="javascript:void(0)" onclick="cty.windowOpen('{$base}{caminho}', 'Documentos')">
		<!-- Link -->
		<xsl:choose>
	  		<xsl:when test="(forma_acesso = 1) and ($varlogado = 'False')">
	  			<xsl:attribute name="onclick"><xsl:text>alert(message.msg19);</xsl:text></xsl:attribute>	  			
	  		</xsl:when>
			<xsl:otherwise>
				<xsl:if test="string-length(msg_alerta) != 0">
				 	<xsl:attribute name="onclick"><xsl:text>if(confirm('</xsl:text><xsl:value-of select="msg_alerta"/><xsl:text>')){cty.windowOpen('</xsl:text><xsl:value-of select="$base"/><xsl:value-of select="caminho"/><xsl:text>')}</xsl:text></xsl:attribute>
				</xsl:if>
			</xsl:otherwise>
		</xsl:choose>
		<!-- Image -->
		<img class="LinksLista" style="margin-right:3px;vertical-align:middle;" border="0" src="{$dir_img}refClips.gif" alt="{descricao}" title="{descricao}">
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

  </xsl:template>
  
  <!-- Fonte -->
  <xsl:template match="record" mode="fonte-tabela">
  	<xsl:if test="fonte != ''">
	    <xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
			  
		<label class="mk-fonte"><xsl:value-of select="fonte" /></label>
		<xsl:if test="fasc_ano != ''">, <label message="anoMin"></label> <label class="mk-anofasc"><xsl:value-of select="fasc_ano" /></label>
		</xsl:if>
		<xsl:if test="fasc_volume != ''">, v. <label class="mk-volfasc"><xsl:value-of select="fasc_volume" /></label>
		</xsl:if>
		<xsl:if test="fasc_numero != ''">, n. <label class="mk-numfasc"><xsl:value-of select="fasc_numero" /></label>
		</xsl:if>
		<xsl:if test="fasc_data != ''">, <label class="mk-datafasc"><xsl:value-of select="fasc_data" /></label>
		</xsl:if>.
		
	</xsl:if>
  </xsl:template>
  
  <!-- Assuntos -->
  <xsl:template match="assuntos">
    <xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="varexp_default" select="./parent::record/parent::obras/parent::record/geral/record/exp_default" />
	<xsl:for-each select="record">
	  [<label id="lblass{position()}-{cod_record}" class="LabelAssunto">
	  	<!--<a class="RefAssunto" href="#acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/ASSUNTO&amp;xsl=vbibltit0">-->
		<a class="RefAssunto" href="javascript:cty.history.load('#acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;'+ cty.escape('{tit1}') +'&quot;/ASSUNTO&amp;xsl=vbibltit0')"> 
		<xsl:value-of select="nome"/> 
		</a>
		<div id="detlblass{position()}-{cod_record}" class="detalheDisp" nowrap="nowrap" style="display:none">
		</div>
	  </label>]
    </xsl:for-each>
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
			<input type="image" message="comentariosSobreObra" src="{$dir_img}refComentario.gif" align="absmiddle" onclick="myLightbox.popup('?acao=lista&amp;alias={$varalias}&amp;view=vbiblcmt0&amp;codigo={$codigo}&amp;paginar=0&amp;order=cod_comentario desc', 'vbiblcmt0', 'popup', 447, 350, cty.popup.onLoad)"/>
		</div>
	</xsl:if>
  </xsl:template>
    
  <!-- Favorito -->
  <xsl:template name="favoritos">
  	<xsl:param name="favoritos" />
  	<xsl:param name="geral" />
	<xsl:param name="codigo" />
	<xsl:param name="position" />
	
	<xsl:if test="$geral/logado = 'True' and $geral/favoritos = 1">
		<xsl:variable name="varalias" select="$geral/alias" />
  	 	<xsl:variable name="dir_img" select="$geral/dir_img" />	
		<!-- Icone comentario -->
		<div style="float: right;margin-right:10px;" id="comentario">
			
			<label id="lblf{$codigo}{$position}" class="Label">
				<input type="image" id="favorito{$codigo}" class="favoritos" message="adicionarAosFavoritos" src="{$dir_img}refFavorito.gif" align="absmiddle" onclick="myLightbox.popup('?acao=imprimir_localizacao&amp;order=codigo&amp;alias={$varalias}&amp;cod_acervo={$codigo}', 'vbiblfav0', 'popup', 440, 150, cty.vbiblfav0.onLoad)">
					<xsl:if test="count($favoritos/record) = 0">
						<xsl:attribute name="src"><xsl:value-of select="$dir_img"/>refFavoritoGray.gif</xsl:attribute> 
						<xsl:attribute name="onmouseover">this.src='<xsl:value-of select="$dir_img"/>refFavorito.gif'</xsl:attribute>
						<xsl:attribute name="onmouseout">this.src='<xsl:value-of select="$dir_img"/>refFavoritoGray.gif'</xsl:attribute>
					</xsl:if>
					<xsl:if test="count($favoritos/record) > 0">
						<xsl:attribute name="alt"></xsl:attribute>
						<xsl:attribute name="title"></xsl:attribute>
						<xsl:attribute name="onclick">cty.vbiblfav0.remove(<xsl:value-of select="$codigo"/>, this)</xsl:attribute> 
					</xsl:if>
				</input>
				<div id="detlblf{$codigo}{$position}" class="detalheDisp" nowrap="nowrap" style="display:none;width:200px;"><xsl:value-of select="$favoritos/record/comentario"/></div>
			</label>
			
		</div>
	</xsl:if>
  </xsl:template>	

  <xsl:template name="tipo-periodico">
    <xsl:param name="cientifico" />
	<xsl:param name="periodico_tecnico" />
	<xsl:param name="periodico_raro" />
	<xsl:param name="academico" />
	<xsl:param name="generalidade" />

	<xsl:if test="$cientifico = '1' or $periodico_tecnico = '1' or $periodico_raro = '1' or $academico = '1' or $generalidade = '1' ">
	  <!-- tr>
	    <td valign="top" nowrap="nowrap" class="CamposDadosCompletos"><label message="tipo"></label>:</td>
	    <td -->
		   <xsl:if test="$cientifico = '1'"><xsl:text>Científico</xsl:text><br /></xsl:if>
		   <xsl:if test="$periodico_tecnico = '1'"><xsl:text>Periódico Técnico</xsl:text><br /></xsl:if>
		   <xsl:if test="$periodico_raro = '1'"><xsl:text>Periódico Raro</xsl:text><br /></xsl:if>
		   <xsl:if test="$academico = '1'"><xsl:text>Acadêmico</xsl:text><br /></xsl:if>
		   <xsl:if test="$generalidade = '1'"><xsl:text>Generalidade</xsl:text><br /></xsl:if>
	    <!-- /td>
	  </tr -->
	</xsl:if>
  </xsl:template>	

  <!-- Creditos -->
  <xsl:template match="creditos">
  	<xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
    <!-- tr>
        <td valign="top" class="CamposDadosCompletos"><label message="credito_s"></label>:</td>
        <td -->
        	<xsl:for-each select="record">
        		<xsl:if test="not (preceding-sibling::record/credito = credito)">
        			<xsl:if test="position() &gt; 1"><br/></xsl:if>
					<xsl:value-of select="credito"/><xsl:text>: </xsl:text>
				</xsl:if>
				<xsl:if test="preceding-sibling::record/credito = credito"><xsl:text>, </xsl:text></xsl:if>
				<a class="LinksLista" href="#acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/CREDITO&amp;xsl=vbibltit0">
		   		  <label id="lblcrd{position()}-{cod_record}" class="LabelCredito">
			  		<a class="LinksLista" href="#acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/AUTOR&amp;xsl=vbibltit0">
		   			  <xsl:value-of select="nome"/>
					</a>
					<div id="detlblcrd{position()}-{cod_record}" class="detalheDisp" nowrap="nowrap" style="display:none">
					</div>			
			      </label>
				</a>				
		    </xsl:for-each>
		<!-- /td>
	</tr -->
  </xsl:template>

  <!-- Membros -->
  <xsl:template name="membros">
	<xsl:param name="record" />
	<xsl:param name="label" />
	<xsl:param name="tipo" />
	<xsl:param name="campo_invert" />
  	
	<xsl:variable name="varalias" select="$record/parent::membros/parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="dir_img" select="$record/parent::membros/parent::record/parent::obras/parent::record/geral/record/dir_img" />
    
	<xsl:for-each select="$record[tipo_relacao=$tipo]">
		<label id="lblmem{tipo}_{position()}-{cod_record}" class="LabelMembro">
			<a class="LinksLista" href="#acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/{$campo_invert}&amp;xsl=vbibltit0">
				<xsl:value-of select="nome"/>
			</a>				
			<div id="detlblmem{tipo}_{position()}-{cod_record}" class="detalheDisp" nowrap="nowrap" style="display:none">
				<xsl:apply-templates select="." mode="autores_detalhe"/>
				<div id="subdetlblmem{tipo}_{position()}-{cod_record}" nowrap="nowrap" style="display:none; margin-top:5px;"></div>
			</div>			
		</label>
		<br/>
	</xsl:for-each>
  </xsl:template>

  <!-- Membros - Emitentes -->
  <xsl:template match="membros" mode="emitente">
	<xsl:call-template name="membros">
		<xsl:with-param name="record" select="./record"/>
		<!-- xsl:with-param name="label"><label message="emitente_s"></label></xsl:with-param -->
		<xsl:with-param name="tipo" select="'7'"/>
		<xsl:with-param name="campo_invert" select="'emitente'"/>
	</xsl:call-template>
  </xsl:template>

  <!-- Membros - Destinatarios -->
  <xsl:template match="membros" mode="destinatario">
	<xsl:call-template name="membros">
		<xsl:with-param name="record" select="./record"/>
		<!-- xsl:with-param name="label"><label message="destinatario_s"></label></xsl:with-param -->
		<xsl:with-param name="tipo" select="'8'"/>
		<xsl:with-param name="campo_invert" select="'destinatario'"/>
	</xsl:call-template>
  </xsl:template>  

  <!-- Areas -->
  <xsl:template match="areas">
  	<xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
    <!-- tr>
        <td valign="top" class="CamposDadosCompletos"><label message="area_s"></label>:</td>
        <td -->
        	<xsl:for-each select="record">
        		<a class="LinksLista" href="#acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/AREACON&amp;xsl=vbibltit0">
		   		  <xsl:value-of select="nome"/>
				</a>				
				<br/>
		    </xsl:for-each>
		<!-- /td>
	</tr -->
  </xsl:template>

  <!-- Projetos -->
  <xsl:template match="projetos">
  	<xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
    <!-- tr>
        <td valign="top" class="CamposDadosCompletos"><label message="projeto_s"></label>:</td>
        <td -->
        	<xsl:for-each select="record">
        		<a class="LinksLista" href="#acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/GRINFO&amp;xsl=vbibltit0">
		   		  <xsl:value-of select="nome"/>
				</a>				
				<br/>
		    </xsl:for-each>
		<!-- /td>
	</tr -->
  </xsl:template>
  
  <!-- Colaboradores -->
  <xsl:template match="colaboradores">
  	<xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="dir_img" select="./parent::record/parent::obras/parent::record/geral/record/dir_img" />
    <!-- tr>
        <td valign="top" class="CamposDadosCompletos"><label message="colaborador_es"></label>:</td>
        <td -->
        	<xsl:for-each select="record">
        		<a class="LinksLista" href="#acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/GRMAT&amp;xsl=vbibltit0">
		   		  <xsl:value-of select="nome"/>
				</a>				
				<br/>
		    </xsl:for-each>
		<!-- /td>
	</tr -->
  </xsl:template>

  <!-- Produtores -->  
  <xsl:template match="produtores">
	<!-- tr>
      <td class="CamposDadosCompletos"><label message="produtor"></label>:</td>
      <td -->
	    <xsl:for-each select="record">
   	      <xsl:value-of select="nome"/>
   	      <xsl:if test="position() != last()"><br/></xsl:if>
   	    </xsl:for-each>
	  <!-- /td>
    </tr -->   	
  </xsl:template>
  
  <!-- Fabricante -->  
  <xsl:template match="fabricantes">
	<!-- tr>
      <td class="CamposDadosCompletos"><label message="fabricante"></label>:</td>
      <td -->
	    <xsl:for-each select="record">
   	      <xsl:value-of select="nome"/>
   	      <xsl:if test="position() != last()"><br/></xsl:if>
   	    </xsl:for-each>
	  <!-- /td>
    </tr -->   	
  </xsl:template>  
  

  <!-- Cursos -->
  <xsl:template match="cursos">
    <xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	<xsl:variable name="varexp_default" select="./parent::record/parent::obras/parent::record/geral/record/exp_default" />
	
	<!-- tr >
      <td valign="top" nowrap="nowrap" class="CamposDadosCompletos"><label message="curso_s"></label>:</td>
      <td -->
        <xsl:for-each select="record">
		  	<a class="RefAssunto" href="#acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/CURSO&amp;xsl=vbibltit0"> 
				<xsl:value-of select="nome"/> 
			</a>
		  <xsl:if test="position() != last()"><br/></xsl:if>
	    </xsl:for-each>
      <!-- /td>
    </tr -->
		
  </xsl:template>  

  <!-- Idiomas -->
  <xsl:template match="idiomas">
    <xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
	
	<xsl:for-each select="record">
	  	<a class="LinksLista" href="#acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{tit1}&quot;/IDIOMA&amp;xsl=vbibltit0">
	  		<xsl:value-of select="nome" />
	  		<xsl:choose>
			    <xsl:when test="tag = '42'">
			       <xsl:text> (Legenda)</xsl:text>
			    </xsl:when>
			    <xsl:when test="tag = '43'">
			       <xsl:text> (Dublagem)</xsl:text>
			    </xsl:when>
			</xsl:choose>	 
  		</a><br/>
	</xsl:for-each>
		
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
		<input type="image" src="{$dir_img}pastaFechada.gif" id="img{codigo}{position()}" border="0" onclick="cty.vbibltit1.verificaDisponibilidade({$codigo}, '{cod_unidade}', '{$varalias}', 'sub{codigo}{position()}');"/>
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
			<xsl:text> [</xsl:text><a class="LinksLista" href="#acao=busca&amp;alias={$varalias}&amp;exp[]=&quot;{classificacao}&quot;/CLASS&amp;xsl=vbibltit0">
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

  <!-- Campo-Conteudo -->
  <xsl:template name="tabela">
	<xsl:param name="label"/>
	<xsl:param name="campo"/>
	<xsl:param name="text"/>
	<xsl:param name="invert"/>
	
	<xsl:if test="string-length($campo) != 0 or string-length($text) != 0">
	  <tr>
	    <td valign="top" nowrap="nowrap" width="1%" class="CamposDadosCompletos">
	    	<xsl:if test="string-length($label) != 0"><xsl:copy-of select="$label"/>:</xsl:if>
	    </td>
	    <td class="mk">
	    	<xsl:if test="string-length($invert) != 0">
	    		<xsl:attribute name="class">mk mk-<xsl:value-of select="$invert"/></xsl:attribute>
	    	</xsl:if>	
	    	<xsl:choose>
		    	<xsl:when test="string-length($text) != 0">
		    		<xsl:copy-of select="$text"/>
		    	</xsl:when>	
		    	<xsl:otherwise>
		    		<xsl:apply-templates select="$campo"/>
		    	</xsl:otherwise>			    	
	    	</xsl:choose>
	    	<p style="display:none;"> x </p>
	    </td>
	  </tr>
	</xsl:if>
  </xsl:template>
  
  <xsl:template name="cty-substring">
	<xsl:param name="text"/>
	<xsl:param name="textlength"/>
    <xsl:choose>
	   <xsl:when test="string-length($text) &gt; $textlength">	
	      <xsl:choose>
             <xsl:when test="substring($text, $textlength, 1)=' '">
			    <xsl:value-of select="substring($text, 1, $textlength)" /> 
   			 </xsl:when>	
	         <xsl:otherwise>

			    <xsl:call-template name="cty-substring">
				   <xsl:with-param name="text" select="$text"/>
				   <xsl:with-param name="textlength" select="$textlength+1"/>
				</xsl:call-template>

	         </xsl:otherwise>
		  </xsl:choose>   	 
	   </xsl:when>
	   <xsl:otherwise>
		  <xsl:value-of select="$text"/>
	   </xsl:otherwise>
	</xsl:choose>   
  </xsl:template>
  
  
  <xsl:template match="notas|resumo|conteudo|notas_disp|ementa|integra" mode="truncate">
    
	<xsl:variable name="allowable-length" select="200"/>
	<xsl:variable name="text">
		<xsl:value-of select="."/>
	</xsl:variable>

	<xsl:variable name="codigo">
		<xsl:value-of select="../codigo"/>
	</xsl:variable>


	<span id="lblsum{$codigo}" onclick="">
		<xsl:if test="string-length($text) &gt; $allowable-length">
			<xsl:attribute name="class">Label</xsl:attribute>
			<xsl:attribute name="style">cursor:pointer</xsl:attribute>		  
		</xsl:if>	

		<xsl:variable name="text-aux">
		   <xsl:call-template name="cty-substring">
			  <xsl:with-param name="text" select="$text"/>
			  <xsl:with-param name="textlength" select="$allowable-length"/>
		   </xsl:call-template>
		</xsl:variable>
		
		<xsl:call-template name="line-breaks">
		  <xsl:with-param name="text" select="$text-aux"/>
		</xsl:call-template>
		
		<xsl:if test="string-length($text) &gt; $allowable-length">
			<xsl:text>...</xsl:text>
		</xsl:if>
		
		<div id="detlblsum{$codigo}" class="detalheDisp" style="display:none;width:400px;">
			<xsl:call-template name="line-breaks">
			  <xsl:with-param name="text" select="$text"/>
			</xsl:call-template>
		</div>
	</span>
	
  </xsl:template>

  
  <xsl:template match="notas|resumo|conteudo|notas_disp|ementa|integra">
    <xsl:call-template name="line-breaks">
	  <xsl:with-param name="text" select="."/>
	</xsl:call-template>
  </xsl:template>
	
  <xsl:template mode="tabela" match="codigo|descricao|edicao|colacao|anexo|is_cod|is_barras|colorido|duracao|data_pub|local_fisico|local|notas|resumo|conteudo|notas_disp|fonte_classificacao|sistema_tv|instituicoes|numero|issn|suplemento|fonte|numero_externo|data_processo|ultima_carga|orgao|comarca|interessados|ementa|integra|area|projeto|congresso|titulo_original|orientador|desc_fisica|retencao|nome_setor|ano|fasc_ano|fasc_volume|fasc_numero|fasc_data|periodicidade|idiomas|autores|editores|assuntos|fontes|altrevoga|creditos|cursos|fabricantes|produtores|links|documentos|areas|projetos|colaboradores|unidades">
	
	<xsl:call-template name="tabela">
		<xsl:with-param name="invert">
			
			<xsl:if test="name() = 'ano'">anocol</xsl:if>
			<xsl:if test="name() = 'edicao'">edicao</xsl:if>
			<xsl:if test="name() = 'fasc_ano'">anofasc</xsl:if>
			<xsl:if test="name() = 'fasc_volume'">volfasc</xsl:if>
			<xsl:if test="name() = 'fasc_numero'">numfasc</xsl:if>
			<xsl:if test="name() = 'fasc_data'">datafasc</xsl:if>
			<xsl:if test="name() = 'fonte'">fonte</xsl:if>
			<xsl:if test="name() = 'idiomas'">idioma</xsl:if>
			<xsl:if test="name() = 'autores'">autor</xsl:if>
			<xsl:if test="name() = 'congresso'">congresso</xsl:if>
			<xsl:if test="name() = 'numero'">numero</xsl:if>
			<xsl:if test="name() = 'data_processo'">datapro</xsl:if>
			<xsl:if test="name() = 'numero_externo'">next</xsl:if>
			<xsl:if test="name() = 'ultima_carga'">ultcarga</xsl:if>
			<xsl:if test="name() = 'comarca'">comarca</xsl:if>
			<xsl:if test="name() = 'orgao'">orgao</xsl:if>
			<xsl:if test="name() = 'ementa'">ementa</xsl:if>
			<xsl:if test="name() = 'orientador'">orientador</xsl:if>
			<xsl:if test="name() = 'local'">local</xsl:if>
			<xsl:if test="name() = 'instituicoes'">editor</xsl:if>
			<xsl:if test="name() = 'editores'">editor</xsl:if>
			<xsl:if test="name() = 'data_pub'">data</xsl:if>
			<xsl:if test="name() = 'assuntos'">assunto</xsl:if>

		</xsl:with-param>
		<xsl:with-param name="label">
			
				<xsl:if test="name() = 'ano'"><label message="ano_colecao"></label></xsl:if>
				<xsl:if test="name() = 'fasc_ano'"><label message="anoFasc"></label></xsl:if>
				<xsl:if test="name() = 'fasc_volume'"><label message="volume"></label></xsl:if>
				<xsl:if test="name() = 'fasc_numero'"><label message="numero"></label></xsl:if>
				<xsl:if test="name() = 'fasc_data'"><label message="dataFasc"></label></xsl:if>
				<xsl:if test="name() = 'periodicidade'"><label message="periodicidade"></label></xsl:if>

				<xsl:if test="name() = 'descricao'"><label message="tipo"></label></xsl:if>
				<xsl:if test="name() = 'codigo'"><label message="codigo"></label></xsl:if>
				<xsl:if test="name() = 'edicao'"><label message="edicao"></label></xsl:if>
				<xsl:if test="name() = 'colacao'"><label message="descricaoFisica"></label></xsl:if>
				<xsl:if test="name() = 'area'"><label message="area"></label></xsl:if>
				<xsl:if test="name() = 'projeto'"><label message="projeto"></label></xsl:if>
				<xsl:if test="name() = 'congresso'"><label message="congresso"></label></xsl:if>
				<xsl:if test="name() = 'anexo'">
					<xsl:choose>
						<xsl:when test="./parent::record/tipo = 'DOC'"><label message="pasta"></label></xsl:when>
						<xsl:otherwise><label message="materialAnexo"></label></xsl:otherwise>
					</xsl:choose>
				</xsl:if>
				<xsl:if test="name() = 'colorido'"><label message="cor"></label></xsl:if>
				<xsl:if test="name() = 'duracao'"><label message="duracao"></label></xsl:if>
				<xsl:if test="name() = 'data_pub'"><label message="data"></label></xsl:if>
				<xsl:if test="name() = 'local_fisico'">
				<xsl:choose>
						<xsl:when test="./parent::record/tipo_pai = 'DCO'"><label message="arquivoInativo"></label></xsl:when>
						<xsl:otherwise><label message="local_fisico"></label></xsl:otherwise>
					</xsl:choose>
				</xsl:if>	  
				<xsl:if test="name() = 'local'">
					<xsl:choose>
						<xsl:when test="./parent::record/tipo = 'OFI'"><label message="origemMunicipio"></label></xsl:when>
						<xsl:otherwise><label message="local"></label></xsl:otherwise>
					</xsl:choose>
				</xsl:if>
				<xsl:if test="name() = 'desc_fisica'">
					<xsl:choose>
						<xsl:when test="./parent::record/tipo_pai = 'DCO'"><label message="armazenamento"></label></xsl:when>
						<xsl:otherwise><label message="descFisica"></label></xsl:otherwise>
					</xsl:choose>
				</xsl:if>
				<xsl:if test="name() = 'nome_setor'">
					<xsl:choose>
						<xsl:when test="./parent::record/tipo_pai = 'DCO'"><label message="unidadeOrganizacional"></label></xsl:when>
						<xsl:otherwise><label message="setor"></label></xsl:otherwise>
					</xsl:choose>
				</xsl:if>	  
				<xsl:if test="name() = 'notas'"><label message="notas"></label></xsl:if>
				<xsl:if test="name() = 'resumo'"><label message="resumo"></label></xsl:if>
				<xsl:if test="name() = 'conteudo'"><label message="conteudo"></label></xsl:if>
				<xsl:if test="name() = 'is_cod'"><label message="isbn"></label></xsl:if>
				<xsl:if test="name() = 'is_barras'"><label message="isbnBarras"></label></xsl:if>
				<xsl:if test="name() = 'notas_disp'"><label message="notasDisponibilidade"></label></xsl:if>
				<xsl:if test="name() = 'fonte_classificacao'"><label message="classificacaoPeriodico"></label></xsl:if>	  
				<xsl:if test="name() = 'sistema_tv'"><label message="sistemaTv"></label></xsl:if>
				<xsl:if test="name() = 'instituicoes'">
				<xsl:choose>
						<xsl:when test="./parent::record/tipo = 'DIS'"><label message="instituicao"></label></xsl:when>
						<xsl:otherwise><label message="entidade"></label></xsl:otherwise>
					</xsl:choose>
				</xsl:if>
				<xsl:if test="name() = 'numero'">
				<xsl:choose>
						<xsl:when test="./parent::record/tipo_pai = 'DCO'"><label message="numero"></label></xsl:when>
						<xsl:otherwise><label message="numeroProcesso"></label></xsl:otherwise>
					</xsl:choose>
				</xsl:if>
				<xsl:if test="name() = 'issn'"><label message="issn"></label></xsl:if>
				<xsl:if test="name() = 'suplemento'"><label message="suplemento"></label></xsl:if>
				<xsl:if test="name() = 'fonte'">
					<xsl:choose>
						<xsl:when test="./parent::record/tipo_pai = 'FAS'"><label message="tituloDoPeriodico"></label></xsl:when>
						<xsl:otherwise><label message="fonte"></label></xsl:otherwise>
					</xsl:choose>
				</xsl:if>
				<xsl:if test="name() = 'data_processo'"><label message="dataProcesso"></label></xsl:if>
				<xsl:if test="name() = 'numero_externo'"><label message="numeroExterno"></label></xsl:if>
				<xsl:if test="name() = 'ultima_carga'"><label message="ultimaAtualizacao"></label></xsl:if>
				<xsl:if test="name() = 'orgao'"><label message="orgao"></label></xsl:if>
				<xsl:if test="name() = 'comarca'"><label message="comarca"></label></xsl:if>
				<xsl:if test="name() = 'interessados'"><label message="interessados"></label></xsl:if>
				  <xsl:if test="name() = 'ementa'"><label message="ementa"></label></xsl:if>
				<xsl:if test="name() = 'titulo_original'"><label message="tituloOriginal"></label></xsl:if>
				<xsl:if test="name() = 'integra'"><label message="integra"></label></xsl:if>
				<xsl:if test="name() = 'orientador'"><label message="orientador"></label></xsl:if>
				<xsl:if test="name() = 'retencao'"><label message="prazoRetencao"></label></xsl:if>
				<xsl:if test="name() = 'editores'"><label message="editor_es"></label></xsl:if>
				<xsl:if test="name() = 'idiomas'"><label message="idioma_s"></label></xsl:if>
				<xsl:if test="name() = 'autores'"><label message="autor_es"></label></xsl:if>
				<xsl:if test="name() = 'assuntos'"><label message="assunto_s"></label></xsl:if>
				<xsl:if test="name() = 'fontes'"><label message="fontes"></label></xsl:if>
				<xsl:if test="name() = 'altrevoga'">
					<xsl:choose>
						<xsl:when test="tipo = 'JUR'">
							<label message="andamento"></label>:
						</xsl:when>
						<xsl:otherwise>
							<label message="alteracoes"></label>:
						</xsl:otherwise>
					</xsl:choose>
				</xsl:if>
				<xsl:if test="name() = 'creditos'"><label message="credito_s"></label></xsl:if>
				<xsl:if test="name() = 'cursos'"><label message="curso_s"></label></xsl:if>
				<xsl:if test="name() = 'fabricantes'"><label message="fabricante"></label></xsl:if>
				<xsl:if test="name() = 'produtores'"><label message="produtor"></label></xsl:if>
				<xsl:if test="name() = 'links'"><label message="link_s"></label></xsl:if>
				<xsl:if test="name() = 'documentos'"><label message="documentos"></label></xsl:if>
				<xsl:if test="name() = 'areas'"><label message="area_s"></label></xsl:if>
				<xsl:if test="name() = 'projetos'"><label message="projeto_s"></label></xsl:if>
				<xsl:if test="name() = 'colaboradores'"><label message="colaborador_es"></label></xsl:if>
				<xsl:if test="name() = 'unidades'"><label message="unidade_s"></label></xsl:if>

		</xsl:with-param>
		<xsl:with-param name="text">

				<xsl:choose>
		      		<xsl:when test="name() = 'colorido'">
		      			<xsl:if test=". = '0'"><label message="pretoBranco"></label></xsl:if>
		      			<xsl:if test=". = '1'"><label message="colorido"></label></xsl:if>
		      		</xsl:when>
		      		<xsl:when test="name() = 'instituicoes'">
						<xsl:value-of select="record/nome"/>
		      		</xsl:when>
					<xsl:when test="name() = 'colacao'">
						<xsl:apply-templates select="." mode="point"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:apply-templates select="."/>
		      		</xsl:otherwise>
		      	</xsl:choose>	

		</xsl:with-param>
	</xsl:call-template>

  </xsl:template>

  
</xsl:stylesheet>  