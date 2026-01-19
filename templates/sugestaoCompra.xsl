<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  <xsl:template match="/">

    <xsl:choose>
      <!-- Se ocorrer erro faça -->
      <xsl:when test="records/record/geral/record/erro != ''">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <!-- Se não ocorrer erro faça -->
      <xsl:otherwise>
		
		<!-- Conteudo da pagina -->
		  <form method="POST" onsubmit="validarSugestaoCompra(); return false;" enctype="text/plain">
   		  <table width="70%" cellspacing="0" cellpadding="10" align="center">
          	<tr align="left">
		      <td class="td_tabin">
				<p>
				  A biblioteca não tem a obra que você procura?<br />
				  Faça sua solicitação de compra. O setor de aquisições irá analisar seu pedido.
				</p>
				
				  <input type="hidden" name="subject" id="subject" value="Sysportal - Sugestão de Compra"/>
					    
				  <table cellspacing="0" cellpadding="2" align="center">
					<tr>
						<td>Autor:</td>
						<td><input SIZE="35" name="autor" id="autor" MAXLENGTH="50" class="Edit" /></td>
					</tr>
					<tr>
						<td>Título:</td>
						<td><input SIZE="35" name="titulo" id="titulo" MAXLENGTH="50" class="Edit" /></td>
					</tr>
					<tr>
						<td>Editora:</td>
						<td><input SIZE="35" name="editora" id="editora" MAXLENGTH="50" class="Edit" /></td>
					</tr>
					<tr>
						<td colspan="2">Tipo de Documento:
							<select name="tipoDoc" id="tipoDoc" size="1" class="Select">                            
								<option>Livro</option>
							    <option>Revista</option>
								<option>Jornal</option>
							    <option>Cd rom</option>
								<option>Disquete</option>
							    <option>Dissertações e Teses</option>
								<option>Outros</option>
							</select>
						</td>
					</tr>
					<tr>
						<td colspan="2">Justifique seu pedido:</td>
					</tr>
					<tr>
						<td colspan="2">
						<textarea name="comentario" id="comentario" rows="5" cols="41" class="TextArea"></textarea>
						</td>
					</tr>
					  <xsl:if test="records/record/geral/record/logado != 'True'">
						<tr>
							<td colspan="2" class="Destaque">
							<br/><br/>Cadastro de Usúario:
							</td>
						</tr>
						<tr>
							<td>Nome:</td>
							<td><input SIZE="35" name="nome" id="nome" MAXLENGTH="50" class="Edit" /></td>
						</tr>
						<tr>
							<td>Usuário:</td>
							<td id="tipoUsuSelect">
								<!-- Lista das categorias dos usuarios na combobox -->
								  <xsl:element name="select">
							  	  	<xsl:attribute name="class">Select</xsl:attribute>
							  	  	<xsl:attribute name="id">tipoUsu</xsl:attribute>
									<xsl:element name="option">
										<xsl:attribute name="value"></xsl:attribute>
										<xsl:attribute name="selected">selected</xsl:attribute>...							   	  	  	
							   	  	</xsl:element>
							   	  	<xsl:for-each select="records/record/listas/record/categorias/record">
							   	  	  <xsl:element name="option">
							   	  	  	<xsl:attribute name="value"><xsl:value-of select="nome" /></xsl:attribute>
							   	  	  	<xsl:value-of select="nome" />										
							   	  	  </xsl:element>
							   	  	</xsl:for-each>    	  
								  </xsl:element>
							</td>
						</tr>
						<tr>
							<td>Unidade do Usuário:</td>
							<td id="unidadeSelect">
								  <xsl:element name="select">
							  	  	<xsl:attribute name="class">Select</xsl:attribute>
							  	  	<xsl:attribute name="id">cod_unidade</xsl:attribute>
									<xsl:element name="option">
										<xsl:attribute name="value"></xsl:attribute>
										<xsl:attribute name="selected">selected</xsl:attribute>...							   	  	  	
							   	  	</xsl:element>
							   	  	<xsl:for-each select="records/record/listas/record/unidades/record">
							   	  	  <xsl:element name="option">
							   	  	  	<xsl:attribute name="value"><xsl:value-of select="cod_unidade" /></xsl:attribute>
							   	  	  	<xsl:value-of select="nome_unidade" />
							   	  	  </xsl:element>
							   	  	</xsl:for-each>    	  
								  </xsl:element>								
							</td>
						</tr>
						<tr>
							<td>Telefone:</td>
							<td><input SIZE="35" name="telefone" id="telefone" MAXLENGTH="50" class="Edit" /></td>
						</tr>
						<tr>
							<td>E-mail:</td>
							<td><input SIZE="35" name="email" id="email" MAXLENGTH="30" class="Edit" /></td>
						</tr>
					  </xsl:if>
				  </table>
		  	  </td>
			</tr>
			<tr>
				<td align="center">
				  <table>
					<tr>
						<td align="center" >
							<div class="bordaButton"><input type="reset" value="Limpar" class="button" onclick="$('autor').focus();" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" /></div>
	            		</td>
	          			<td>
	          				<div class="bordaButton"><input type="submit" value="Enviar" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" /></div>
	          			</td>	            		
					</tr>
				  </table>				
				</td>
			</tr>
			<tr>
	          <td align="center">
	            <div class="textErro" id="textErro"></div></td>
	        </tr>
	  	  </table>
	      </form>	  	  
		
		<!-- Conteudo da pagina -->
	
  	  </xsl:otherwise>
	</xsl:choose>

       
  </xsl:template>
</xsl:stylesheet>
