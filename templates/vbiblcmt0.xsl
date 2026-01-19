<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
<xsl:include href="erro.xsl"/>
<xsl:decimal-format decimal-separator="," grouping-separator="."/>

  <xsl:template match="avaliacao">
  	<xsl:choose>
		<xsl:when test=". = 1">Ruim</xsl:when>
		<xsl:when test=". = 2">Regular</xsl:when>
		<xsl:when test=". = 3">Bom</xsl:when>
		<xsl:when test=". = 4">Ótimo</xsl:when>
		<xsl:when test=". = 5">Excelente</xsl:when>
	</xsl:choose>
  </xsl:template>

<xsl:template match="/">

	<xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
	<xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl" />
	<xsl:variable name="varalias" select="records/record/geral/record/alias" />
	<xsl:variable name="varcodigo" select="records/record/geral/record/codigo" />
	<xsl:variable name="varcod_matricula" select="records/record/geral/record/cod_matricula" />
	<xsl:variable name="varlogado" select="records/record/geral/record/logado" />
	<xsl:variable name="varcount" select="count(records/record/obras/record)" />
	<xsl:variable name="varsum" select="sum(records/record/obras/record/avaliacao)" />
	<xsl:variable name="varlogin_instituicao" select="records/record/geral/record/login_instituicao" />
	
	<input type="hidden" id="varcount" value="{$varcount}"/>
	<input type="hidden" id="varsum" value="{$varsum}"/>
	
	<input type="hidden" id="codigo" value="{$varcodigo}"/>
	<div id="estComentario" style="display:none">
		<xsl:choose>
			<xsl:when test="count(records/record/obras/record) != 0">
				<xsl:variable name="var_comentarios" select="records/record/obras/record"/>
				<xsl:variable name="var_tot_coment" select="count($var_comentarios)"/>

				<div style="width:115px;">
					<div>
						<div style="float:left;text-align:right;width:45px;">
							<xsl:value-of select="format-number( (100 * count($var_comentarios[avaliacao=5])) div $var_tot_coment, '#.##0,0')"/>%
						</div>
						<div style="float:left;text-align:left;padding-left:3px;">- Excelente</div>
					</div>
					<div>
						<div style="float:left;text-align:right;width:45px;">
							<xsl:value-of select="format-number( (100 * count($var_comentarios[avaliacao=4])) div $var_tot_coment, '#.##0,0')"/>%
						</div>
						<div style="float:left;text-align:left;padding-left:3px;">- Ótimo</div>
					</div>
					<div>
						<div style="float:left;text-align:right;width:45px;">
							<xsl:value-of select="format-number( (100 * count($var_comentarios[avaliacao=3])) div $var_tot_coment, '#.##0,0')"/>%
						</div>
						<div style="float:left;text-align:left;padding-left:3px;">- Bom</div>
					</div>
					<div>
						<div style="float:left;text-align:right;width:45px;">
							<xsl:value-of select="format-number( (100 * count($var_comentarios[avaliacao=2])) div $var_tot_coment, '#.##0,0')"/>%
						</div>
						<div style="float:left;text-align:left;padding-left:3px;">- Regular</div>
					</div>
					<div>
						<div style="float:left;text-align:right;width:45px;">
							<xsl:value-of select="format-number( (100 * count($var_comentarios[avaliacao=1])) div $var_tot_coment, '#.##0,0')"/>%
						</div>
						<div style="float:left;text-align:left;padding-left:3px;">- Ruim</div>
					</div>														
				</div>									
			</xsl:when>
			<xsl:otherwise>
				<div style="width:115px;">
				0,0% - Excelente<br/>
				0,0% - Ótimo<br/>														
				0,0% - Bom<br/>
				0,0% - Regular<br/>
				0,0% - Ruim
				</div>
			</xsl:otherwise>
		</xsl:choose>
	</div>
	
	<div id="comentarios" class="ResulPar" style="border:1px solid #EEEEEE; padding:5px; margin:10px 10px 0px 10px;">
	 	<a class="LinksLista" href="javascript:ctygNextPag('', 'login', 'Resp', false, onCarregadoLogin.bind(this, 'cmt|{$varcodigo}'))" id="linkPostar" title="Postar Comentário" style="">
			<xsl:if test="(string-length($varlogin_instituicao) > 0) and ($varlogado = 'False')">
				<xsl:attribute name="href"><xsl:value-of select="$varlogin_instituicao"/></xsl:attribute>
			</xsl:if>										
	 		<xsl:if test="$varlogado = 'True'">
	 			<xsl:attribute name="href">
	 				javascript:abrirFecharCamposComentario();		
	 			</xsl:attribute>	
	 		</xsl:if>
			<xsl:if test="count(records/record/obras/record) = 0">
		      	<xsl:attribute name="style">font-weight:bold;</xsl:attribute>
			</xsl:if>
			
			<img title="Comentários sobre a obra" src="{$dir_img}refPostarComentario.gif" align="absmiddle" class="LinksLista" style="border:0px" />
			<xsl:choose>
		      <xsl:when test="count(records/record/obras/record) = 0">
		      	<xsl:text> Seja o primeiro a postar</xsl:text>
		      </xsl:when>
		      <xsl:otherwise>
		      	<xsl:text> Postar Comentário</xsl:text>
		      </xsl:otherwise>
		    </xsl:choose>
		</a>
		<div style="display:none" id="camposComentario" align="center">
		  <form method="GET" name="comentar" id="comentar" onSubmit="postarComentario(); return false;">
			<font class="tdTabin">Assunto: </font>
			<input id="assunto" class="Edit" size="35" name="assunto" maxlength="100"/>
			<font class="tdTabin"> Avalie: </font>
			<select id="avaliacao" class="Select" name="avaliacao" style="visibility: visible; width:70px;">
		  		<option value="">---</option>
		  		<option value="5">Excelente</option>
		  		<option value="4">Ótimo</option>
		  		<option value="3">Bom</option>
		  		<option value="2">Regular</option>
		  		<option value="1">Ruim</option>
			</select>
			<br/>
			<textarea id="texto" class="TextArea" name="texto" rows="5" style="margin-top:4px;width:410px;"></textarea>
			<br/>
			<table cellpadding="3" cellspacing="0" border="0" widht="100%" align="center">
			  <tr><td>
		      	  <div class="bordaButton">
		          	<input type="button" value="Cancelar" class="button" onclick="abrirFecharCamposComentario()" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" />
		          </div>
			  </td><td>
			  	  <div class="bordaButton">
		          	<input type="reset" value="Limpar" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" onclick="$('assunto').focus();" />
		          </div>
			  </td><td>
			  	  <div class="bordaButton" style="width:120px">
		          	<input type="button" value="E-mail p/ Biblioteca" class="button" style="width:120px" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" onclick="postarComentario(1);" />
		          </div>
		  	  </td><td>
		      	  <div class="bordaButton">
		          	<input type="submit" value="Postar" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" />
		          </div>
			  </td></tr>
		  	</table>
		  </form>
		</div>
	</div>
	<xsl:if test="count(records/record/obras/record) != 0 ">
		<div id="RespComentario" style="margin:2px 8px 8px 8px;!width:100%;">
		 <table cellspacing="2" cellpadding="3" align="center" width="100%">
          <tr class="CabecResul">
            <td><!--INICIAO DA PAGINACAO//-->
              <table cellpadding="0" cellspacing="0" border="0" width="100%">
                <tr class="CabecResul">
                  <xsl:for-each select="records/record/geral/record">
                    <td width="60%" align="center"><xsl:value-of select="total_respostas"/> Comentário(s)</td>
                  </xsl:for-each>
                </tr>
              </table>
              <!--FINAL DA PAGINACAO//-->
            </td>
          </tr>
          <tr class="MioloResul">
            <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
                <tr class="TrResul">
                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                  	<xsl:for-each select="records/record/obras/record">
		              <!--
					  <tr align="left" class="ResulImpar">
		              	<xsl:if test="position() mod 2 = 0">
				  		  <xsl:attribute name="class">ResulPar</xsl:attribute>
				  		</xsl:if>
						
		                <td class="tdTabin" style="padding:4px; width:100%;">
		                	<xsl:if test="$varcod_matricula != cod_matricula">
		                		<xsl:attribute name="colspan">2</xsl:attribute>
		                	</xsl:if>
					  		<span class="Destaque" style="display:block;margin-bottom:8px;width:100%;"><xsl:value-of select="assunto"/> <font style="font-size:10px"> (<xsl:apply-templates select="avaliacao"/>)</font></span>
					  		<xsl:value-of select="texto"/>
		                </td>
						
						
						<label id="lblcmt{codigo}{position()}" class="Label">
							  		<xsl:value-of select="matricula"/>
									<div id="detlblcmt{codigo}{position()}" class="detalheDisp" nowrap="nowrap" style="display:none;">
										<xsl:value-of select="sigla_unidade" /> - <xsl:value-of select="nome" />
									</div>			
								</label>
						
						<xsl:if test="$varcod_matricula = cod_matricula">
						<td align="right" style="width: 30px;">
					  		<a href="javascript:void(0)" onclick="removeComentario({cod_comentario}, this)">
								<img src="{$dir_img}refExcluir.gif" border="0" hspace="3" title="Remover Comentário"/>
							</a>
		                </td>
						</xsl:if>
		              </tr>
					  
					  //-->
					  
					  
					  
					  
					  <tr align="left" class="ResulImpar">
		              	<xsl:if test="position() mod 2 = 0">
				  		  <xsl:attribute name="class">ResulPar</xsl:attribute>
				  		</xsl:if>

		                <td class="tdTabin" style="padding:4px;margin-bottom:8px;">
					  		<span class="Destaque"><xsl:value-of select="assunto"/> <font style="font-size:10px"> (<xsl:apply-templates select="avaliacao"/>)</font></span>
		                </td>
		                <td class="tdTabin">
		                	<xsl:if test="$varcod_matricula != cod_matricula">
		                		<xsl:attribute name="colspan">2</xsl:attribute>
		                	</xsl:if>
					  		<label id="lblcmt{codigo}{position()}" class="Label Destaque" style="float:right;">
						  		<xsl:value-of select="matricula"/>
								<div id="detlblcmt{codigo}{position()}" class="detalheDisp" nowrap="nowrap" style="display:none;width:170px;line-height:15px">
									<xsl:value-of select="sigla_unidade" /> - <xsl:value-of select="nome" />
								</div>			
							</label>
		                </td>						
						
						<xsl:if test="$varcod_matricula = cod_matricula">
						<td align="right" style="width: 30px;" rowspan="2">
							<div onclick="removeComentario({cod_comentario}, this)" style="width:25px; height:25px; background-repeat:no-repeat; background-image:url({$dir_img}refExcluir.gif); cursor:pointer;" title="Remover Comentário">
								<img src="{$dir_img}refTransparente.gif" border="0" hspace="3" title="Remover Comentário"/>
							</div>
					  		<!--<a href="javascript:void(0)" onclick="removeComentario({cod_comentario}, this)">
								<img src="{$dir_img}refExcluir.gif" border="0" hspace="3" title="Remover Comentário"/>
							</a>-->
		                </td>
						</xsl:if>
		              </tr>

					  <tr align="left" class="ResulImpar">
		              	<xsl:if test="position() mod 2 = 0">
				  		  <xsl:attribute name="class">ResulPar</xsl:attribute>
				  		</xsl:if>

		                <td class="tdTabin" colspan="2" style="padding:4px; width:100%;">
		                	<xsl:if test="$varcod_matricula != cod_matricula">
		                		<xsl:attribute name="colspan">3</xsl:attribute>
		                	</xsl:if>
					  		<xsl:value-of select="texto"/>
		                </td>
		              </tr>					  					  
                      </xsl:for-each>
                    </table></td>
                </tr>
              </table></td>
          </tr>
          <tr class="RodapeResul">
            <td style="height:5px"></td>
          </tr>
        </table>
	  </div>
	</xsl:if>

</xsl:template>
</xsl:stylesheet>

