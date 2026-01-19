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
  
  <xsl:variable name="varalias" select="records/record/geral/record/alias" />
  
  <xsl:choose>
	<xsl:when test="count(records/record/obras) = 0">
	  <span class="td_tabin"><xsl:value-of select="records/record/geral/record/erro"/></span>
    </xsl:when>
    <xsl:otherwise>
		
		<table cellpadding="0" cellspacing="0" border="0" width="100%" align="left">
		 	<tr align="left">
			  <td>
					  	
				<xsl:for-each select="records/record/obras/record/group">
					
					<!-- Lista das unidades -->
					<xsl:for-each select="record[position()=1]">
												
						<xsl:variable name="codigo">
						  <xsl:choose>
							<xsl:when test="not(cod_fonte)"><xsl:value-of select="codigo"/></xsl:when>
							<xsl:otherwise><xsl:value-of select="cod_fonte"/></xsl:otherwise>
						  </xsl:choose>
						</xsl:variable>
						<input type="image" src="{$dir_img}pastaFechada.gif" id="img{codigo}{sequencial}" border="0" onclick="carregaDisponibilidade({$codigo}, '{cod_unidade}', '{$varalias}', 'sub{codigo}{sequencial}');"/>
						<label for="img{codigo}{sequencial}" id="lbl{codigo}{sequencial}" class="Label">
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
							<img src="{$dir_img}loading2.gif" id="loadlbl{codigo}{sequencial}" style="display:none" border="0"/>
							<div id="detlbl{codigo}{sequencial}" class="detalheDisp" nowrap="nowrap" style="display:none">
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
								<b>Endere�o:</b><xsl:text> </xsl:text><xsl:value-of select="endereco" /><br/>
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
						
						<!-- Lista das disponibilidades por unidade -->
						<div id="sub{codigo}{sequencial}" style="margin-bottom:7px;">
							
							<table cellspacing="2" cellpadding="3" align="center" width="100%">
			                    <tr class="MioloResul">
			                        <td>
			                            <table cellpadding="3" cellspacing="0" border="0" width="100%">
			                                <tr class="CabecResul" height="20" align="left">
			                                    <td>
			                                        <table cellpadding="4" cellspacing="0" border="0" width="100%">
			                                            <tr class="CabecResul">
			                                                <td width="20%">Volume</td>
			                                                <td width="20%">Tot. Exemp.</td>
			                                                <td width="20%">Disp. Emprest.</td>
			                                                <td width="20%">Disp. Consulta</td>
			                                                <td width="20%">Qtd. Reservas</td>
			                                            </tr>
			                                        </table>
			                                    </td>
			                                </tr>
			                                <tr class="TrResul">
			                                    <td>
			                                        <table cellpadding="4" cellspacing="0" border="0" width="100%">
			                                            <xsl:for-each select="./parent::group/record">
			                                                <tr class="ResulImpar">
			                                                    <xsl:if test="position() mod 2 = 0">
			                                                        <xsl:attribute name="class">ResulPar</xsl:attribute>
			                                                    </xsl:if>
			                                                    <td width="20%"><xsl:value-of select="volume"/></td>
			                                                    <td width="20%"><xsl:value-of select="format-number(total, '#.###')"/></td>
			                                                    <td width="20%"><xsl:value-of select="format-number(dispo_empresta, '#.###')"/></td>
			                                                    <td width="20%"><xsl:value-of select="format-number(dispo_consulta, '#.###')"/></td>
			                                                    <td width="20%"><xsl:value-of select="format-number(reservas, '#.###')"/></td>
			                                                </tr>
														</xsl:for-each>				                                            
			                                        </table>
			                                    </td>
			                                </tr>
			                            </table>
			                        </td>
			                    </tr>
			                </table>
							
						</div>
						
					</xsl:for-each>
										
			  	</xsl:for-each>
		
			  </td>
			</tr>
		  </table>
    </xsl:otherwise>
  </xsl:choose>
  
  
  </xsl:template>
  </xsl:stylesheet>