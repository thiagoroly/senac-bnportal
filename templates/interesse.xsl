<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" >
  <xsl:include href="erro.xsl"/>
  <xsl:decimal-format decimal-separator="," grouping-separator="."/>
  <xsl:template match="/">
    
    <xsl:variable name="varalias" select="dados/geral/alias" />
    
    <xsl:choose>
      <!-- Se ocorrer erro faça -->
      <xsl:when test="dados/geral/erro != ''">
        <xsl:apply-templates select="dados/geral/erro"/>
      </xsl:when>
      <!-- Se não ocorrer erro faça -->
      <xsl:otherwise>
		
		<!-- Conteudo da pagina -->
		
		<table style="width: 90%" align="center" >
	      <tbody>
	        <tr>
	          <td align="left" valign="top">
			
				<div id="usuario_lista_interesse" align="center">
				<br />
				  <table cellspacing="2" cellpadding="3" align="center" width="100%">
                              <tr class="CabecResul">
                                <td><table width="100%" cellspacing="0" cellpadding="0" border="0">
                					<tbody><tr><td width="100%" align="left"/></tr></tbody></table>
                				</td>
                              </tr>
                              <tr class="MioloResul">
                                <td><div class="list_drop" align="left">
					<ul class="ajax_list">
						<li class="list_iten">
							<span class="LinksLista">Carregando...</span>
	 					</li>										
					</ul>
				</div></td>
                              </tr>
                              <tr class="RodapeResul" align="left">
                                <td><table width="100%" cellspacing="0" cellpadding="0" border="0">
                					<tbody><tr><td width="100%" align="left"/></tr></tbody></table></td>
                              </tr>
                    </table>
                    <br />
				</div>
					
				<fieldset style="border:0px;" class="tdTabin">
				  Arraste os termos abaixo que deseja incluir em sua área de interesses na caixa acima:
				  <br />
				</fieldset>
	
				<div id="lista_interesse" align="center">
				<br />
				 <table cellspacing="2" cellpadding="3" align="center" width="100%">
                              <tr class="CabecResul">
                                <td><table width="100%" cellspacing="0" cellpadding="0" border="0">
                					<tbody><tr><td width="100%" align="left"/></tr></tbody></table></td>
                              </tr>
                              <tr class="MioloResul">
                                <td><div class="list_drop" align="left">
					<ul class="ajax_list">
						<li class="list_iten">
							<span class="LinksLista">Carregando...</span>
	 					</li>										
					</ul>
				</div></td>
                              </tr>
                              <tr class="RodapeResul" align="left">
                                <td><table width="100%" cellspacing="0" cellpadding="0" border="0">
                					<tbody><tr><td width="100%" align="left"/></tr></tbody></table></td>
                              </tr>
                    </table>
                    <br />	
				</div>
			  </td>
			</tr>
		  </tbody>
		</table>
		
		<!-- Conteudo da pagina -->
		
	  </xsl:otherwise>
	</xsl:choose>

  </xsl:template>
</xsl:stylesheet>
