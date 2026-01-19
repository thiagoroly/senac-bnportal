<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
<xsl:include href="erro.xsl"/>
<xsl:include href="paginacao.xsl"/>
<xsl:decimal-format decimal-separator="," grouping-separator="."/>
  
  <!-- Links 
  <xsl:template match="links">
	<xsl:text> </xsl:text>
    <xsl:variable name="tot_lnk" select="count(record)"/>
   	<xsl:for-each select="record">
   	  <a class="LinksLista" target="_blank" href="{url}">
   	  	<img class="LinksLista" style="margin-right:3px;" border="0" align="absmiddle" src="{$dir_img}refLink.gif" alt="{descricao}" title="{descricao}"/>
	    <xsl:value-of select="url"/>
	  </a>
   	  <xsl:if test="position() != $tot_lnk">;<xsl:text> </xsl:text></xsl:if><xsl:if test="position() = $tot_lnk">.</xsl:if>
   	</xsl:for-each>
  </xsl:template> -->
  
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
                            <td width="100%"><b><label message="titulo"></label>: </b><xsl:value-of select="records/record/obras/record/titulo"/></td>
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
			                	<a class="LinksLista" target="_blank" href="{url}">
							   	  <img class="LinksLista" style="margin-right:3px;" border="0" align="absmiddle" src="{$dir_img}refLink.gif"/>
								  <xsl:value-of select="substring(url, 1, 40)"/>
								  <xsl:if test="string-length(url) &gt; 40"><xsl:text>...</xsl:text></xsl:if>								  
								</a>
			                </td>
			              </tr>
						
						    <xsl:if test="string-length(descricao) != 0">
							  <tr align="left" class="ResulImpar">
				              	<xsl:if test="position() mod 2 = 0">
						  		  <xsl:attribute name="class">ResulPar</xsl:attribute>
						  		</xsl:if>
				                <td class="tdTabin" style="padding:4px; width:100%;">
							  		<b><label message="descricao"></label>: </b><xsl:value-of select="descricao"/>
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

