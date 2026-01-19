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
        <form method="POST" name="consulta" id="consulta" onSubmit="montaExpressaoMec(); return false;">
        <table width="90%" cellpadding="0" cellspacing="0" border="0" align="center">
          <tr>
            <td>
                <input type="hidden" name="exp" />
                <table border="0" cellspacing="0" cellpadding="3" align="center">
                  <tr align="left">
                    <td align="right" class="td_tabin" width="25%"><label message="curso"></label>: </td>
                    <td><div id="optionCursos">
                        <xsl:element name="select">
					  	  <xsl:attribute name="class">Select</xsl:attribute>
					  	  <xsl:attribute name="id">cod_curso</xsl:attribute>
					  	  <xsl:element name="option">
					   	    <xsl:attribute name="value">0</xsl:attribute>
					        <xsl:attribute name="selected">selected</xsl:attribute>
							<xsl:attribute name="message">todos</xsl:attribute>
					   	  </xsl:element>
						  <!-- Lista das categorias dos usuarios na combobox -->
					   	  <xsl:for-each select="records/record/listas/record/cursos/record">
					   	  	<xsl:element name="option">
					   	  	  <xsl:attribute name="value"><xsl:value-of select="codigo" /></xsl:attribute>
					   	  	  <xsl:attribute name="id">cur_<xsl:value-of select="codigo" /></xsl:attribute>
					   	  	  <xsl:value-of select="descricao" />
					   	  	</xsl:element>
					   	  </xsl:for-each>    	  
						</xsl:element>
                      </div></td>
                  </tr>
				  <tr align="left">
                    <td align="right" class="td_tabin" width="25%"><label message="unidade"></label>: </td>
                    <td><div id="optionUnidades">
                    	<xsl:element name="select">
					  	  <xsl:attribute name="class">Select</xsl:attribute>
					  	  <xsl:attribute name="id">cod_unidade</xsl:attribute>
					      <xsl:element name="option">
							<xsl:attribute name="value"></xsl:attribute>
							<xsl:attribute name="selected">selected</xsl:attribute>
							<xsl:attribute name="message">todas</xsl:attribute>
						  </xsl:element>
					   	  <xsl:for-each select="records/record/listas/record/unidades/record">
					   	  	<xsl:element name="option">
					   	  	  <xsl:attribute name="value"><xsl:value-of select="cod_unidade" /></xsl:attribute>
					   	  	  <xsl:attribute name="id">uni_<xsl:value-of select="cod_unidade" /></xsl:attribute>
					   	  	  <xsl:value-of select="nome_unidade" />
					   	  	</xsl:element>
					   	  </xsl:for-each>    	  
						</xsl:element>    
                      </div></td>
                  </tr>
                  <tr align="left">
                    <td align="right" class="td_tabin"> <label message="periodo"></label>: </td>
                    <td><select name="periodo" id="periodo" class="Select">
                        <option value="" message="todos"></option>
                        <option value="1">1º</option>
                        <option value="2">2º</option>
                        <option value="3">3º</option>
                        <option value="4">4º</option>
                        <option value="5">5º</option>
                        <option value="6">6º</option>
                        <option value="7">7º</option>
                        <option value="8">8º</option>
                        <option value="9">9º</option>
                        <option value="10">10º</option>
                        <option value="11">11º</option>
                        <option value="12">12º</option>
                        <option value="13">13º</option>
                        <option value="14">14º</option>
                        <option value="15">15º</option>
                        <option value="16">16º</option>
                      </select>
                    </td>
                  </tr>
                  <tr align="left">
                    <td align="center" class="td_tabin" colspan="2"><table class="resul_tab" cellspacing="1">
                        <tr class="td_tabin">
                          <td><table cellspacing="2" cellpadding="3" align="center" width="305">
                              <tr class="CabecResul">
                                <td><table cellpadding="0" cellspacing="0" border="0" width="100%">
                                    <tr class="CabecResul">
                                      <td width="20%" align="left"><label message="tipos"></label>: </td>
                                    </tr>
                                  </table></td>
                              </tr>
                              <tr class="MioloResul">
                                <td><table cellpadding="3" cellspacing="0" border="0" width="100%">
                                    <tr class="TrResul">
                                      <td><table cellpadding="4" cellspacing="0" border="0" width="100%">
                                          <tr class="ResulImpar">
                                            <td><div id="optionTiposMateriais">
                                            <xsl:for-each select="records/record/listas/record/tipos/record">
											  <div style="float:left;width:40px;text-align:center;">                        
												<xsl:element name="input">
												  <xsl:attribute name="type">checkbox</xsl:attribute>
												  <xsl:attribute name="value"><xsl:value-of select="tipo" /></xsl:attribute>
												  <xsl:attribute name="name">tipo</xsl:attribute>
												  <xsl:attribute name="id">tiposMec<xsl:value-of select="position()"/></xsl:attribute>
												  <xsl:attribute name="class">Check</xsl:attribute>
												</xsl:element><br />
												<label class="Label" for="tiposMec{position()}">
													<xsl:value-of select="tipo" />
												</label>
											  </div>
											</xsl:for-each> 
											</div></td>
                                          </tr>
                                        </table></td>
                                    </tr>
                                  </table></td>
                              </tr>
                              <tr class="RodapeResul" align="left">
                                <td><input type="checkbox" name="selecionaTipos" id="selecionaTipos" class="Check" onclick="selecionaTodosTipos()" />
                                  <label class="Label" for="selecionaTipos" message="selecionarTodos"></label></td>
                              </tr>
                            </table></td>
                        </tr>
                      </table></td>
                  </tr>
                </table>
                <table cellpadding="3" cellspacing="0" border="0" align="center">
                  <tr>
                    <td colspan="3"><div class="textErro" id="textErro"></div><xsl:text> </xsl:text></td>
                  </tr>
                  <tr>
                    <td align="center" ><div class="bordaButton">
                        <input type="submit" value="Consultar" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" />
                      </div></td>
                    <td><xsl:text> </xsl:text> </td>
                    <td><div class="bordaButton">
                        <input type="button" value="Limpar" class="button" onclick="limpaTodosTipos()" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" />
                      </div></td>
                  </tr>
                </table>
              </td>
          </tr>
        </table>
        </form>
        <!-- Conteudo da pagina -->
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
</xsl:stylesheet>