<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="html" version="1.0" encoding="iso-8859-1" indent="yes"/>
    <xsl:include href="erro.xsl"/>
    <xsl:decimal-format decimal-separator="," grouping-separator="."/>
	
	<!--
		Login
	-->
    <xsl:template name="login">
        <xsl:param name="records"/>
        
		<xsl:variable name="geral" select="$records/geral/record"/>
        <xsl:variable name="dir_img" select="$geral/dir_img"/>
        
        <table border="0" cellpadding="0" cellspacing="0" width="240">
            <tr>
                <td background="{$dir_img}bgBorderTopLogin.gif" height="20"></td>
            </tr>
            <tr>
                <td background="{$dir_img}bgBorderCantoLogin.gif"><xsl:text></xsl:text></td>
            </tr>
            <tr>
                <td background="{$dir_img}bgBorderCantoLogin.gif">
                    <form action="config" method="post" onsubmit="return validarLogin();">
                        <table border="0" cellpadding="3" cellspacing="0" width="100%">
                        	<tr>
                                <td class="tdLogin" width="70">
                                    <xsl:text>Grupo: </xsl:text>
                                </td>
                                <td align="left">
                                    <select class="Select" id="alias" name="alias" style="width:130px">
										<xsl:for-each select="$records/listas/record">
											<option><xsl:value-of select="nome"/></option>
										</xsl:for-each>
                                    </select>
                                </td>
                            </tr>
                            <tr>
                                <td class="tdLogin" width="70">
                                    <xsl:text>Usuário: </xsl:text>
                                </td>
                                <td align="left">
                                    <input id="usuario" name="usuario" class="Edit2" type="text"/>
                                </td>
                            </tr>
                            <tr>
                                <td class="tdLogin"><xsl:text>Senha: </xsl:text></td>
                                <td align="left">
                                    <input id="senha" name="senha" value="" class="Edit2" type="password"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                </td>
                                <td align="left">
                                    <div class="bordaButton">
                                        <input type="submit" value="Login" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'"/>
                                    </div>
                                </td>
                            </tr>
                        </table>
					</form>
                </td>
            </tr>
            <tr>
                <td align="center" background="{$dir_img}bgBorderCantoLogin.gif">
                    <br/>
                    <div class="textErro" id="textErro">
                        <xsl:value-of select="$geral/erro"/>
                    </div>
                </td>
            </tr>
            <tr>
                <td background="{$dir_img}bgBorderBaixoLogin.gif" height="10">
                </td>
            </tr>
            
        </table>
		<script>
			window.onload = function () {
				document.getElementById('usuario').focus();
			}
			function validarLogin() {
				var alias = document.getElementById('alias');
				if (alias.value.trim() == '') {
					alert('O campo "Grupo" é obrigatório!');
					alias.focus();
					return false;
				}
				var usuario = document.getElementById('usuario');
				if (usuario.value.trim() == '') {
					alert('O campo "Usuário" é obrigatório!');
					usuario.focus();
					return false;
				}
				var senha = document.getElementById('senha');
				if (senha.value.trim() == '') {
					alert('O campo "Senha" é obrigatório!');
					senha.focus();
					return false;
				}
			}
		</script>
        <br/>
    </xsl:template>
	
	<!--
		Configurações
	-->
    <xsl:template name="config">
        <xsl:param name="records"/>
        
		<xsl:variable name="geral" select="$records/geral/record"/>
        <xsl:variable name="dir_img" select="$geral/dir_img"/>		
        
		<form action="config" method="post" onsubmit="return validarConfig( this );">
			<input type="hidden" name="acao" value="salvar_config"/>
			<xsl:for-each select="$records/configs/record">
		        <table border="0" cellpadding="0" cellspacing="0" width="100%">
		        	<!--
						Usuario e Senha
					-->
		            <tr >
		                <td class="tdConfigL">
		                	<span class="label">Administrador:</span>
							<br/>
							<span class="descricao">(Usuário e senha do administrador)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="2" cellspacing="0" width="100%">
								<tr>
									<td class="tdDetConfigL">Grupo (sessão):</td>
									<td><input type="text" id="alias" name="alias" readonly="readonly" style="background: #edeff2" class="Edit2" value="{alias}"/></td>
								</tr>
								<tr>
									<td class="tdDetConfigL">Usuário:</td>
									<td><input type="text" id="config_usuario" name="config_usuario" class="Edit2" value="{config_usuario}"/></td>
								</tr>
								<tr>
									<td class="tdDetConfigL">Senha:</td>
									<td><input type="password" id="config_senha" name="config_senha" class="Edit2" value="{config_senha}"/></td>
								</tr>
							</table>
						</td>
		            </tr>
		        	<!--
						Banco de Dados
					-->
		            <tr >
		                <td class="tdConfigL">
		                	<span class="label">Banco de Dados:</span>
							<br/>
							<span class="descricao">(Preecha as configurações do banco de dados na qual o SysPortal vai acessar)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="2" cellspacing="0" width="100%">
								<tr>
									<td>SGBD:</td>
									<td>
										<select id="servidor_tipo" name="servidor_tipo" class="Select" style="width: 130px" onChange="chageServidorTipo(this)" onKeyUp="chageServidorTipo(this)">
											<option value="1">
												<xsl:if test="servidor_tipo = 1">
													<xsl:attribute name="selected">selected</xsl:attribute>
												</xsl:if>
												Oracle
											</option>
											<option value="6">
												<xsl:if test="servidor_tipo = 6">
													<xsl:attribute name="selected">selected</xsl:attribute>
												</xsl:if>
												SQL Server
											</option>
										</select>
									</td>
								</tr>
								<tr>
									<td class="tdDetConfigL">Database:</td>
									<td><input type="text" id="servidor_database" name="servidor_database" class="Edit2" value="{servidor_database}"/> <span id="labelBD"></span></td>
								</tr>
								<tr>
									<td class="tdDetConfigL">Usuário:</td>
									<td><input type="text" id="servidor_usuario" name="servidor_usuario" class="Edit2" value="{servidor_usuario}"/></td>
								</tr>
								<tr>
									<td class="tdDetConfigL">Senha:</td>
									<td><input type="password" id="servidor_senha" name="servidor_senha" class="Edit2" value="{servidor_senha}"/></td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
					 	Diretorios Fisicos
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Diretórios Físicos:</span>
							<br/>
							<span class="descricao">(Preencha os caminhos físicos para cada tipo de arquivo)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="2" cellspacing="0" width="100%">
								<tr>
									<td class="tdDetConfigL">Temporário:</td>
									<td><input type="text" id="fisico_temp" name="fisico_temp" class="Edit" value="{fisico_temp}"/></td>
								</tr>
								<tr>
									<td class="tdDetConfigL">Upload:</td>
									<td><input type="text" id="fisico_doc" name="fisico_doc" class="Edit" value="{fisico_doc}"/></td>
								</tr>
								<tr>
									<td class="tdDetConfigL">Templates:</td>
									<td><input type="text" id="fisico_templates" name="fisico_templates" class="Edit" value="{fisico_templates}"/></td>
								</tr>
								<tr>
									<td class="tdDetConfigL">Log's:</td>
									<td><input type="text" id="fisico_logs" name="fisico_logs" class="Edit" value="{fisico_logs}"/></td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						Diretórios Logicos
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Diretórios Lógicos:</span>
							<br/>
							<span class="descricao">(Normalmente este caminho é o diretório físico retirando-se o diretório wwwroot 
							e colocando-se sempre como separador "/" barra)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="2" cellspacing="0" width="100%">
								<tr>
									<td class="tdDetConfigL">Temporário:</td>
									<td><input type="text" id="logico_temp" name="logico_temp" class="Edit" value="{logico_temp}"/></td>
								</tr>
								<tr>
									<td class="tdDetConfigL">Upload:</td>
									<td><input type="text" id="logico_doc" name="logico_doc" class="Edit" value="{logico_doc}"/></td>
								</tr>
								<tr>
									<td class="tdDetConfigL">Templates:</td>
									<td><input type="text" id="logico_templates" name="logico_templates" class="Edit" value="{logico_templates}"/></td>
								</tr>
								<tr>
									<td class="tdDetConfigL">Imagens:</td>
									<td><input type="text" id="logico_imagens" name="logico_imagens" class="Edit" value="{logico_imagens}"/></td>
								</tr>
								<tr>
									<td class="tdDetConfigL">JavaScript:</td>
									<td><input type="text" id="logico_js" name="logico_js" class="Edit" value="{logico_js}"/></td>
								</tr>
								<tr>
									<td class="tdDetConfigL">CSS:</td>
									<td><input type="text" id="logico_estilos" name="logico_estilos" class="Edit" value="{logico_estilos}"/></td>
								</tr>
							</table>
					  		<table border="0" cellpadding="2" cellspacing="0" width="70%" align="left" style="border: 1px dashed #6983B8; background-color: #F9FBFF; padding: 5px; margin: 5px">
								<tr>
									<td colspan="2"><b>Exemplo:</b></td>
								</tr>
								<tr>
									<td style="width:23%" nowrap="nowrap"><b>Diretório wwwroot:</b></td>
									<td>C:\inetpub\wwwroot\</td>
								</tr>
								<tr>
									<td nowrap="nowrap"><b>Diretório upload:</b></td>
									<td>C:\inetpub\wwwroot\bnportal\templates\</td>
								</tr>
								<tr>
									<td nowrap="nowrap"><b>Diretório lógico:</b></td>
									<td>/bnportal/templates/</td>
								</tr>
							</table>								
						</td>
		            </tr>
					<!--
						ZIP
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">ZIP Response:</span>
							<br/>
							<span class="descricao">(Otimiza as respostas do BNPortal)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="1%">
										<input type="radio" id="zip1" name="zip" value="1">
											<xsl:if test="zip = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="zip1" class="LabelB"><b>Habilita</b></label></td>
								</tr>
								<tr>
									<td>
										<input type="radio" id="zip2" name="zip" value="0">
											<xsl:if test="zip = 0"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="zip2" class="LabelB"><b>Desabilita</b></label> (Default)</td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						Expressão Default
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Expressão Default:</span>
							<br/>
							<span class="descricao">(Expressao default de busca para a consulta)</span>
		                </td>
						<td class="tdConfigR">
							<input type="text" id="exp_default" name="exp_default" class="Edit" value="{exp_default}"/> <span style="margin-left:4px;"><b>Exemplo:</b> (BC/UNIDADE)*</span>
						</td>
		            </tr>
					<!--
						Grava Expressão de Busca
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Expressão de Busca:</span>
							<br/>
							<span class="descricao">(Responsável por popular a lista de expressões mais consultadas)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="1%">
										<input type="radio" id="gec1" name="grava_exp_consulta" value="1">
											<xsl:if test="grava_exp_consulta = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="gec1" class="LabelB"><b>Permite gravar expressão da consulta</b></label></td>
								</tr>
								<tr>
									<td>
										<input type="radio" id="gec2" name="grava_exp_consulta" value="0">
											<xsl:if test="grava_exp_consulta = 0"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="gec2" class="LabelB"><b>Não permite gravar expressão da consulta</b></label> (Default)</td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						Auto Cadastro AD
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Active Directory (AD):</span>
							<br/>
							<span class="descricao">(Pertinente para os cliente que usam autenticação via AD)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="1%">
										<input type="radio" id="caa1" name="cadastro_auto_ad" value="1">
											<xsl:if test="cadastro_auto_ad = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="caa1" class="LabelB"><b>Permite cadastro automático do usuário</b></label> (Default)</td>
								</tr>
								<tr>
									<td>
										<input type="radio" id="caa2" name="cadastro_auto_ad" value="0">
											<xsl:if test="cadastro_auto_ad = 0"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="caa2" class="LabelB"><b>Não permite cadastro automático do usuário</b></label></td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						Login Requerido
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Login Requerido:</span>
							<br/>
							<span class="descricao">(Se está opção estiver habilitada, só conseguirá mexer no BNPortal autenticado)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="1%">
										<input type="radio" id="lrq1" name="login_requerido" value="1">
											<xsl:if test="login_requerido = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="lrq1" class="LabelB"><b>Habilita</b></label></td>
								</tr>
								<tr>
									<td>
										<input type="radio" id="lrq2" name="login_requerido" value="0">
											<xsl:if test="login_requerido = 0"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="lrq2" class="LabelB"><b>Desabilita</b></label> (Default)</td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						Paginação
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Paginação:</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="2" cellspacing="0" width="100%">
								<tr>
									<td>Listar <input type="text" id="pagina_qta" name="pagina_qta" class="Edit" style="width:25px" value="{pagina_qta}"/> registro(s) por página. Default: 20 registro por página
									</td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						Novas Aquisições
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Novas Aquisições:</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="2" cellspacing="0" width="100%">
								<tr>
									<td>Listar as novas aquisições dos últimos <input type="text" id="novas_dias" name="novas_dias" class="Edit" style="width:25px" value="{novas_dias}"/> dia(s). Default: 30 dias
									</td>
								</tr>
								<tr>
									<td>
										Listar no máximo <input type="text" id="novas_qta" name="novas_qta" class="Edit" style="width:25px" value="{novas_qta}"/> nova(s) aquisição(ões). Default: 20 registros
									</td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						Identificador
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Identificador:</span>
							<br/>
							<span class="descricao">(Tipo de identificador da pessoa para a autenticação)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="1%">
										<input type="radio" id="tip1" name="tipo_id_pessoa" value="0">
											<xsl:if test="tipo_id_pessoa = 0"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="tip1" class="LabelB"><b>Matrícula</b></label> (Default)</td>
								</tr>
								<tr>
									<td>
										<input type="radio" id="tip2" name="tipo_id_pessoa" value="1">
											<xsl:if test="tipo_id_pessoa = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="tip2" class="LabelB"><b>Código da Matrícula</b></label></td>
								</tr>
								<tr>
									<td>
										<input type="radio" id="tip3" name="tipo_id_pessoa" value="2">
											<xsl:if test="tipo_id_pessoa = 2"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="tip3" class="LabelB"><b>Código Único</b></label></td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						Modo de Autenticação
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Cookie:</span>
							<br/>
							<span class="descricao">(Este parâmetro habilita ou desabilita o uso de cookie para efetuar a autenticação)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="1%">
										<input type="radio" id="cook1" name="cookies" value="1">
											<xsl:if test="cookies = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="cook1" class="LabelB"><b>Habilita</b></label> (Default)</td>
								</tr>
								<tr>
									<td valign="top">
										<input type="radio" id="cook2" name="cookies" value="0">
											<xsl:if test="cookies = 0"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="cook2" class="LabelB"><b>Desabilita</b> - Obrigatório o uso do parâmtro "id_pessoa" via POST ou GET com o seu identificador.</label></td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						Clusters
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Refinar Consulta (Cluster):</span>
							<br/>
							<span class="descricao">(Mecanismo para refinar o resultado da busca)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="1%">
										<input type="radio" id="rebu1" name="refinar_busca" value="1">
											<xsl:if test="refinar_busca = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="rebu1" class="LabelB"><b>Habilita</b></label> (Default)</td>
								</tr>
								<tr>
									<td valign="top">
										<input type="radio" id="rebu2" name="refinar_busca" value="0">
											<xsl:if test="refinar_busca = 0"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="rebu2" class="LabelB"><b>Desabilita</b></label></td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						Filtro no Resultado de Busca
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Filtro no Resultado de Busca:</span>
							<br/>
							<span class="descricao">(Filtro na mesma tela do resultado de busca)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="1%">
										<input type="radio" id="bure1" name="busca_no_resultado" value="1">
											<xsl:if test="busca_no_resultado = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="bure1" class="LabelB"><b>Habilita</b></label> (Default)</td>
								</tr>
								<tr>
									<td valign="top">
										<input type="radio" id="bure2" name="busca_no_resultado" value="0">
											<xsl:if test="busca_no_resultado = 0"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="bure2" class="LabelB"><b>Desabilita</b></label></td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						Busca Avançada
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Busca Avançada:</span>
							<br/>
							<span class="descricao">(Este parâmetro habilita ou desabilita o uso de cookie para efetuar a autenticação)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="1%">
										<input type="radio" id="buav1" name="busca_avancada" value="1">
											<xsl:if test="busca_avancada = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="buav1" class="LabelB"><b>Habilita</b></label></td>
								</tr>
								<tr>
									<td valign="top">
										<input type="radio" id="buav2" name="busca_avancada" value="0">
											<xsl:if test="busca_avancada = 0"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="buav2" class="LabelB"><b>Desabilita</b></label> Default</td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						Comentario
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Comentário:</span>
							<br/>
							<span class="descricao">(Este parâmetro é responsável por permitir postar comentários na obra e verificar seu hanking.)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="1%">
										<input type="radio" id="com1" name="mostra_comentario" value="1">
											<xsl:if test="mostra_comentario = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="com1" class="LabelB"><b>Habilita</b></label> (Default)</td>
								</tr>
								<tr>
									<td valign="top">
										<input type="radio" id="com2" name="mostra_comentario" value="0">
											<xsl:if test="mostra_comentario = 0"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="com2" class="LabelB"><b>Desabilita</b></label></td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						ID Visual
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Identidade Visual:</span>
							<br/>
							<span class="descricao">(Este parâmetro é responsável por mostrar a identidade visual no resultado de busca)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="1%">
										<input type="radio" id="idv1" name="id_visual" value="1">
											<xsl:if test="id_visual = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="idv1" class="LabelB"><b>Mostrar</b></label> (Default)</td>
								</tr>
								<tr>
									<td valign="top">
										<input type="radio" id="idv2" name="id_visual" value="0">
											<xsl:if test="id_visual = 0"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="idv2" class="LabelB"><b>Esconder</b></label></td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						ID Visual
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Visualização:</span>
							<br/>
							<span class="descricao">(Modelo de visualização dos dados das obras no resultado de busca)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="1%">
										<input type="radio" id="idv1" name="modelo_resultado" value="1">
											<xsl:if test="modelo_resultado = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="idv1" class="LabelB"><b>Referência Bibliográfica</b></label></td>
								</tr>
								<tr>
									<td valign="top">
										<input type="radio" id="idv2" name="modelo_resultado" value="0">
											<xsl:if test="modelo_resultado = 2"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="idv2" class="LabelB"><b>Campo-Conteúdo</b></label> (Default)</td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						Situação dos Registros
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Situação dos Registros:</span>
							<br/>
							<span class="descricao">(Mecanismo reponsável para mostrar a situação dos registro de uma obra no resultado de busca.
                            Mostra todos os usuários que estão vinvulados em empréstimos ou esperas mostrando a data em que vai ser liberado)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="1%">
										<input type="radio" id="sreg1" name="situacao_registros" value="1">
											<xsl:if test="situacao_registros = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="sreg1" class="LabelB"><b>Habilitado</b></label></td>
								</tr>
								<tr>
									<td valign="top">
										<input type="radio" id="sreg2" name="situacao_registros" value="0">
											<xsl:if test="situacao_registros = 2"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="sreg2" class="LabelB"><b>Desabilitado</b></label> (Default)</td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						Acentos
					-->
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Acentos:</span>
							<br/>
							<span class="descricao">(Quando ocorre caracteres malucos nos caracteres acentuados serão substituidos pelos valores abaixo)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td width="1%">
										<input type="radio" id="ace1" name="acentos" value="1">
											<xsl:if test="acentos = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td width="20%"><label for="ace1" class="LabelB"><b>Habilita</b></label></td>
									<td width="15%"><b>Acentos:</b></td>
									<td valign="top" rowspan="3"><textarea class="TextArea" id="tab_acentos" name="tab_acentos" style="width:50px; height:60px;"><xsl:value-of select="tab_acentos"/></textarea></td>
								</tr>
								<tr>
									<td>
										<input type="radio" id="ace2" name="acentos" value="0">
											<xsl:if test="acentos = 0"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="ace2" class="LabelB"><b>Desabilita</b></label> (Default)</td>
								</tr>
							</table>
						</td>
		            </tr>
					<!--
						Direitos
					-->
					<xsl:for-each select="$geral/direitos/record">
					<tr>
		                <td class="tdConfigL">
		                	<span class="label">Direitos:</span>
							<br/>
							<span class="descricao">(Permite gerenciar quais ações o BNPortal poderão ser executados)</span>
		                </td>
						<td class="tdConfigR">
							<table border="0" cellpadding="0" cellspacing="0" width="100%">
								<tr>
									<td colspan="6">
										<div style="font-weight:bold;margin:5px;">Buscas</div>
									</td>
								</tr>
								<tr>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_lista" name="acao_lista" value="1">
											<xsl:if test="acao_lista = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_lista" class="LabelB">acao_lista</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_busca" name="acao_busca" value="1">
											<xsl:if test="acao_busca = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_busca" class="LabelB">acao_busca</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_busca_mec" name="acao_busca_mec" value="1">
											<xsl:if test="acao_busca_mec = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_busca_mec" class="LabelB">acao_busca_mec</label>
									</td>
								</tr>
								<tr>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_busca_per" name="acao_busca_per" value="1">
											<xsl:if test="acao_busca_per = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_busca_per" class="LabelB">acao_busca_per</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_busca_col" name="acao_busca_col" value="1">
											<xsl:if test="acao_busca_col = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_busca_col" class="LabelB">acao_busca_col</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_nova_aquisicao" name="acao_nova_aquisicao" value="1">
											<xsl:if test="acao_nova_aquisicao = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_nova_aquisicao" class="LabelB">acao_nova_aquisicao</label>
									</td>
								</tr>
								<tr>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_dados_completos" name="acao_dados_completos" value="1">
											<xsl:if test="acao_dados_completos = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_dados_completos" class="LabelB">acao_dados_completos</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_imprimir_localizacao" name="acao_imprimir_localizacao" value="1">
											<xsl:if test="acao_imprimir_localizacao = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_imprimir_localizacao" class="LabelB">acao_imprimir_localizacao</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_anexo" name="acao_anexo" value="1">
											<xsl:if test="acao_anexo = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_anexo" class="LabelB">acao_anexo</label>
									</td>
								</tr>
								<tr>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_disp_volume" name="acao_disp_volume" value="1">
											<xsl:if test="acao_disp_volume = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_disp_volume" class="LabelB">acao_disp_volume</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_sugestao_compra" name="acao_sugestao_compra" value="1">
											<xsl:if test="acao_sugestao_compra = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_sugestao_compra" class="LabelB">acao_sugestao_compra</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_refinar_busca" name="acao_refinar_busca" value="1">
											<xsl:if test="acao_refinar_busca = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_refinar_busca" class="LabelB">acao_refinar_busca</label>
									</td>
								</tr>
								<tr>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_compartilhar" name="acao_compartilhar" value="1">
											<xsl:if test="acao_compartilhar = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_compartilhar" class="LabelB">acao_compartilhar</label>
									</td>
								</tr>
								<tr>
									<td colspan="6">
										<div style="font-weight:bold;margin:5px;">Empréstimo</div>
									</td>
								</tr>
								<tr>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_renova" name="acao_renova" value="1">
											<xsl:if test="acao_renova = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_renova" class="LabelB">acao_renova</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_reserva" name="acao_reserva" value="1">
											<xsl:if test="acao_reserva = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_reserva" class="LabelB">acao_reserva</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_reserva_cancela" name="acao_reserva_cancela" value="1">
											<xsl:if test="acao_reserva_cancela = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_reserva_cancela" class="LabelB">acao_reserva_cancela</label>
									</td>
								</tr>
								<tr>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_espera_cancela" name="acao_espera_cancela" value="1">
											<xsl:if test="acao_espera_cancela = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_espera_cancela" class="LabelB">acao_espera_cancela</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_solicitacao_lista" name="acao_solicitacao_lista" value="1">
											<xsl:if test="acao_solicitacao_lista = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_solicitacao_lista" class="LabelB">acao_solicitacao_lista</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_solicitacao_adiciona" name="acao_solicitacao_adiciona" value="1">
											<xsl:if test="acao_solicitacao_adiciona = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_solicitacao_adiciona" class="LabelB">acao_solicitacao_adiciona</label>
									</td>
								</tr>
								<tr>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_solicitacao_cancela" name="acao_solicitacao_cancela" value="1">
											<xsl:if test="acao_solicitacao_cancela = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_solicitacao_cancela" class="LabelB">acao_solicitacao_cancela</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_reserva_solicitacao" name="acao_reserva_solicitacao" value="1">
											<xsl:if test="acao_reserva_solicitacao = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_reserva_solicitacao" class="LabelB">acao_reserva_solicitacao</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_historico_emp_lista" name="acao_historico_emp_lista" value="1">
											<xsl:if test="acao_historico_emp_lista = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_historico_emp_lista" class="LabelB">acao_historico_emp_lista</label>
									</td>
								</tr>
								<tr>
									<td colspan="6">
										<div style="font-weight:bold;margin:5px;">Usuários</div>
									</td>
								</tr>
								<tr>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_dados_usuario" name="acao_dados_usuario" value="1">
											<xsl:if test="acao_dados_usuario = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_dados_usuario" class="LabelB">acao_dados_usuario</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_usuario_interesse_lista" name="acao_usuario_interesse_lista" value="1">
											<xsl:if test="acao_usuario_interesse_lista = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_usuario_interesse_lista" class="LabelB">acao_usuario_interesse_lista</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_interesse_adiciona" name="acao_interesse_adiciona" value="1">
											<xsl:if test="acao_interesse_adiciona = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_interesse_adiciona" class="LabelB">acao_interesse_adiciona</label>
									</td>
								</tr>
								<tr>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_interesse_cancela" name="acao_interesse_cancela" value="1">
											<xsl:if test="acao_interesse_cancela = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_interesse_cancela" class="LabelB">acao_interesse_cancela</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_altera_usuario" name="acao_altera_usuario" value="1">
											<xsl:if test="acao_altera_usuario = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_altera_usuario" class="LabelB">acao_altera_usuario</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_altera_senha" name="acao_altera_senha" value="1">
											<xsl:if test="acao_altera_senha = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_altera_senha" class="LabelB">acao_altera_senha</label>
									</td>
								</tr>
								<tr>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_interesse_lista" name="acao_interesse_lista" value="1">
											<xsl:if test="acao_interesse_lista = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_interesse_lista" class="LabelB">acao_interesse_lista</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_esqueci_senha" name="acao_esqueci_senha" value="1">
											<xsl:if test="acao_esqueci_senha = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_esqueci_senha" class="LabelB">acao_esqueci_senha</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_adiciona_comentario" name="acao_adiciona_comentario" value="1">
											<xsl:if test="acao_adiciona_comentario = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_adiciona_comentario" class="LabelB">acao_adiciona_comentario</label>
									</td>
								</tr>
								<tr>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_remove_comentario" name="acao_remove_comentario" value="1">
											<xsl:if test="acao_remove_comentario = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_remove_comentario" class="LabelB">acao_remove_comentario</label>
									</td>
								</tr>
								<tr>
									<td colspan="6">
										<div style="font-weight:bold;margin:5px;">Sessão</div>
									</td>
								</tr>
								<tr>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_login" name="acao_login" value="1">
											<xsl:if test="acao_login = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_login" class="LabelB">acao_login</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_logout" name="acao_logout" value="1">
											<xsl:if test="acao_logout = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_logout" class="LabelB">acao_logout</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_autentica" name="acao_autentica" value="1">
											<xsl:if test="acao_autentica = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_autentica" class="LabelB">acao_autentica</label>
									</td>
								</tr>
								<tr>
									<td colspan="6">
										<div style="font-weight:bold;margin:5px;">Gerais</div>
									</td>
								</tr>
								<tr>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_reload" name="acao_reload" value="1">
											<xsl:if test="acao_reload = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_reload" class="LabelB">acao_reload</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_reconnect" name="acao_reconnect" value="1">
											<xsl:if test="acao_reconnect = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_reconnect" class="LabelB">acao_reconnect</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_testar" name="acao_testar" value="1">
											<xsl:if test="acao_testar = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_testar" class="LabelB">acao_testar</label>
									</td>
								</tr>
								<tr>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_geral" name="acao_geral" value="1">
											<xsl:if test="acao_geral = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_geral" class="LabelB">acao_geral</label>
									</td>
									<td valign="top" width="1%">
										<input type="checkbox" id="acao_contador" name="acao_contador" value="1">
											<xsl:if test="acao_contador = 1"><xsl:attribute name="checked">checked</xsl:attribute></xsl:if>
										</input>
									</td>
									<td><label for="acao_contador" class="LabelB">acao_contador</label>
									</td>
								</tr>
							</table>
						</td>
		            </tr>
					</xsl:for-each>
					<!--
						Salvar e Cancelar
					-->
					<tr>
						<td colspan="2">
							<table border="0" cellpadding="5" cellspacing="0" width="100%">
								<tr>
									<td align="right">
										<div class="bordaButton">
				                            <input type="button" value="Cancelar" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'" onclick="history.go(-1);"/>
				                        </div>
									</td>
									<td align="left">
										<div class="bordaButton">
				                            <input type="submit" value="Salvar" class="button" onmouseout="this.className='button'" onmouseover="this.className='buttonHover'"/>
				                        </div>
									</td>
								</tr>
							</table>
						</td>
					</tr>
		        </table>
			</xsl:for-each>
		</form>
		<script>
			
			String.prototype.trim = function(){
				return this.replace(/^\s*/,'').replace(/\s*$/,'');
			}
						
			function isEmptyAlert( field, fieldName ) {
				if ( field.value.trim() == '' ) {
					alert('O campo "'+fieldName+'" é obrigatório!');
					field.focus();
					return true;	
				} else {
					return false;
				}
			}
						
			function validarConfig( frm ) {
				/**
				 * Administrador
				 */
				if ( isEmptyAlert( frm.config_usuario, 'Usuário do Administrador' ) )
					return false;
   				if ( isEmptyAlert( frm.config_senha, 'Senha do Administrador' ) )
					return false;
				
				/**
				 * Banco de Dados
				 */
				if ( frm.servidor_tipo.value == '1' ) {
					if ( !/^[a-zA-Z0-9\.]*\:[0-9]{4}\:[a-zA-Z0-9]*$/.test( frm.servidor_database.value ) ) {
						alert('Database inválido!');
						frm.servidor_database.focus();
						return false;
					}
				} else {
					if ( !/^[a-zA-Z0-9\.]*\:[a-zA-Z0-9]*$/.test( frm.servidor_database.value ) ) {
						alert('Database inválido!');
						frm.servidor_database.focus();
						return false;
					}
				}
				if ( isEmptyAlert( frm.servidor_usuario, 'Usuário do Database' ) )
					return false;
				if ( isEmptyAlert( frm.servidor_senha, 'Senha do Database' ) )
					return false;
					
				/**
				 * Diretorios fisicos
				 */
				var REG_DIR_FIS = /^([a-zA-Z]\:|\\\\)(.*\\)*$/;
				if ( !REG_DIR_FIS.test( frm.fisico_temp.value ) ) {
					alert('Diretório físico "Temporário" inválido!\n\nExemplo: "c:\\inetpub\\bnportal\\temp\\" ');
					frm.fisico_temp.focus();
					return false;
				}
				if ( !REG_DIR_FIS.test( frm.fisico_doc.value ) ) {
					alert('Diretório físico "Upload" inválido!\n\nExemplo: "c:\\inetpub\\bnportal\\upload\\" ');
					frm.fisico_doc.focus();
					return false;
				}
				if ( !REG_DIR_FIS.test( frm.fisico_templates.value ) ) {
					alert('Diretório físico "Templates" inválido!\n\nExemplo: "c:\\inetpub\\bnportal\\templates\\" ');
					frm.fisico_templates.focus();
					return false;
				}
				if ( !REG_DIR_FIS.test( frm.fisico_logs.value ) ) {
					alert('Diretório físico "Log\'s" inválido!\n\nExemplo: "c:\\inetpub\\bnportal\\logs\\" ');
					frm.fisico_logs.focus();
					return false;
				}
				
				/**
				 * Diretorios logicos
				 */
				var REG_DIR_LOG = /^\/(.*\/)*$/;
				if ( !REG_DIR_LOG.test( frm.logico_temp.value ) ) {
					alert('Diretório lógico "Temporário" inválido!\n\nExemplo: "/bnportal/temp/" ');
					frm.logico_temp.focus();
					return false;
				}
				if ( !REG_DIR_LOG.test( frm.logico_doc.value ) ) {
					alert('Diretório lógico "Upload" inválido!\n\nExemplo: "/bnportal/upload/" ');
					frm.logico_doc.focus();
					return false;
				}
				if ( !REG_DIR_LOG.test( frm.logico_templates.value ) ) {
					alert('Diretório lógico "Templates" inválido!\n\nExemplo: "/bnportal/templates/" ');
					frm.logico_templates.focus();
					return false;
				}
				if ( !REG_DIR_LOG.test( frm.logico_imagens.value ) ) {
					alert('Diretório lógico "Imagens" inválido!\n\nExemplo: "/bnportal/imagens/" ');
					frm.logico_imagens.focus();
					return false;
				}
				if ( !REG_DIR_LOG.test( frm.logico_js.value ) ) {
					alert('Diretório lógico "JavaScript" inválido!\n\nExemplo: "/bnportal/js/" ');
					frm.logico_js.focus();
					return false;
				}
				if ( !REG_DIR_LOG.test( frm.logico_estilos.value ) ) {
					alert('Diretório lógico "CSS" inválido!\n\nExemplo: "/bnportal/estilos/" ');
					frm.logico_estilos.focus();
					return false;
				}
				
				/**
				 * Expressao
				 */
				if ( frm.exp_default.value.trim() != '' )
					if ( !/^.*(\*|\+)$/.test( frm.exp_default.value ) ) {
						alert('A expressão default deve terminar com "*" ou "+"')
						frm.exp_default.focus();
						return false;
					}
							
				return true;
			}
			
			function chageServidorTipo( el ) {
				if (el.value == '1') {
					document.getElementById('labelBD').innerHTML = ' (&lt;b&gt;Modelo:&lt;/b&gt; servidor:porta:instância)';
				}else
				if (el.value == '6') {
					document.getElementById('labelBD').innerHTML = ' (&lt;b&gt;Modelo:&lt;/b&gt; servidor:database)';					
				}
			}
			
			chageServidorTipo( document.getElementById('servidor_tipo') );
		</script>		
    </xsl:template>
	
    <xsl:template match="/">
        
        <xsl:variable name="dir_doc" select="records/record/geral/record/dir_doc"/>
        <xsl:variable name="dir_img" select="records/record/geral/record/dir_img"/>
        <xsl:variable name="dir_xsl" select="records/record/geral/record/dir_xsl"/>
        <xsl:variable name="dir_js" select="records/record/geral/record/dir_js"/>
        <xsl:variable name="dir_css" select="records/record/geral/record/dir_css"/>
        <xsl:variable name="alias" select="records/record/geral/record/alias"/>
        <xsl:variable name="varversao" select="records/record/geral/record/versao"/>
        
        <html>
            <head>
                <meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1"/>
                <title>BNPortal - Configuração</title>
                <link href="{$dir_img}favicon.png" rel="shortcut icon"/>
				<style>
					.tdConfigL {
						vertical-align: top;
						border-bottom: 2px solid #D2D6DC;
						font-size:14px;
						padding: 6px;
						width: 30%;
					} 
					
					.tdConfigL .label {
						font-weight:bold;
					}
					
					.tdConfigL .descricao {
						font-size:70%;
					}
					
					.tdConfigR {
						vertical-align: middle;
						border-bottom: 2px solid #D2D6DC;
						font-size:11px;
						padding: 6px;
					} 
					
					.tdDetConfigL {
						width: 18%;		
					}
					
					input.Edit{
						width: 22em;
					    background: #F9FBFF;
					    border: 1px solid #6983B8;
						font-size:11px;
						color:#0C2F74;
					}
					
					input.Edit2{
						width: 130px;
					    background: #F9FBFF;
					    border: 1px solid #6983B8;
						font-size:11px;
						color:#0C2F74;
					}
					
					select.Select{
					    background: #F9FBFF;
					    border: 1px solid #6983B8;
						font-size:11px;
						color:#0C2F74;
						width:22em;
					}
					
					label.Label{
						font-size:11px;
						color:#133984;
						cursor: pointer;
					}
					
					label.LabelB{
						font-size:11px;
						color:#000000;
						cursor: pointer;
					}
					
					a.Versao{
						text-decoration:none;
						font-size:10px;
						color:#133984;
						margin-left:70px;
					}
					
					a.Versao:hover{
						text-decoration:underline;
						font-size:10px;
						color:#133984;
						margin-left:70px;
					}
				</style>
				
				<link href="{$dir_css}Styles.css?vrs={$varversao}" rel="stylesheet" type="text/css"/>
                <link href="{$dir_css}CustomStyles.css?vrs={$varversao}" rel="stylesheet" type="text/css"/>
				
                <!-- Prototype 1.5.0 -->
                <script type="text/javascript" src="{$dir_js}lib/prototype.js?vrs={$varversao}">
                </script>
                
                <!-- Miscelanios -->
                <script type="text/javascript" src="{$dir_js}onLoadConfig.js?vrs={$varversao}">
                </script>
                <script type="text/javascript" src="{$dir_js}cookies.js?vrs={$varversao}">
                </script>
                <script type="text/javascript" src="{$dir_js}hints.js?vrs={$varversao}">
                </script>
                
            </head>
            
            <body class="BgSite">
                
                <!-- Alias de conexão -->
                <input type="hidden" id="alias" value="{$alias}"/>
                <!-- Versão -->
                <input type="hidden" id="versao" value="{$varversao}"/>
                <!-- Responsável imagem de carregar no meio da tela -->
                <div id="carregando">
                </div>
                
                <table cellpadding="0" cellspacing="0" border="0" align="center" width="800" id="content">
                    <tr>
                        <td class="BgSombraSiteEsq"></td>
                        <td>
                            <table cellpadding="0" cellspacing="0" border="0" class="BordaSite" width="100%">
                                <tr><td class="CabecSite"></td></tr>
                                <tr><td class="BgSombraMenu"></td></tr>
                                <tr>
                                    <td class="MioloSite" align="center">
                                        <img id="imgTitulo" src="{$dir_img}titConfiguracao.gif" class="Titulo" title="Configuração" alt="Configuração"/>
                                        <div id="Resp" align="center">
                                        	
                                        	<xsl:choose>
	                                        	<xsl:when test="string-length(records/record/geral/record/erro) != 0">
	                                        		<!-- Mensagem ou Erro -->
	                                        		<xsl:apply-templates select="records/record/geral/record/erro"/>
	                                        	</xsl:when>
												<xsl:otherwise>
													<xsl:choose>
		                                        		<xsl:when test="count(records/record/configs/record) = 0">
		                                        			<!-- Login -->
		                                        			<xsl:call-template name="login">
																<xsl:with-param name="records" select="records/record"/>
															</xsl:call-template>
		                                        		</xsl:when>
														<xsl:otherwise>
															<!-- Config -->
															<xsl:call-template name="config">
																<xsl:with-param name="records" select="records/record"/>
															</xsl:call-template>
		                                        		</xsl:otherwise>
		                                        	</xsl:choose>
												</xsl:otherwise>
											</xsl:choose>
                                        </div>
                                        <img id="imgTitVoltar" src="{$dir_img}titVoltar.gif" title="« Voltar" alt="« Voltar" class="Voltar" onclick="history.go(-1);">
                                        	<xsl:if test="count(records/record/configs/record) = 0 and string-length(records/record/geral/record/erro) = 0">
                                        		<xsl:attribute name="onclick">void(0)</xsl:attribute>
												<xsl:attribute name="src"><xsl:value-of select="$dir_img"/>titLinha.gif</xsl:attribute>
                                        	</xsl:if>											
                                        </img>
                                    </td>
                                </tr>
                                <tr>
                                    <td class="RodapeSite">
                                        <div id="versao">
                                            <a target="_blank" href="http://www.contempory.com" class="Versao">
                                                BNPortal <xsl:value-of select="records/record/geral/record/versao"/> - Automação de Biblioteca
                                            </a>
                                        </div>
                                    </td>
                                </tr>
                            </table>
                        </td>
                        <td class="BgSombraSiteDir"></td>
                    </tr>
                    <tr>
                        <td class="BgSombraSiteBaixoEsq"></td>
                        <td class="BgSombraSiteBaixo"></td>
                        <td class="BgSombraSiteBaixoDir"></td>
                    </tr>
                </table>
                
            </body>
        </html>
        
    </xsl:template>
</xsl:stylesheet>
