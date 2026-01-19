<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
<xsl:include href="erro.xsl"/>
<xsl:decimal-format decimal-separator="," grouping-separator="."/>

  <xsl:template match="record" mode="fonte_campo">
  	<xsl:if test="titulo_fonte|fonte != ''">
	    <xsl:variable name="varalias" select="./parent::record/parent::obras/parent::record/geral/record/alias" />
  		<!-- Fonte -->
	    <tr align="left">
	      <td nowrap="nowrap" class="Boleto">Fonte:</td>
	      <td class="Boleto">
	      	<!--<xsl:choose>
	      	  <xsl:when test="tipo != 'ART'">
				<xsl:value-of select="titulo_fonte|fonte" /> 
			  </xsl:when>
	      	  <xsl:otherwise>-->
	      	  	<xsl:value-of select="titulo_fonte|fonte" />
				<xsl:if test="local != ''">, <xsl:apply-templates select="local"/>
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
				</xsl:if>.
			<!--</xsl:otherwise>
	      	</xsl:choose>-->
		  </td>
	    </tr>
	</xsl:if>
  </xsl:template>

<xsl:template match="/">

<xsl:variable name="varversao" select="records/record/geral/record/versao" />
<xsl:variable name="vardata" select="records/record/geral/record/data" />
	<xsl:choose>
      <xsl:when test="count(records/record/obras) = 0">
        <xsl:apply-templates select="records/record/geral/record/erro"/>
      </xsl:when>
      <xsl:otherwise>
        
            <table align="left" cellspacing="0" cellpadding="0" border="0" width="90%" style="margin:6px">
            <tr align="left">
              <td colspan="2" class="Boleto">===================================</td>
            </tr>            
            <tr align="left">
              <td colspan="2" class="Boleto">Biblioteca On-line</td>
            </tr>
            <tr align="left">
              <td colspan="2" class="Boleto">===================================</td>
            </tr>
            <tr align="left">
              <td colspan="2" class="Boleto">BNPortal<xsl:text> </xsl:text><xsl:value-of select="$varversao" /><xsl:text> </xsl:text><xsl:value-of select="$vardata" /></td>
            </tr>
            <tr align="left">
              <td colspan="2" class="Boleto">===================================</td>
            </tr>
            <tr align="left">
              <td colspan="2" class="Boleto">Localização da Obra</td>
            </tr>
            <tr align="left">
              <td colspan="2" class="Boleto">===================================</td>
            </tr>
            <xsl:for-each select="records/record/obras/record">
              <tr align="left">
                <td class="Boleto">Tipo:</td>
                <td class="Boleto"><xsl:value-of select="tipo"/></td>
              </tr>
			  <!-- codigo -->
  			  <tr align="left">
                <td class="Boleto">Código:</td>
                <td class="Boleto"><xsl:value-of select="codigo"/></td>
              </tr>    
			  <!-- autores -->     
			  <xsl:if test="count(autores/record) != 0">
              <tr align="left">
                 <td class="Boleto">Autor/Outros:</td>
                 <td class="Boleto">
                   	<xsl:for-each select="autores/record">
                   	  > <xsl:value-of select="nome"/><br />
                 	</xsl:for-each>
                 </td>
              </tr>
              </xsl:if>
			  <!-- Titulo -->     
              <tr align="left">
                 <td class="Boleto">Título:</td>
                 <td class="Boleto">
                    <xsl:if test="titulo_artigo != ''">
             		<xsl:value-of select="titulo_artigo"/><xsl:text> </xsl:text>
	              	</xsl:if> 
	              	<xsl:value-of select="titulo_inicio"/> 
	              	<xsl:if test="titulo_subtit != ''"><xsl:text>: </xsl:text><xsl:value-of select="titulo_subtit"/></xsl:if>
                 </td>
              </tr>
			  <!-- Fonte -->
			  <xsl:apply-templates select="." mode="fonte_campo"/>
			  <!-- Localizacao --> 
              <xsl:if test="count(disponibilidades/record) != 0">
              <tr align="left">
                 <td class="Boleto">Localização:</td>
                 <td class="Boleto">
                   	<xsl:for-each select="disponibilidades/record">
                   	  > <xsl:value-of select="sigla_unidade"/>
					  <xsl:if test="concat(classificacao,cutter,complemento) != ''">
					  	<xsl:text> (</xsl:text><xsl:value-of select="classificacao" />
					  	<xsl:if test="cutter != ''"><xsl:if test="classificacao!=''"><xsl:text> </xsl:text></xsl:if><xsl:value-of select="cutter" /></xsl:if>
	        			<xsl:if test="complemento != ''"><xsl:if test="concat(classificacao,cutter) != ''"><xsl:text> </xsl:text></xsl:if><xsl:value-of select="complemento" /></xsl:if><xsl:text>)</xsl:text>
	    			  </xsl:if>
                   	  <br />
                 	</xsl:for-each>
                 </td>
              </tr>
              </xsl:if>
            <tr align="left">
              <td colspan="2" class="Boleto">===================================</td>
            </tr>
			<tr align="left">
              <td colspan="2" class="Boleto">Sysbibli - Automação de Bibliotecas</td>
            </tr>            
			<tr align="left">
              <td colspan="2" class="Boleto">===================================</td>
            </tr>            
           </xsl:for-each>
         </table>
    </xsl:otherwise>
    </xsl:choose>  


</xsl:template>
</xsl:stylesheet>
