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
   <xsl:variable name="varlogado" select="records/record/geral/record/logado" />
   <xsl:variable name="varlogin_instituicao" select="records/record/geral/record/login_instituicao" />

	<xsl:choose>
      <!-- Se ocorrer erro faça -->
      <xsl:when test="records/record/geral/record/erro != ''">
        <!--<xsl:apply-templates select="records/record/geral/record/erro"/>-->
		<input type="image" hspace="3" message="verificarReserva" border="0" src="{$dir_img}refReservar.gif" onclick="abrevolumes(this)" />
		<div class="listVolumes" style="display:none">
			<label message="reservaIndisponivel">Reserva Indisponível</label>
		</div>
      </xsl:when>
      <!-- Se não ocorrer erro faça -->
      <xsl:otherwise>
		<xsl:for-each select="records/record">
			<!-- Verifica informações quanto ao login -->
			<input type="hidden" id="action_return" value="">
				<xsl:if test="$varlogado = 'False'">
					<xsl:if test="count(obras/record) = 1">
						<xsl:attribute name="value">add|<xsl:value-of select="obras/record/codigo"/>|<xsl:value-of select="obras/record/volume"/></xsl:attribute>
						<xsl:if test="obras/record/cod_matricula != ''">
							<xsl:attribute name="value">rem|<xsl:value-of select="obras/record/cod_reserva"/></xsl:attribute>
						</xsl:if>
					</xsl:if>
					<xsl:if test="count(obras/record) > 1">
						<xsl:attribute name="value">list|<xsl:value-of select="obras/record/codigo"/></xsl:attribute>
					</xsl:if>
				</xsl:if>
			</input>
			<!-- Conteudo da pagina -->
			<input type="image" hspace="3" message="reservar" border="0" src="{$dir_img}refReservar.gif" onclick="abrevolumes(this)">
				<!-- Se tiver apenas um volume nao monta lista de volumes e cria o link de-->
				<xsl:if test="count(obras/record) = 1">
					<xsl:attribute name="onclick">ctygNextPag( '?acao=solicitacao_adiciona&amp;cod_acervo=<xsl:value-of select="obras/record/codigo"/>&amp;volume=<xsl:value-of select="obras/record/volume"/>&amp;alias=<xsl:value-of select="$varalias"/>', 'solicitacao', 'Resp', true, onCarregadoSolicitacao)</xsl:attribute>
				</xsl:if>
				<!-- Se o usuário logado reservou algum volume --> 
				<xsl:if test="obras/record/cod_matricula != ''">
					<xsl:attribute name="src"><xsl:value-of select="$dir_img"/>refCancelarReserva.gif</xsl:attribute>
					<xsl:attribute name="message">cancelarReserva</xsl:attribute>
					<xsl:if test="count(obras/record) = 1">
						<xsl:attribute name="onclick">if(confirm(message.msg40))ctygNextPag( '?acao=reserva_cancela&amp;cod_reserva=<xsl:value-of select="obras/record/cod_reserva"/>&amp;alias=<xsl:value-of select="$varalias"/>', 'vbiblusu1', 'Resp')</xsl:attribute>
					</xsl:if>
				</xsl:if>
				<!-- Se usuario estiver logado redireciona para a tela de login -->
				<xsl:if test="$varlogado = 'False'">
					<xsl:choose>
						<xsl:when test="(string-length($varlogin_instituicao) > 0)">
							<xsl:choose>
							  <xsl:when test="contains($varlogin_instituicao, '?')">
								<xsl:attribute name="onclick">parent.location.href = '<xsl:value-of select ="$varlogin_instituicao"/>&amp;page='+Base64.encode(getParamsConsulta()+'&amp;action_return='+$('action_return').value)</xsl:attribute>
							  </xsl:when>
							  <xsl:otherwise>
								<xsl:attribute name="onclick">parent.location.href = '<xsl:value-of select ="$varlogin_instituicao"/>?page='+Base64.encode(getParamsConsulta()+'&amp;action_return='+$('action_return').value)</xsl:attribute>
							  </xsl:otherwise>
							</xsl:choose>
						</xsl:when>
						<xsl:otherwise>
							<xsl:attribute name="onclick">ctygNextPag('', 'login', 'Resp', false, onCarregadoLogin.bind(this, $('action_return').value))</xsl:attribute>
						</xsl:otherwise>										
					</xsl:choose>
				</xsl:if>
			</input>
			<!-- Lista de Volumes -->
			<xsl:if test="count(obras/record) > 1">
				<div class="listVolumes" style="display:none">
					<xsl:for-each select="obras/record">
					  <!-- Cria variavel de checagem se esta reservado -->
					  <xsl:variable name="varEstaReservado" select="cod_matricula != ''"/>
					  <!-- Link da reserva ou cancelar reserva -->
					  <a href="javascript:void(0);" class="LinksLista" onclick="ctygNextPag( '?acao=solicitacao_adiciona&amp;cod_acervo={codigo}&amp;volume={volume}&amp;alias={$varalias}', 'solicitacao', 'Resp', true, onCarregadoSolicitacao)" >
					  	<xsl:if test="$varEstaReservado">
				  			<xsl:attribute name="onclick">ctygNextPag( '?acao=reserva_cancela&amp;cod_reserva=<xsl:value-of select="cod_reserva"/>&amp;alias=<xsl:value-of select="$varalias"/>', 'vbiblusu1', 'Resp');</xsl:attribute>
				  		</xsl:if>
						<!-- Imagem da lista de volumes -->
						<span message="reservar">
							<xsl:if test="$varEstaReservado">
								<xsl:attribute name="message">cancelarReserva</xsl:attribute>
					  		</xsl:if> 
						  	<img src="{$dir_img}refReservarPeq.gif" align="absmiddle" style="border:0px; margin-right:2px;">
						  		<xsl:if test="$varEstaReservado">
						  			<xsl:attribute name="src"><xsl:value-of select="$dir_img"/>refCancelarReservaPeq.gif</xsl:attribute>
						  		</xsl:if>
						  	</img>
						</span>
						<!-- Descrição do volume -->
						<xsl:value-of select="descricao" /><xsl:text> </xsl:text>
					  </a><br />
					</xsl:for-each>
				</div>
			</xsl:if>
			<!-- Lista de Volumes -->
		</xsl:for-each>		
		<!-- Conteudo da pagina -->
		
	  </xsl:otherwise>
	</xsl:choose> 
       
  </xsl:template>
</xsl:stylesheet>
