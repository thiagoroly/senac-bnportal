<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

<xsl:template name="filtro_listas">
  <xsl:param name="label" />
  <xsl:param name="exp" />
  <xsl:param name="url" />
  <xsl:param name="params" />
	
  <form method="get" name="consulta" onsubmit="ctygNextPag('{$url}'+montaParam(this), {$params}); return false;">
    <table cellpadding="2" cellspacing="0" border="0" align="center" >
      <tr>
        <td><label message="listar"></label> <xsl:text> </xsl:text><xsl:copy-of select="$label"/></td>
        <td><select class="Select" id="tp_filtro" style="width:100px">
            <option value="C" message="queContenham"></option>
            <option value="I" message="iniciadosPor" selected="selected"></option>
          </select>
        </td>
        <td><input type="text" class="Edit" id="exp" value="{$exp}" />
        </td>
        <td><div class="bordaButton">
          <input type="submit" message="listar" class="button" onMouseOut="this.className='button'" onMouseOver="this.className='buttonHover'" />
        </div></td>
      </tr>
    </table>
  </form>

</xsl:template>

</xsl:stylesheet>