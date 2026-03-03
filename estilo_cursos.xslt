<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:template match="/">
        <html>
            <head>
                <title>Cursos de Ingeniería</title>
                <style>
                    body { font-family: Arial, sans-serif; margin: 40px; background-color: #f4f4f9; }
                    h2 { color: #2c3e50; text-align: center; }
                    table { width: 100%; border-collapse: collapse; background: white; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
                    th { background-color: #34495e; color: white; padding: 12px; }
                    td { padding: 10px; border-bottom: 1px solid #ddd; text-align: center; }
                    tr:hover { background-color: #f1f1f1; }
                </style>
            </head>
            <body>
                <h2>Lista de Cursos - <xsl:value-of select="reticula/@carrera"/></h2>
                <table>
                    <tr>
                        <th>ID</th>
                        <th>Nombre</th>
                        <th>Semestre</th>
                        <th>Créditos</th>
                        <th>Docente</th>
                        <th>Horario</th>
                        <th>Aula</th>
                    </tr>
                    <xsl:for-each select="reticula/curso">
                        <tr>
                            <td><xsl:value-of select="@id"/></td>
                            <td style="text-align:left;"><strong><xsl:value-of select="nombre"/></strong></td>
                            <td><xsl:value-of select="semestre"/>°</td>
                            <td><xsl:value-of select="creditos"/></td>
                            <td><xsl:value-of select="docente"/></td>
                            <td><xsl:value-of select="horario"/></td>
                            <td><xsl:value-of select="aula"/></td>
                        </tr>
                    </xsl:for-each>
                </table>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>