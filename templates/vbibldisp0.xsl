<?xml version="1.0" encoding="iso-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:include href="erro.xsl"/>
    <xsl:decimal-format decimal-separator="," grouping-separator="."/>
    <xsl:template match="/">
        
        <xsl:choose>
            <xsl:when test="count(records/record/obras) = 0">
                <span class="td_tabin"><xsl:value-of select="records/record/geral/record/erro"/></span>
            </xsl:when>
            <xsl:otherwise>
                
                <table cellspacing="2" cellpadding="3" align="center" width="100%">
                    <tr class="MioloResul">
                        <td>
                            <table cellpadding="3" cellspacing="0" border="0" width="100%">
                                <tr class="CabecResul" height="20" align="left">
                                    <td>
                                        <table cellpadding="4" cellspacing="0" border="0" width="100%">
                                            <tr class="CabecResul">
                                                <td width="20%">Volume</td>
                                                <td width="20%">Tot. Exemp.</td>
                                                <td width="20%">Disp. Emprest.</td>
                                                <td width="20%">Disp. Consulta</td>
                                                <td width="20%">Qtd. Reservas</td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                                <tr class="TrResul">
                                    <td>
                                        <table cellpadding="4" cellspacing="0" border="0" width="100%">
                                            <xsl:for-each select="records/record/obras/record">
                                                <tr class="ResulImpar">
                                                    <xsl:if test="position() mod 2 = 0">
                                                        <xsl:attribute name="class">ResulPar</xsl:attribute>
                                                    </xsl:if>
                                                    <td width="20%"><xsl:value-of select="volume"/></td>
                                                    <td width="20%"><xsl:value-of select="format-number(total, '#.###')"/></td>
                                                    <td width="20%"><xsl:value-of select="format-number(dispo_empresta, '#.###')"/></td>
                                                    <td width="20%"><xsl:value-of select="format-number(dispo_consulta, '#.###')"/></td>
                                                    <td width="20%"><xsl:value-of select="format-number(reservas, '#.###')"/></td>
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