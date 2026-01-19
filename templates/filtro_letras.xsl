<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

<xsl:template name="filtro_letras">
  <xsl:param name="url" />
  <xsl:param name="params" />
	
  <table align="center" >
	<tr colspan="4">
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=A', {$params})">A</a> </td>
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=B', {$params})">B</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=C', {$params})">C</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=D', {$params})">D</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=E', {$params})">E</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=F', {$params})">F</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=G', {$params})">G</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=H', {$params})">H</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=I', {$params})">I</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=J', {$params})">J</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=K', {$params})">K</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=L', {$params})">L</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=M', {$params})">M</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=N', {$params})">N</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=O', {$params})">O</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=P', {$params})">P</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=Q', {$params})">Q</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=R', {$params})">R</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=S', {$params})">S</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=T', {$params})">T</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=U', {$params})">U</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=V', {$params})">V</a> </td>
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=W', {$params})">W</a> </td>
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=X', {$params})">X</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=Y', {$params})">Y</a> </td>	
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}&amp;exp=Z', {$params})">Z</a> </td>
		<td><a class="LinkBuscaLetra" href="javascript:  ctygNextPag('{$url}', {$params})"> - <label message="todos"></label></a></td>
      </tr>
  </table>

</xsl:template>

</xsl:stylesheet>