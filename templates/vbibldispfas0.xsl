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
	<xsl:variable name="varcod_unidade" select="records/record/geral/record/cod_unidade" />
  
  <xsl:choose>
      <xsl:when test="count(records/record/obras) = 0">
		<xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>
  		<table cellspacing="2" cellpadding="3" align="left" width="40%">
  		  <tr class="MioloResul">
            <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
                <tr class="CabecResul" height="20" align="left">
                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                      <tr class="CabecResul">
                        <td><label message="unidade"></label></td>
						<td align="center" style="width:40px"><label message="qtd"></label></td>
                      </tr>
                    </table></td>
                </tr>
                <tr class="TrResul">
                  <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
					<xsl:if test="count(records/record/obras/record/group[not(@cod_unidade) or @cod_unidade = $varcod_unidade]) = 0">
						<tr>
							<td>
								Nenhum Fascículo Existente!
							</td>
						</tr>
					</xsl:if>
					      <xsl:for-each select="records/record/obras/record/group[not(@cod_unidade) or @cod_unidade = $varcod_unidade]">
							   <xsl:variable name="seqobra" select="position()" />
							   <tr class="ResulImpar">
								<xsl:if test="position() mod 2 = 0">
								  <xsl:attribute name="class">ResulPar</xsl:attribute>
								</xsl:if>
								<td>
								  <!--<a class="LinksLista" href="javascript:abreFechaPasta({record/codigo}{$seqobra})"> <img src="{$dir_img}pastaFechada.gif" id="img{record/codigo}{$seqobra}" border="0" /> </a><xsl:text> </xsl:text>-->
								  <input type="image" id="img{record/codigo}{$seqobra}" border="0" title="Listar Setores" src="{$dir_img}pastaFechada.gif" onClick="abreFechaPasta({record/codigo}{$seqobra})"/>
								  <xsl:text> </xsl:text>
								  <label for="img{record/codigo}{$seqobra}" class="Label"><xsl:value-of select="record/nome_unidade" /></label>
								</td>
								<td align="center" style="width:40px"><xsl:value-of select="format-number(sum(record/total), '#.###')" /></td>
							   </tr>
							   
							   <tr class="ResulImpar">
								<xsl:if test="position() mod 2 = 0">
								  <xsl:attribute name="class">ResulPar</xsl:attribute>
								</xsl:if>
								<td colspan="2" style="padding:0px;">
								  <div id="sub{record/codigo}{$seqobra}" style="display:none;margin-bottom:4px;">
									<table cellspacing="0" cellpadding="0" border="0" width="100%">
									  <tr class="ResulImpar">
										<xsl:if test="$seqobra mod 2 = 0">
										  <xsl:attribute name="class">ResulPar</xsl:attribute>
										</xsl:if>
										<td rowspan="{count(record)+1}" valign="top" align="right" nowrap="nowrap" class="tdTabin" style="width:80px;text-align:right;">
											<label message="setores"></label>:
										</td>
									  </tr>
									  <xsl:for-each select="record">
										<tr class="ResulImpar">
										  <xsl:if test="$seqobra mod 2 = 0">
											<xsl:attribute name="class">ResulPar</xsl:attribute>
										  </xsl:if>
										  <td><xsl:text> </xsl:text><img src="{$dir_img}setImg.gif" style="margin: 1px 5px 2px 5px;"/><xsl:value-of select="nome_setor"/></td>
										</tr>
									  </xsl:for-each>
									</table>
								  </div>
								</td>
							   </tr>
						  </xsl:for-each>
					  </table>
				  </td>
				</tr>
			</table>
		  </td>
		  </tr>  		 
		  </table>
		</xsl:otherwise>
	</xsl:choose>
  
  </xsl:template>
</xsl:stylesheet>