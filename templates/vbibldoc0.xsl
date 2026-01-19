<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
<xsl:include href="erro.xsl"/>
<xsl:include href="paginacao.xsl"/>
<xsl:decimal-format decimal-separator="," grouping-separator="."/>
  
<xsl:template match="/">

	<xsl:variable name="dir_img" select="records/record/geral/record/dir_img" />
	<xsl:variable name="dir_doc" select="records/record/geral/record/dir_doc" />
	<xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl" />
	<xsl:variable name="varalias" select="records/record/geral/record/alias" />
	<xsl:variable name="varlogado" select="records/record/geral/record/logado" />
	<xsl:variable name="varcount" select="count(records/record/obras/record)" />
	
	<!-- Novo modelo de paginacao.xsl //-->
	<xsl:variable name="paginacao">
		<xsl:call-template name="paginacao">
		    <xsl:with-param name="geral" select="records/record/geral/record"/>
		</xsl:call-template>
	</xsl:variable>
	<!-- Novo modelo de paginacao.xsl //-->
	
    <xsl:choose>
      <xsl:when test="count(records/record/obras/record) = 0">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>

		  <xsl:if test="count(records/record/obras/record) != 0 ">
			<div id="RespComentario" style="margin:8px;!width:100%;">
			 <table cellspacing="2" cellpadding="3" align="center" width="100%">
			  <tr class="CabecResul">
	            <td>
	              	<!-- Novo modelo de paginacao.xsl //-->
					<xsl:copy-of select="$paginacao" />
	              	<!-- Novo modelo de paginacao.xsl //-->		              
	            </td>
	          </tr>
	          <tr class="CabecResul">
	            <td><!--INICIAO DA PAGINACAO//-->
	              <table cellpadding="0" cellspacing="0" border="0" width="100%">
	                <tr class="CabecResul" style="font-weight: normal;">
	                  <td>
	                  	<table cellpadding="4" cellspacing="0" border="0" width="100%">
                          <tr style="font-weight:normal;" class="CabecResul">
                            <td width="100%"><b>Título: </b><xsl:value-of select="records/record/obras/record/titulo"/></td>
                          </tr>
                        </table>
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
	                  	<xsl:for-each select="records/record/obras/record">
	
						  <tr align="left" class="ResulImpar">
			              	<xsl:if test="position() mod 2 = 0">
					  		  <xsl:attribute name="class">ResulPar</xsl:attribute>
					  		</xsl:if>
	
			                <td class="tdTabin" style="padding:4px;margin-bottom:8px;">
			                	<a class="LinksLista" href="javascript:void(0)" onclick="windowOpen('{$dir_doc}{caminho}', 'Documentos')">
									<!-- Link -->
									<xsl:choose>
							  		<xsl:when test="(forma_acesso = 1) and ($varlogado = 'False')">
							  			<xsl:attribute name="onclick"><xsl:text>alert('Este é um arquivo restrito! \n\nPara poder visualizá-lo é necessário se logar no BNPortal!\n ');</xsl:text></xsl:attribute>	  			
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
						  		<xsl:value-of select="arquivo"/> (<xsl:apply-templates select="tamanho"/> KB) 
								</a>
			                </td>
			              </tr>
						
						    <xsl:if test="string-length(descricao) != 0">
							  <tr align="left" class="ResulImpar">
				              	<xsl:if test="position() mod 2 = 0">
						  		  <xsl:attribute name="class">ResulPar</xsl:attribute>
						  		</xsl:if>
				                <td class="tdTabin" style="padding:4px; width:100%;">
							  		<b>Descrição: </b><xsl:value-of select="descricao"/>
				                </td>
				              </tr>
							</xsl:if>				  					  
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
      </xsl:otherwise>
    </xsl:choose>

</xsl:template>
</xsl:stylesheet>

