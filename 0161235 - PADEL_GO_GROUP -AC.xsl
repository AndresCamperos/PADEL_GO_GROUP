<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
    xmlns:fo="http://www.w3.org/1999/XSL/Format" 
    xmlns:fox="http://xmlgraphics.apache.org/fop/extensions">

    <xsl:param name="LogoBase64Image"/>
	<xsl:param name="MarcaAgua"/>
	<xsl:param name="EmisorRif"/>
	<xsl:param name="EmisorNombre"/>
	<xsl:param name="EmisorDomicilio"/>
	<xsl:param name="EmisorTelefono"/>
    <xsl:param name="EmisorCorreo"/>
	<xsl:param name="MarcaAguaPersonalizada"/>
	<xsl:param name="EncabezadoImagen"/>
	<xsl:param name="CodigoOperacion"/>
	<xsl:param name="PiePagImagen"/>
	<xsl:param name="QrBase64Image"/>
	<xsl:param name="MonedaBase"/>

    <xsl:attribute-set name="TextoPieImprenta">
        <xsl:attribute name="font-size">6pt</xsl:attribute>
        <xsl:attribute name="font-family">Helvetica</xsl:attribute>
        <xsl:attribute name="color">#64748B</xsl:attribute>
    </xsl:attribute-set>

    <xsl:attribute-set name="EstiloBordesRedondeados">
        <xsl:attribute name="fox:border-radius">4pt</xsl:attribute>
        <xsl:attribute name="border-style">solid</xsl:attribute>
        <xsl:attribute name="border-width">0.9pt</xsl:attribute>
        <xsl:attribute name="border-top-color">#000000</xsl:attribute>
        <xsl:attribute name="border-bottom-color">#000000</xsl:attribute>
        <xsl:attribute name="border-left-color">#000000</xsl:attribute>
        <xsl:attribute name="border-right-color">#000000</xsl:attribute>
        <xsl:attribute name="background-color">#FAFAFA</xsl:attribute>
    </xsl:attribute-set>

    <xsl:attribute-set name="LineaSutilBottom">
        <xsl:attribute name="border-bottom-style">solid</xsl:attribute>
        <xsl:attribute name="border-bottom-width">0.5pt</xsl:attribute>
        <xsl:attribute name="border-bottom-color">#E2E8F0</xsl:attribute>
    </xsl:attribute-set>

    <xsl:decimal-format name="customFormat" decimal-separator="," grouping-separator="."/>
	<!-- Funciones -->
   	<xsl:template name="IsZero">
        <xsl:param name="valor"/>
        <xsl:param name="decimales"/>
		<xsl:choose>
			<xsl:when test="$valor!=''">
				<xsl:choose>
					<xsl:when test="$decimales = '0'">
						<xsl:value-of select="$valor"/>
					</xsl:when>
					<xsl:when test="$decimales = '4'">
						<xsl:choose>
							<xsl:when test="$valor > 1.00">
								<xsl:value-of select="format-number($valor, '###.###,0000','customFormat')"/>

							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="format-number($valor,'0,0000','customFormat')"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:when>
					<xsl:otherwise>
						<xsl:choose>
							<xsl:when test="$valor > 1.00">
								<xsl:value-of select="format-number($valor, '###.###,00','customFormat')"/>

							</xsl:when>
							<xsl:otherwise>
								<xsl:value-of select="format-number($valor,'0,00','customFormat')"/>
							</xsl:otherwise>
						</xsl:choose>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="format-number('0.00','0,00','customFormat')"/>
			</xsl:otherwise>
		</xsl:choose>
    </xsl:template>
	<xsl:template name="IsZero4Decimales">
		<xsl:param name="valor"/>
		<xsl:param name="decimales"/>
		<xsl:if test="$valor!=''">
			<xsl:choose>
				<xsl:when test="$decimales = '0'">
					<xsl:value-of select="$valor"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:choose>
						<xsl:when test="$valor > 1.00">
							<xsl:value-of select="format-number($valor, '###.###,0000','customFormat')"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="format-number($valor,'0,0000','customFormat')"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
	</xsl:template>

    <xsl:variable name="EsOrdenEntrega" select="//Encabezado/IdentificacionDocumento/TipoDocumento = '04' and //GuiaDespacho/EsGuiaDespacho = '0'" />
        <xsl:variable name="EsGuiaPura" select="//Encabezado/IdentificacionDocumento/TipoDocumento = '04' and not($EsOrdenEntrega)" />

    <xsl:template match="/">
        <fo:root xmlns:fo="http://www.w3.org/1999/XSL/Format" font-family="Helvetica" font-size="8pt" color="#334155">
            <xsl:variable name="TipoDocumento" select="//IdentificacionDocumento/TipoDocumento"/>
            <xsl:variable name="MonedaBase">
				<xsl:choose>
					<xsl:when test="//IdentificacionDocumento/Moneda='USD'">
						<xsl:value-of select="//IdentificacionDocumento/Moneda"/>	
					</xsl:when>	
                    <xsl:when test="//IdentificacionDocumento/Moneda='EUR'">
						<xsl:value-of select="//IdentificacionDocumento/Moneda"/>	
					</xsl:when>	
					<xsl:otherwise>
						<xsl:value-of select="'Bs.'"/>
					</xsl:otherwise>
				</xsl:choose>
            </xsl:variable>	
            <fo:layout-master-set>
                <fo:simple-page-master master-name="Carta" page-height="27.94cm" page-width="21.59cm" margin-top="0.5cm" margin-bottom="0.5cm" margin-left="0.5cm" margin-right="0.5cm">
                    
                    <fo:region-body margin-top="7.7cm" 
                    margin-bottom="1.9cm" 
                    margin-left="0.1cm" 
                    margin-right="0.1cm">
                        <xsl:if test="$MarcaAguaPersonalizada != ''">
                            <xsl:attribute name="background-image">url('data:image/png;base64,<xsl:value-of select="$MarcaAguaPersonalizada"/>')</xsl:attribute>
                            <xsl:attribute name="background-position-horizontal">3.8cm</xsl:attribute>
                            <xsl:attribute name="background-position-vertical">3.5cm</xsl:attribute>
                            <xsl:attribute name="background-repeat">no-repeat</xsl:attribute>
                            <xsl:attribute name="fox:background-image-width">12cm</xsl:attribute>
                        </xsl:if>
                    </fo:region-body>
                    
                    <fo:region-before extent="7.6cm">
                        <xsl:if test="$MarcaAgua != ''">
                            <xsl:attribute name="background-image">url('data:image/png;base64,<xsl:value-of select="$MarcaAgua"/>')</xsl:attribute>
                            <xsl:attribute name="background-position-horizontal">center</xsl:attribute>
                            <xsl:attribute name="background-position-vertical">center</xsl:attribute>
                            <xsl:attribute name="background-repeat">repeat</xsl:attribute>
                        </xsl:if>
                    </fo:region-before>
                    
                    <fo:region-after extent="1.9cm"/>
                </fo:simple-page-master>
            </fo:layout-master-set>

            <fo:page-sequence master-reference="Carta">
                
                <fo:static-content flow-name="xsl-region-before">
                    <fo:block padding-top="2mm">
                        <fo:table table-layout="fixed" width="100%">
                            <fo:table-column column-width="26%"/>
                            <fo:table-column column-width="42%"/>
                            <fo:table-column column-width="32%"/>
                            <fo:table-body>
                                <fo:table-row>
                                    
                                    <fo:table-cell display-align="center" padding-right="2mm">
                                        <fo:block text-align="left">
                                            <xsl:if test="$LogoBase64Image != ''">
                                                <fo:external-graphic content-width="30%" 
                                                height="2.8cm"
                                                width="100%" 
                                                scaling="uniform" 
                                                src="url('data:image/png;base64,{$LogoBase64Image}')" />
                                            </xsl:if>
                                        </fo:block>
                                    </fo:table-cell>

                                    <fo:table-cell display-align="before" padding-left="2mm" padding-right="2mm">
                                        <fo:block text-align="center" font-size="11pt" font-weight="bold" color="#000000">
                                             PADEL GO GROUP, C.A.
                                        </fo:block>
                                        <fo:block text-align="center" font-size="9pt" font-weight="bold" color="#000000" padding-top="1.5mm" padding-bottom="1.5mm">
                                            <!-- R.I.F.: J-50772698-3 -->
                                            R.I.F.: <fo:inline font-weight="bold" color="#000000"><xsl:value-of select="substring($EmisorRif, 1, string-length($EmisorRif) - 1)" />-<xsl:value-of select="substring($EmisorRif, string-length($EmisorRif), 1)" /></fo:inline>
                                        </fo:block>
                                        <fo:block text-align="center" font-size="7pt" color="" wrap-option="wrap">
                                            <fo:inline font-weight="bold" color="">DOMICILIO FISCAL:</fo:inline>   AV MANUEL MARMION CASA NRO 15 CONJUNTO RESIDENCIAL PALM GARDEN MUNICIPIO ANGOSTURA DEL ORINOCO CIUDAD BOLIVAR BOLIVAR ZONA POSTAL 8001
                                        </fo:block>
                                        <fo:block text-align="center" font-size="7pt" color="" padding-top="1.5mm">
                                            <fo:inline font-weight="bold" color="">CÓD. OPERACIÓN: </fo:inline> <xsl:value-of select="$CodigoOperacion"/>
                                        </fo:block>
                                    </fo:table-cell>
                                    
                                    <fo:table-cell display-align="before">
                                        <fo:block text-align="right" padding-left="2mm">
                                            
                                            <xsl:if test="//Anulacion">
                                                <fo:block font-size="10pt" font-weight="bold" >
                                                    <fo:inline color="#FF0000" > ANULADA</fo:inline>
                                                </fo:block>
                                            </xsl:if>
                                            <fo:block font-size="14pt" font-weight="bold" color="#FF0000" letter-spacing="0.5pt" text-transform="uppercase" padding-bottom="1.5mm">
                                                <xsl:choose>
                                                    <xsl:when test="//Encabezado/IdentificacionDocumento/TipoDocumento = '01'">FACTURA</xsl:when>
                                                    <xsl:when test="//Encabezado/IdentificacionDocumento/TipoDocumento = '02'">NOTA DE CRÉDITO</xsl:when>
                                                    <xsl:when test="//Encabezado/IdentificacionDocumento/TipoDocumento = '03'">NOTA DE DÉBITO</xsl:when>
                                                    <xsl:when test="$EsOrdenEntrega">ORDEN DE ENTREGA</xsl:when>
                                                    <xsl:when test="$EsGuiaPura">GUÍA DE DESPACHO</xsl:when>
                                                    <xsl:otherwise>DOCUMENTO</xsl:otherwise>
                                                </xsl:choose>
                                            </fo:block>
                                            
                                            <fo:table table-layout="fixed" width="100%">
                                                <fo:table-column column-width="50%"/>
                                                <fo:table-column column-width="50%"/>
                                                <fo:table-body>
                                                    <xsl:if test="//Encabezado/IdentificacionDocumento/Serie !=''">
                                                        <fo:table-row>
                                                            <fo:table-cell padding-bottom="0mm"><fo:block color="#64748B" font-size="7pt">Serie:</fo:block></fo:table-cell>
                                                            <fo:table-cell padding-bottom="0mm"><fo:block font-weight="bold" color="#0B2341" font-size="7pt"><xsl:value-of select="//Encabezado/IdentificacionDocumento/Serie"/></fo:block></fo:table-cell>
                                                        </fo:table-row>
                                                    </xsl:if>
                                                    <fo:table-row>
                                                        <fo:table-cell padding-bottom="0mm"><fo:block color="#64748B" font-size="7pt">N° de Documento:</fo:block></fo:table-cell>
                                                        <fo:table-cell padding-bottom="0mm"><fo:block font-weight="bold" color="#0B2341" font-size="7pt"><xsl:value-of select="format-number(//IdentificacionDocumento/NumeroDocumento,'00000000')"/></fo:block></fo:table-cell>
                                                    </fo:table-row>
                                                    <fo:table-row>
                                                        <fo:table-cell padding-bottom="0mm"><fo:block color="#64748B" font-size="7pt">Fecha de Emisión:</fo:block></fo:table-cell>
                                                        <fo:table-cell padding-bottom="0mm"><fo:block font-weight="bold" color="#0B2341" font-size="7pt"><xsl:value-of select="//Encabezado/IdentificacionDocumento/FechaEmision"/></fo:block></fo:table-cell>
                                                    </fo:table-row>
                                                    <fo:table-row>
                                                        <fo:table-cell padding-bottom="0mm"><fo:block color="#64748B" font-size="7pt">Hora de Emisión:</fo:block></fo:table-cell>
                                                        <fo:table-cell padding-bottom="0mm"><fo:block font-weight="bold" color="#0B2341" font-size="7pt"><xsl:value-of select="//Encabezado/IdentificacionDocumento/HoraEmision"/></fo:block></fo:table-cell>
                                                    </fo:table-row>
                                                     <!-- <fo:table-row>
                                                        <fo:table-cell padding-bottom="0mm"><fo:block color="#64748B" font-size="7pt">Fecha de Vencimiento:</fo:block></fo:table-cell>
                                                        <fo:table-cell padding-bottom="0mm"><fo:block font-weight="bold" color="#0B2341" font-size="7pt"><xsl:value-of select="//Encabezado/IdentificacionDocumento/FechaVencimiento"/></fo:block></fo:table-cell>
                                                    </fo:table-row> -->
                                                    <fo:table-row>
                                                        <fo:table-cell padding-bottom="0mm"><fo:block font-weight="bold" color="#FF0000" font-size="7pt">N° de Control:</fo:block></fo:table-cell>
                                                        <fo:table-cell padding-bottom="0mm"><fo:block font-weight="bold" color="#FF0000" font-size="7pt"><xsl:value-of select="//Imprenta/NumeroControl"/></fo:block></fo:table-cell>
                                                    </fo:table-row>
                                                    <fo:table-row>
                                                        <fo:table-cell><fo:block color="#64748B" font-size="7pt">Fecha de Asig.:</fo:block></fo:table-cell>
                                                        <fo:table-cell><fo:block font-weight="bold" color="#0B2341" font-size="7pt"><xsl:value-of select="//Imprenta/FechaAsignacionNumeroControl"/></fo:block></fo:table-cell>
                                                    </fo:table-row>
                                                </fo:table-body>
                                            </fo:table>
                                        </fo:block>
                                    </fo:table-cell>
                                </fo:table-row>
                            </fo:table-body>
                        </fo:table>
                    </fo:block>

                    <fo:block padding-top="4mm">
                        <fo:table table-layout="fixed" width="100%">
                            <xsl:choose>
                                <xsl:when test="$TipoDocumento = '02' or $TipoDocumento = '03'">
                                    <fo:table-column column-width="69%"/>
                                    <fo:table-column column-width="1%"/> 
                                    <fo:table-column column-width="30%"/>
                                </xsl:when>
                                <xsl:otherwise>
                                    <fo:table-column column-width="100%"/>
                                </xsl:otherwise>
                            </xsl:choose>
                            <fo:table-body>
                                <fo:table-row>
                                    
                                    <fo:table-cell display-align="before">
                                        <fo:block xsl:use-attribute-sets="EstiloBordesRedondeados">
                                            <fo:table table-layout="fixed" width="100%">
                                                <fo:table-column column-width="100%"/>
                                                <fo:table-body>
                                                    <fo:table-row>
                                                        <fo:table-cell display-align="before" padding-left="2mm" padding-right="2mm" padding-top="2mm" padding-bottom="2mm">
                                                            <fo:block-container height="2.5cm" overflow="hidden">
                                                                <fo:block font-size="7.5pt" font-weight="bold" color="#000000" text-transform="uppercase" padding-bottom="2mm">Datos del cliente</fo:block>
                                                                <fo:block padding-bottom="1mm" color="#475569"><fo:inline font-weight="bold">Razón Social: </fo:inline> <xsl:value-of select="//Encabezado/Comprador/RazonSocial"/></fo:block>
                                                                <fo:block padding-bottom="1mm" color="#475569"><fo:inline font-weight="bold">R.I.F.: </fo:inline> <xsl:value-of select="//Encabezado/Comprador/TipoIdentificacion"/>-<xsl:value-of select="//Encabezado/Comprador/NumeroIdentificacion"/> <fo:inline font-weight="bold" padding-left="3mm">Telf:</fo:inline> <xsl:value-of select="//Encabezado/Comprador/Telefono/TelefonoComprador1"/></fo:block>
                                                                <!-- <fo:block padding-bottom="1mm" color="#475569"><fo:inline font-weight="bold">Condición de Pago: </fo:inline> <xsl:value-of select="//Encabezado/IdentificacionDocumento/TipoDePago"/></fo:block> -->
                                                                <fo:block color="#475569" wrap-option="wrap"><fo:inline font-weight="bold">Dirección: </fo:inline> <xsl:value-of select="//Encabezado/Comprador/Direccion"/></fo:block>
                                                            </fo:block-container>
                                                        </fo:table-cell>
                                                    </fo:table-row>
                                                </fo:table-body>
                                            </fo:table>
                                        </fo:block>
                                    </fo:table-cell>

                                    <xsl:if test="$TipoDocumento = '02' or $TipoDocumento = '03'">
                                        <fo:table-cell><fo:block></fo:block></fo:table-cell>
                                        
                                        <fo:table-cell display-align="before">
                                            <fo:block xsl:use-attribute-sets="EstiloBordesRedondeados">
                                                <fo:table table-layout="fixed" width="100%">
                                                    <fo:table-column column-width="100%"/>
                                                    <fo:table-body>
                                                        <fo:table-row>
                                                            <fo:table-cell display-align="before" padding-left="2mm" padding-right="2mm" padding-top="2mm" padding-bottom="2mm">
                                                                <fo:block-container height="2.5cm" overflow="hidden">
                                                                    <fo:block font-size="7.5pt" font-weight="bold" color="#000000" text-transform="uppercase" padding-bottom="2mm">Aplica a Factura</fo:block>
                                                                    <fo:block padding-bottom="1mm" color="#475569"><fo:inline font-weight="bold">Factura: </fo:inline> <fo:inline font-weight="" color=""><xsl:if test="//Encabezado/IdentificacionDocumento/SerieFacturaAfectada"><xsl:value-of select="//Encabezado/IdentificacionDocumento/SerieFacturaAfectada"/>-</xsl:if><xsl:value-of select="//Encabezado/IdentificacionDocumento/NumeroFacturaAfectada"/></fo:inline></fo:block>
                                                                    <fo:block padding-bottom="1mm" color="#475569"><fo:inline font-weight="bold">Monto: </fo:inline> <fo:inline font-weight="" color="">Bs. <xsl:call-template name="IsZero">
                                                                        <xsl:with-param name="valor" select="//Encabezado/IdentificacionDocumento/MontoFacturaAfectada"/>
                                                                        <xsl:with-param name="decimales" select="2"/>
                                                                    </xsl:call-template></fo:inline></fo:block>
                                                                    <fo:block padding-bottom="1mm" color="#475569"><fo:inline font-weight="bold">Fecha: </fo:inline> <xsl:value-of select="//Encabezado/IdentificacionDocumento/FechaFacturaAfectada"/></fo:block>
                                                                    <fo:block color="#475569" wrap-option="wrap"><fo:inline font-weight="bold">Motivo: </fo:inline> <xsl:value-of select="//Encabezado/IdentificacionDocumento/ComentarioFacturaAfectada"/></fo:block>
                                                                </fo:block-container>
                                                            </fo:table-cell>
                                                        </fo:table-row>
                                                    </fo:table-body>
                                                </fo:table>
                                            </fo:block>
                                        </fo:table-cell>
                                    </xsl:if>
                                </fo:table-row>
                                <!-- <fo:table-row>
                                    <fo:table-cell display-align="before" padding-top="3mm">
                                        
                                        <xsl:if test="$TipoDocumento = '02' or $TipoDocumento = '03'">
                                            <xsl:attribute name="number-columns-spanned">3</xsl:attribute>
                                        </xsl:if>

                                        <fo:block xsl:use-attribute-sets="EstiloBordesRedondeados">
                                            
                                            <fo:table table-layout="fixed" width="100%">
                                                <fo:table-column column-width="33%"/>
                                                <fo:table-column column-width="33%"/>
                                                <fo:table-column column-width="34%"/>
                                                
                                                <fo:table-body>
                                                    <fo:table-row>
                                                        <fo:table-cell number-columns-spanned="3" padding-left="2mm" padding-right="2mm" padding-top="2mm" padding-bottom="1mm">
                                                            <fo:block font-size="7.5pt" font-weight="bold" color="#000000" text-transform="uppercase">Datos de Embarque / Aduana</fo:block>
                                                        </fo:table-cell>
                                                    </fo:table-row>
                                                    
                                                    <fo:table-row>
                                                        <fo:table-cell padding-left="2mm" padding-right="2mm" padding-top="1mm" padding-bottom="1mm" display-align="center">
                                                            <fo:block-container height="0.4cm" overflow="hidden">
                                                                <fo:block font-size="7pt" color="#475569">
                                                                    <fo:inline font-weight="bold">BL / Guía: </fo:inline>
                                                                    <xsl:value-of select="//InfoAdicional/Info[Campo='BL']/Valor"/>
                                                                </fo:block>
                                                            </fo:block-container>
                                                        </fo:table-cell>
                                                        
                                                        <fo:table-cell padding-left="2mm" padding-right="2mm" padding-top="1mm" padding-bottom="1mm" display-align="center">
                                                            <fo:block-container height="0.4cm" overflow="hidden">
                                                                <fo:block font-size="7pt" color="#475569">
                                                                    <fo:inline font-weight="bold">Aduana: </fo:inline>
                                                                    <xsl:value-of select="//InfoAdicional/Info[Campo='Aduana']/Valor"/>
                                                                </fo:block>
                                                            </fo:block-container>
                                                        </fo:table-cell>
                                                        
                                                        <fo:table-cell padding-left="2mm" padding-right="2mm" padding-top="1mm" padding-bottom="1mm" display-align="center">
                                                            <fo:block-container height="0.4cm" overflow="hidden">
                                                                <fo:block font-size="7pt" color="#475569">
                                                                    <fo:inline font-weight="bold">N° Manifiesto: </fo:inline>
                                                                    <xsl:value-of select="//InfoAdicional/Info[Campo='Manifiesto']/Valor"/>
                                                                </fo:block>
                                                            </fo:block-container>
                                                        </fo:table-cell>
                                                    </fo:table-row>
                                                    
                                                    <fo:table-row>
                                                        <fo:table-cell padding-left="2mm" padding-right="2mm" padding-top="1mm" padding-bottom="2mm" display-align="center">
                                                            <fo:block-container height="0.4cm" overflow="hidden">
                                                                <fo:block font-size="7pt" color="#475569">
                                                                    <fo:inline font-weight="bold">Pto. Origen: </fo:inline>
                                                                    <xsl:value-of select="//InfoAdicional/Info[Campo='PuertoOrigen']/Valor"/>
                                                                </fo:block>
                                                            </fo:block-container>
                                                        </fo:table-cell>
                                                        
                                                        <fo:table-cell padding-left="2mm" padding-right="2mm" padding-top="1mm" padding-bottom="2mm" display-align="center">
                                                            <fo:block-container height="0.4cm" overflow="hidden">
                                                                <fo:block font-size="7pt" color="#475569">
                                                                    <fo:inline font-weight="bold">Pto. Destino: </fo:inline>
                                                                    <xsl:value-of select="//InfoAdicional/Info[Campo='PuertoDestino']/Valor"/>
                                                                </fo:block>
                                                            </fo:block-container>
                                                        </fo:table-cell>
                                                        
                                                        <fo:table-cell padding-left="2mm" padding-right="2mm" padding-top="1mm" padding-bottom="2mm" display-align="center">
                                                            <fo:block-container height="0.4cm" overflow="hidden">
                                                                <fo:block font-size="7pt" color="#475569">
                                                                    <fo:inline font-weight="bold">F. Embarque: </fo:inline>
                                                                    <xsl:value-of select="//InfoAdicional/Info[Campo='FechaEmbarque']/Valor"/>
                                                                </fo:block>
                                                            </fo:block-container>
                                                        </fo:table-cell>
                                                    </fo:table-row>
                                                </fo:table-body>
                                            </fo:table>
                                        </fo:block>
                                    </fo:table-cell>
                                </fo:table-row> -->
                            </fo:table-body>
                        </fo:table>
                    </fo:block>

                    <fo:block padding-top="3mm">

                        <fo:table table-layout="fixed" width="100%">
                            <xsl:choose>
                                <xsl:when test="$TipoDocumento = '04'">
                                    <fo:table-column column-width="15%"/>
                                    <fo:table-column column-width="70%"/>
                                    <fo:table-column column-width="15%"/>
                                </xsl:when>
                                <xsl:otherwise>
                                    <fo:table-column column-width="12%"/>
                                    <fo:table-column column-width="40%"/>
                                    <fo:table-column column-width="8%"/>
                                    <fo:table-column column-width="10%"/>
                                    <fo:table-column column-width="10%"/>
                                    <fo:table-column column-width="8%"/>
                                    <fo:table-column column-width="12%"/>
                                </xsl:otherwise>
                            </xsl:choose>
                            <fo:table-body>
                                <fo:table-row background-color="#000000" color="#FFFFFF" font-weight="bold" font-size="8pt">
                                    <xsl:choose>
                                        <xsl:when test="$TipoDocumento = '04'">
                                            <fo:table-cell  height="3.5mm" padding-top="2mm" padding-bottom="2mm" border-bottom-style="solid" border-bottom-width="2pt" border-bottom-color="#94FB0A"><fo:block text-align="center">CÓDIGO</fo:block></fo:table-cell>
                                            <fo:table-cell padding-top="2mm" padding-bottom="2mm" border-bottom-style="solid" border-bottom-width="2pt" border-bottom-color="#94FB0A"><fo:block text-align="center" padding-left="2mm">DESCRIPCIÓN</fo:block></fo:table-cell>
                                            <fo:table-cell padding-top="2mm" padding-bottom="2mm" border-bottom-style="solid" border-bottom-width="2pt" border-bottom-color="#94FB0A"><fo:block text-align="center">CANTIDAD</fo:block></fo:table-cell>
                                        </xsl:when>
                                        <xsl:otherwise>
                                            <fo:table-cell display-align="center" padding-top="0.5mm" padding-bottom="0.5mm" border-bottom-style="solid" border-bottom-width="2pt" border-bottom-color="#94FB0A"><fo:block text-align="center">CÓDIGO</fo:block></fo:table-cell>
                                            <fo:table-cell display-align="center" padding-top="0.5mm" padding-bottom="0.5mm" border-bottom-style="solid" border-bottom-width="2pt" border-bottom-color="#94FB0A"><fo:block text-align="center" padding-left="0.5mm">DESCRIPCIÓN</fo:block></fo:table-cell>
                                            <fo:table-cell display-align="center" padding-top="0.5mm" padding-bottom="0.5mm" border-bottom-style="solid" border-bottom-width="2pt" border-bottom-color="#94FB0A"><fo:block text-align="center">CANT.</fo:block></fo:table-cell>
                                            <fo:table-cell display-align="center" padding-top="0.5mm" padding-bottom="0.5mm" border-bottom-style="solid" border-bottom-width="2pt" border-bottom-color="#94FB0A"><fo:block text-align="center">PRECIO UNIT.(<xsl:value-of select="$MonedaBase"/>)</fo:block></fo:table-cell>
                                            <fo:table-cell display-align="center" padding-top="0.5mm" padding-bottom="0.5mm" border-bottom-style="solid" border-bottom-width="2pt" border-bottom-color="#94FB0A"><fo:block text-align="center">DESCUENTO</fo:block></fo:table-cell>
                                            <fo:table-cell display-align="center" padding-top="0.5mm" padding-bottom="0.5mm" border-bottom-style="solid" border-bottom-width="2pt" border-bottom-color="#94FB0A"><fo:block text-align="center">ALIC. IVA</fo:block></fo:table-cell>
                                            <fo:table-cell display-align="center" padding-top="0.5mm" padding-bottom="0.5mm" border-bottom-style="solid" border-bottom-width="2pt" border-bottom-color="#94FB0A"><fo:block text-align="center" padding-right="2mm">TOTAL (<xsl:value-of select="$MonedaBase"/>)</fo:block></fo:table-cell>
                                        </xsl:otherwise>
                                    </xsl:choose>
                                </fo:table-row>
                            </fo:table-body>
                        </fo:table>
                    </fo:block>
                </fo:static-content>

                <fo:static-content flow-name="xsl-region-after">

                    <fo:block border-top-style="solid" border-top-width="1.5pt" border-top-color="#94FB0A" margin-top="1mm" margin-bottom="2mm"/>

                    <fo:table table-layout="fixed" width="100%">
                        <fo:table-column column-width="11%"/>
                        <fo:table-column column-width="89%"/>
                        <fo:table-body>
                            <fo:table-row>
                                <fo:table-cell display-align="before" padding-left="5mm">
                                    <fo:block>
                                        <xsl:if test="$QrBase64Image != ''">
                                            <fo:external-graphic content-width="scale-to-fit" height="1.8cm" width="1.8cm" scaling="uniform" src="url('data:image/png;base64,{$QrBase64Image}')" />
                                        </xsl:if>
                                    </fo:block>
                                </fo:table-cell>
                                <fo:table-cell display-align="center" margin-right="0.5cm" margin-left="0cm">
                                    <fo:block>
                                        <fo:table table-layout="fixed" width="100%">
                                            <fo:table-column column-width="100%"/>
                                            <fo:table-body>
                                                <fo:table-row xsl:use-attribute-sets="TextoPieImprenta" font-weight="bold">
                                                    <fo:table-cell padding-top="1mm">
                                                        <fo:block text-align="center">
                                                            <xsl:value-of select="//Imprenta/Snat"/>
                                                        </fo:block>
                                                    </fo:table-cell>
                                                </fo:table-row>
                                                <fo:table-row xsl:use-attribute-sets="TextoPieImprenta">
                                                    <fo:table-cell padding-top="1.5mm">
                                                        <fo:block text-align="center">
                                                            <xsl:value-of select="//Imprenta/Nombre"/> <xsl:value-of select="//Imprenta/RIF"/>, <xsl:value-of select="//Imprenta/Direccion"/> <xsl:value-of select="//Imprenta/Telefonos"/>.  <xsl:value-of select="//Imprenta/Autorizacion"/>
                                                            Nros de Control desde el N° <xsl:value-of select="//Imprenta/RangoInicial"/> hasta el N° <xsl:value-of select="//Imprenta/RangoFinal"/> generados digitalmente en fecha <xsl:value-of select="//Imprenta/FechaAsignacion"/>.
                                                        </fo:block>
                                                    </fo:table-cell>
                                                </fo:table-row>
                                            </fo:table-body>
                                        </fo:table>
                                    </fo:block>
                                </fo:table-cell>
                            </fo:table-row>
                        </fo:table-body>
                    </fo:table>
                </fo:static-content>

                <fo:flow flow-name="xsl-region-body">
                    <fo:block>
                        <fo:table table-layout="fixed" width="100%">
                            <xsl:choose>
                                <xsl:when test="$TipoDocumento = '04'">
                                    <fo:table-column column-width="15%"/>
                                    <fo:table-column column-width="70%"/>
                                    <fo:table-column column-width="15%"/>
                                </xsl:when>
                                <xsl:otherwise>
                                    <fo:table-column column-width="12%"/>
                                    <fo:table-column column-width="40%"/>
                                    <fo:table-column column-width="8%"/>
                                    <fo:table-column column-width="10%"/>
                                    <fo:table-column column-width="10%"/>
                                    <fo:table-column column-width="8%"/>
                                    <fo:table-column column-width="12%"/>
                                </xsl:otherwise>
                            </xsl:choose>
                            <fo:table-body>
                                <xsl:for-each select="//DetallesItems/Item">
                                    <fo:table-row xsl:use-attribute-sets="LineaSutilBottom">
                                        <xsl:choose>
                                            <xsl:when test="$TipoDocumento = '04'">
                                                <fo:table-cell padding-top="1mm" padding-bottom="1mm"><fo:block text-align="center" color=""><xsl:value-of select="CodigoPLU"/></fo:block></fo:table-cell>
                                                <fo:table-cell padding-top="1mm" padding-bottom="1mm" padding-left="2mm"><fo:block text-align="left" color=""><xsl:value-of select="Descripcion"/></fo:block></fo:table-cell>
                                                <fo:table-cell padding-top="1mm" padding-bottom="1mm"><fo:block text-align="center" font-weight=""><xsl:value-of select="Cantidad"/></fo:block></fo:table-cell>
                                            </xsl:when>
                                            <xsl:otherwise>
                                                <fo:table-cell padding-top="1mm" padding-bottom="1mm"><fo:block text-align="center" color=""><xsl:value-of select="CodigoPLU"/></fo:block></fo:table-cell>
                                                <fo:table-cell padding-top="1mm" padding-bottom="1mm" padding-left="2mm"><fo:block text-align="left" color=""><xsl:value-of select="Descripcion"/></fo:block></fo:table-cell>
                                                <fo:table-cell padding-top="1mm" padding-bottom="1mm"><fo:block text-align="center" font-weight=""><xsl:value-of select="Cantidad"/></fo:block></fo:table-cell>
                                                <fo:table-cell padding-top="1mm" padding-bottom="1mm" padding-right="1mm"><fo:block text-align="right" color=""><xsl:call-template name="IsZero">
                                                                    <xsl:with-param name="valor" select="PrecioUnitario"/>
                                                                    <xsl:with-param name="decimales" select="2"/>
                                                                </xsl:call-template></fo:block></fo:table-cell>
                                                <fo:table-cell padding-top="1mm" padding-bottom="1mm" padding-right="1mm"><fo:block text-align="right" color=""><xsl:call-template name="IsZero">
                                                                    <xsl:with-param name="valor" select="DescuentoMonto"/>
                                                                    <xsl:with-param name="decimales" select="2"/>
                                                                </xsl:call-template></fo:block></fo:table-cell>
                                                <fo:table-cell padding-top="1mm" padding-bottom="1mm"><fo:block text-align="center" color=""><xsl:choose>
                                                            <xsl:when test="CodigoImpuesto='E'">(E)</xsl:when>
                                                            <xsl:otherwise><xsl:value-of select="CodigoImpuesto"/></xsl:otherwise>
                                                        </xsl:choose></fo:block></fo:table-cell>
                                                <fo:table-cell padding-top="1mm" padding-bottom="1mm"><fo:block text-align="right" padding-right="2mm" font-weight="" color=""><xsl:call-template name="IsZero">
                                                            <xsl:with-param name="valor" select="PrecioItem"/>
                                                            <xsl:with-param name="decimales" select="2"/>
                                                        </xsl:call-template></fo:block></fo:table-cell>
                                            </xsl:otherwise>
                                        </xsl:choose>
                                    </fo:table-row>
                                </xsl:for-each>
                            </fo:table-body>
                        </fo:table>
                    </fo:block>

                    <fo:block keep-with-previous.within-page="always" keep-together.within-page="always" space-before.minimum="0.1cm" space-before.optimum="30cm" space-before.maximum="30cm" padding-top="0mm">

                        <xsl:choose>
                            <xsl:when test="$TipoDocumento = '04'">
                                 <fo:block xsl:use-attribute-sets="EstiloBordesRedondeados" padding-left="2mm" padding-right="2mm" padding-top="2mm" padding-bottom="2mm">
                                    <fo:block-container>
                                        <fo:block font-size="7pt" font-weight="bold" color="" text-transform="uppercase" padding-bottom="2mm">Observaciones de Entrega</fo:block>
                                        <fo:block color="#475569"><xsl:value-of select="//InfoAdicional/Info[Campo='Observaciones']/Valor"/></fo:block>
                                    </fo:block-container>
                                 </fo:block>
                                 <fo:block margin-top="2.5mm" font-size="10pt" font-weight="bold" text-align="center" color="#FF0000">SIN DERECHO A CRÉDITO FISCAL</fo:block>
                                 <xsl:if test="//Anulacion != ''">
                                        <fo:block border-top-style="solid"  border-top-width="0.5pt" border-top-color="#FF0000" border-bottom-style="solid" border-bottom-width="0.5pt" border-bottom-color="#FF0000" padding-top="2mm" padding-bottom="2mm" margin-bottom="1mm">
                                            <fo:block font-weight="bold" color="#FF0000">Fecha anulación:&#160;<fo:inline font-weight="normal" color="#000000"><xsl:value-of select="//Anulacion/FechaAnulacion"/></fo:inline></fo:block>
                                            <fo:block font-weight="bold" color="#FF0000">Motivo de la anulación:&#160;<fo:inline font-weight="normal" color="#000000"><xsl:value-of select="//Anulacion/MotivoAnulacion"/></fo:inline></fo:block>
                                        </fo:block>
                                    </xsl:if>
                            </xsl:when>

                            <xsl:otherwise>

                               <xsl:variable name="MonedaIzquierda">
                                    <xsl:choose>
                                        <xsl:when test="//Encabezado/IdentificacionDocumento/Moneda !='USD'">USD</xsl:when>
                                        <xsl:otherwise>BS</xsl:otherwise>
                                    </xsl:choose>
                                </xsl:variable>

                                <xsl:variable name="MonedaDerecha">
                                    <xsl:choose>
                                        <xsl:when test="//Encabezado/IdentificacionDocumento/Moneda !='USD'">BS</xsl:when>
                                        <xsl:otherwise>USD</xsl:otherwise>
                                    </xsl:choose>
                                </xsl:variable>

                                <fo:table table-layout="fixed" width="100%">
                                    <fo:table-column column-width="31%"/> <fo:table-column column-width="1%"/>  <fo:table-column column-width="33%"/> <fo:table-column column-width="2%"/>  <fo:table-column column-width="33%"/> 
                                    <fo:table-body>
                                        <!-- <fo:table-row>
                                               <fo:table-cell number-columns-spanned="2"> <fo:block/></fo:table-cell>
                                                <fo:table-cell>
                                                    <fo:block font-size="7pt" font-weight="bold" text-align="right" padding-bottom="1.5mm" color="#0B2341">
                                                    Tasa B.C.V a la fecha de emisión: 
                                                    <xsl:call-template name="IsZero4Decimales">
                                                        <xsl:with-param name="valor"
                                                            select="//Encabezado/TotalesOtraMoneda/TipoCambio"/>
                                                        <xsl:with-param name="decimales"
                                                                        select="4"/>
                                                    </xsl:call-template> / USD
                                                    </fo:block>
                                                </fo:table-cell>
                                                 <fo:table-cell number-columns-spanned="2"> <fo:block/></fo:table-cell>
                                        </fo:table-row> -->
                                        <fo:table-row>
                                            
                                            <fo:table-cell display-align="before">
                                                <fo:block padding-top="1.5mm" padding-right="2mm">
                                                    <fo:block font-size="7pt" font-weight="bold" color="#000000" text-transform="uppercase" padding-bottom="2mm">Notas y Comentarios</fo:block>
                                                    <fo:block font-size="7.5pt" text-align="justify" padding-bottom="1.5mm" wrap-option="wrap" color="#475569">
                                                        <xsl:value-of select="//InfoAdicional/Info[Campo='Observaciones']/Valor"/>
                                                    </fo:block>
                                                </fo:block>
                                                <xsl:if test="//Anulacion != ''">
                                                    <fo:block border-top-style="solid"  border-top-width="0.5pt" border-top-color="#D32F2F" border-bottom-style="solid" border-bottom-width="0.5pt" border-bottom-color="#D32F2F" padding-top="2mm" padding-bottom="2mm" margin-bottom="1mm">
                                                        <fo:block font-weight="bold" color="#D32F2F">Fecha anulación:&#160;<fo:inline font-weight="normal" color="#000000"><xsl:value-of select="//Anulacion/FechaAnulacion"/></fo:inline></fo:block>
                                                        <fo:block font-weight="bold" color="#D32F2F">Motivo de la anulación:&#160;<fo:inline font-weight="normal" color="#000000"><xsl:value-of select="//Anulacion/MotivoAnulacion"/></fo:inline></fo:block>
                                                    </fo:block>
                                                </xsl:if>
                                            </fo:table-cell>
                                            
                                            <fo:table-cell><fo:block/></fo:table-cell>

                                            <fo:table-cell display-align="after" border-left-style="solid" border-left-width="1pt" border-left-color="#000000" padding-left="2mm">
                                                <fo:block>
                                                    <xsl:choose>
                                                        <xsl:when test="//TotalesOtraMoneda">
                                                            <fo:table table-layout="fixed" width="100%">
                                                                <fo:table-column column-width="55%"/>
                                                                <fo:table-column column-width="10%"/>
                                                                <fo:table-column column-width="35%"/>
                                                            <fo:table-body>
                                                                <xsl:call-template name="FilaTotal"><xsl:with-param name="Etiqueta" select="'Subtotal'"/><xsl:with-param name="Moneda" select="$MonedaIzquierda"/><xsl:with-param name="Valor"><xsl:choose><xsl:when test="$MonedaIzquierda ='USD'"><xsl:choose><xsl:when test="//Encabezado/TotalesOtraMoneda/TotalDescuento &gt; 0"><xsl:value-of select="//Encabezado/TotalesOtraMoneda/SubtotalAntesDescuento"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/TotalesOtraMoneda/Subtotal"/></xsl:otherwise></xsl:choose></xsl:when><xsl:otherwise><xsl:choose><xsl:when test="//Encabezado/Totales/TotalDescuento &gt; 0"><xsl:value-of select="//Encabezado/Totales/SubtotalAntesDescuento"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/Totales/Subtotal"/></xsl:otherwise></xsl:choose></xsl:otherwise></xsl:choose></xsl:with-param></xsl:call-template>
                                                                    <xsl:call-template name="FilaTotal"><xsl:with-param name="Etiqueta" select="'Descuento'"/><xsl:with-param name="Moneda" select="$MonedaIzquierda"/><xsl:with-param name="Valor"><xsl:choose><xsl:when test="//Encabezado/IdentificacionDocumento/Moneda !='USD'"><xsl:value-of select="//Encabezado/TotalesOtraMoneda/TotalDescuento"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/Totales/TotalDescuento"/></xsl:otherwise></xsl:choose></xsl:with-param></xsl:call-template>
                                                                    <xsl:call-template name="FilaTotal"><xsl:with-param name="Etiqueta" select="'Exento'"/><xsl:with-param name="Moneda" select="$MonedaIzquierda"/><xsl:with-param name="Valor"><xsl:choose><xsl:when test="//Encabezado/IdentificacionDocumento/Moneda !='USD'"><xsl:value-of select="//Encabezado/TotalesOtraMoneda/MontoExentoTotal"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/Totales/MontoExentoTotal"/></xsl:otherwise></xsl:choose></xsl:with-param></xsl:call-template>
                                                                    <xsl:call-template name="FilaTotal"><xsl:with-param name="Etiqueta" select="'Base Imponible G'"/><xsl:with-param name="Moneda" select="$MonedaIzquierda"/><xsl:with-param name="Valor"><xsl:choose><xsl:when test="//Encabezado/IdentificacionDocumento/Moneda !='USD'"><xsl:value-of select="//Encabezado/TotalesOtraMoneda/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='G']/BaseImponibleImp"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/Totales/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='G']/BaseImponibleImp"/></xsl:otherwise></xsl:choose></xsl:with-param></xsl:call-template>
                                                                    <xsl:call-template name="FilaTotal"><xsl:with-param name="Etiqueta" select="'Alícuota IVA (16.00%)'"/><xsl:with-param name="Moneda" select="$MonedaIzquierda"/><xsl:with-param name="Valor"><xsl:choose><xsl:when test="//Encabezado/IdentificacionDocumento/Moneda !='USD'"><xsl:value-of select="//Encabezado/TotalesOtraMoneda/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='G']/ValorTotalImp"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/Totales/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='G']/ValorTotalImp"/></xsl:otherwise></xsl:choose></xsl:with-param></xsl:call-template>
                                                                    <xsl:choose>
                                                                        <xsl:when test="//Totales/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='IGTF'] !='' or //TotalesOtraMoneda/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='IGTF'] !=''">
                                                                            <xsl:call-template name="FilaTotal"><xsl:with-param name="Etiqueta" select="'Base Imponible IGTF'"/><xsl:with-param name="Moneda" select="$MonedaIzquierda"/><xsl:with-param name="Valor"><xsl:choose><xsl:when test="//Encabezado/IdentificacionDocumento/Moneda !='USD'"><xsl:value-of select="//Encabezado/TotalesOtraMoneda/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='IGTF']/BaseImponibleImp"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/Totales/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='IGTF']/BaseImponibleImp"/></xsl:otherwise></xsl:choose></xsl:with-param></xsl:call-template>
                                                                            <xsl:call-template name="FilaTotal"><xsl:with-param name="Etiqueta" select="'Alícuota IGTF (3.00%)'"/><xsl:with-param name="Moneda" select="$MonedaIzquierda"/><xsl:with-param name="Valor"><xsl:choose><xsl:when test="//Encabezado/IdentificacionDocumento/Moneda !='USD'"><xsl:value-of select="//Encabezado/TotalesOtraMoneda/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='IGTF']/ValorTotalImp"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/Totales/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='IGTF']/ValorTotalImp"/></xsl:otherwise></xsl:choose></xsl:with-param></xsl:call-template>
                                                                        </xsl:when>
                                                                        <xsl:otherwise>
                                                                        </xsl:otherwise>
                                                                    </xsl:choose>
                                                                    <xsl:call-template name="FilaTotalPrincipal"><xsl:with-param name="Etiqueta" select="'Total a Pagar'"/><xsl:with-param name="Moneda" select="$MonedaIzquierda"/><xsl:with-param name="Valor"><xsl:choose><xsl:when test="//Encabezado/IdentificacionDocumento/Moneda !='USD'"><xsl:value-of select="//Encabezado/TotalesOtraMoneda/TotalAPagar"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/Totales/TotalAPagar"/></xsl:otherwise></xsl:choose></xsl:with-param></xsl:call-template>
                                                                </fo:table-body>
                                                            </fo:table>
                                                        </xsl:when>
                                                        <xsl:otherwise> </xsl:otherwise>
                                                    </xsl:choose>
                                                </fo:block>
                                            </fo:table-cell>
                                            
                                            <fo:table-cell><fo:block/></fo:table-cell>

                                           <fo:table-cell display-align="after">
                                                <xsl:choose>
                                                <xsl:when test="//TotalesOtraMoneda">
                                                    <fo:block font-size="7.5pt" text-align="right" padding-bottom="3mm" color="#000000">
                                                        <fo:inline font-weight="bold">TASA B.C.V. DE EMISIÓN:&#160;</fo:inline><xsl:call-template name="IsZero4Decimales">
                                                                                                                                            <xsl:with-param name="valor"
                                                                                                                                                select="//TotalesOtraMoneda/TipoCambio"/>
                                                                                                                                            <xsl:with-param name="decimales"
                                                                                                                                                            select="4"/>
                                                                                                                                        </xsl:call-template> / USD
                                                    </fo:block>
                                                </xsl:when>
                                                <xsl:otherwise></xsl:otherwise>
                                            </xsl:choose>
                                                <fo:block>
                                                    <fo:table table-layout="fixed" width="100%">
                                                        <fo:table-column column-width="55%"/>
                                                        <fo:table-column column-width="10%"/>
                                                        <fo:table-column column-width="35%"/>
                                                        <fo:table-body>
                                                            <xsl:call-template name="FilaTotal"><xsl:with-param name="Etiqueta" select="'Subtotal'"/><xsl:with-param name="Moneda" select="$MonedaDerecha"/><xsl:with-param name="Valor"><xsl:choose><xsl:when test="$MonedaDerecha ='USD'"><xsl:choose><xsl:when test="//Encabezado/TotalesOtraMoneda/TotalDescuento &gt; 0"><xsl:value-of select="//Encabezado/TotalesOtraMoneda/SubtotalAntesDescuento"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/TotalesOtraMoneda/Subtotal"/></xsl:otherwise></xsl:choose></xsl:when><xsl:otherwise><xsl:choose><xsl:when test="//Encabezado/Totales/TotalDescuento &gt; 0"><xsl:value-of select="//Encabezado/Totales/SubtotalAntesDescuento"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/Totales/Subtotal"/></xsl:otherwise></xsl:choose></xsl:otherwise></xsl:choose></xsl:with-param></xsl:call-template>
                                                            <xsl:call-template name="FilaTotal"><xsl:with-param name="Etiqueta" select="'Descuento'"/><xsl:with-param name="Moneda" select="$MonedaDerecha"/><xsl:with-param name="Valor"><xsl:choose><xsl:when test="//Encabezado/IdentificacionDocumento/Moneda !='USD'"><xsl:value-of select="//Encabezado/Totales/TotalDescuento"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/TotalesOtraMoneda/TotalDescuento"/></xsl:otherwise></xsl:choose></xsl:with-param></xsl:call-template>
                                                            <xsl:call-template name="FilaTotal"><xsl:with-param name="Etiqueta" select="'Exento'"/><xsl:with-param name="Moneda" select="$MonedaDerecha"/><xsl:with-param name="Valor"><xsl:choose><xsl:when test="//Encabezado/IdentificacionDocumento/Moneda !='USD'"><xsl:value-of select="//Encabezado/Totales/MontoExentoTotal"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/TotalesOtraMoneda/MontoExentoTotal"/></xsl:otherwise></xsl:choose></xsl:with-param></xsl:call-template>
                                                            <xsl:call-template name="FilaTotal"><xsl:with-param name="Etiqueta" select="'Base Imponible G'"/><xsl:with-param name="Moneda" select="$MonedaDerecha"/><xsl:with-param name="Valor"><xsl:choose><xsl:when test="//Encabezado/IdentificacionDocumento/Moneda !='USD'"><xsl:value-of select="//Encabezado/Totales/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='G']/BaseImponibleImp"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/TotalesOtraMoneda/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='G']/BaseImponibleImp"/></xsl:otherwise></xsl:choose></xsl:with-param></xsl:call-template>
                                                            <xsl:call-template name="FilaTotal"><xsl:with-param name="Etiqueta" select="'Alícuota IVA (16.00%)'"/><xsl:with-param name="Moneda" select="$MonedaDerecha"/><xsl:with-param name="Valor"><xsl:choose><xsl:when test="//Encabezado/IdentificacionDocumento/Moneda !='USD'"><xsl:value-of select="//Encabezado/Totales/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='G']/ValorTotalImp"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/TotalesOtraMoneda/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='G']/ValorTotalImp"/></xsl:otherwise></xsl:choose></xsl:with-param></xsl:call-template>
                                                            <xsl:choose>
                                                                <xsl:when test="//Totales/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='IGTF'] !='' or //TotalesOtraMoneda/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='IGTF'] !=''">
                                                                    <xsl:call-template name="FilaTotal"><xsl:with-param name="Etiqueta" select="'Base Imponible IGTF'"/><xsl:with-param name="Moneda" select="$MonedaDerecha"/><xsl:with-param name="Valor"><xsl:choose><xsl:when test="//Encabezado/IdentificacionDocumento/Moneda !='USD'"><xsl:value-of select="//Encabezado/Totales/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='IGTF']/BaseImponibleImp"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/TotalesOtraMoneda/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='IGTF']/BaseImponibleImp"/></xsl:otherwise></xsl:choose></xsl:with-param></xsl:call-template>
                                                                    <xsl:call-template name="FilaTotal"><xsl:with-param name="Etiqueta" select="'Alícuota IGTF (3.00%)'"/><xsl:with-param name="Moneda" select="$MonedaDerecha"/><xsl:with-param name="Valor"><xsl:choose><xsl:when test="//Encabezado/IdentificacionDocumento/Moneda !='USD'"><xsl:value-of select="//Encabezado/Totales/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='IGTF']/ValorTotalImp"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/TotalesOtraMoneda/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='IGTF']/ValorTotalImp"/></xsl:otherwise></xsl:choose></xsl:with-param></xsl:call-template>
                                                                </xsl:when>
                                                                <xsl:otherwise>
                                                                </xsl:otherwise>
                                                            </xsl:choose>
                                                            <xsl:call-template name="FilaTotalPrincipal"><xsl:with-param name="Etiqueta" select="'Total a Pagar'"/><xsl:with-param name="Moneda" select="$MonedaDerecha"/><xsl:with-param name="Valor"><xsl:choose><xsl:when test="//Encabezado/IdentificacionDocumento/Moneda !='USD'"><xsl:value-of select="//Encabezado/Totales/TotalAPagar"/></xsl:when><xsl:otherwise><xsl:value-of select="//Encabezado/TotalesOtraMoneda/TotalAPagar"/></xsl:otherwise></xsl:choose></xsl:with-param></xsl:call-template>
                                                        </fo:table-body>
                                                    </fo:table>
                                                </fo:block>
                                            </fo:table-cell>
                                        </fo:table-row>
                                        <fo:table-row>
                                            <fo:table-cell number-columns-spanned="5">
                                                 <fo:block margin-top="2mm" padding-bottom="2mm" font-size="6.5pt" text-align="justify" color="#546E7A">
                                                    <xsl:choose>
                                                        <xsl:when test="//Encabezado/IdentificacionDocumento/TipoDocumento = '04'">
                                                            <fo:block font-size="10pt" font-weight="bold" text-align="center" color="#D32F2F">SIN DERECHO A CRÉDITO FISCAL</fo:block>
                                                            <!-- <xsl:choose>
                                                                <xsl:when test="//GuiaDespacho/EsGuiaDespacho != '1'">
                                                                    <fo:block>Este pago estará sujeto al cobro adicional del 3% del Impuesto a las Grandes Transacciones Financieras (IGTF), de conformidad con la Providencia Administrativa SNAT/2022/000013 publicada en la G.O.N 42.339 del 17-03-2022, en caso de ser cancelado en divisas. No aplica en pago en Bs.</fo:block>
                                                                    <fo:block padding-top="1mm">Este documento se expresa en <xsl:choose><xsl:when test="//IdentificacionDocumento/Moneda = 'USD'"> Dólares Americanos</xsl:when> <xsl:otherwise>Bolívares</xsl:otherwise></xsl:choose> con su equivalente en <xsl:choose><xsl:when test="//IdentificacionDocumento/Moneda = 'USD'">Bolívares</xsl:when><xsl:otherwise>Dólares Americanos</xsl:otherwise></xsl:choose>, al tipo de cambio corriente del mercado a la fecha de su emisión, según lo establecido en el articulo 13 numeral 14 de la Providencia Administrativa SNAT /2011/0071 (..) en concordancia con el artículo 128  de la Ley del Banco Central de Venezuela (BCV); artículo 25 de la Ley que establece el Impuesto al Valor Agregado (IVA) y 38 del Reglamento General de la Ley que establece el Impuesto al Valor Agregado (RLIVA).</fo:block>
                                                                </xsl:when>
                                                                <xsl:otherwise>
                                                                
                                                                </xsl:otherwise>
                                                            </xsl:choose>                                     -->
                                                        </xsl:when>
                                                        <xsl:otherwise>
                                                            <xsl:choose>
                                                                <xsl:when test="//Imprenta/ColetillaIGTF !=''">
                                                                    <fo:block><xsl:value-of select="//Imprenta/ColetillaIGTF"/></fo:block>
                                                                </xsl:when>
                                                                <xsl:otherwise>
                                                                    <xsl:choose>
                                                                        <xsl:when test="//Totales/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='IGTF'] !='' or //TotalesOtraMoneda/ImpuestosSubtotal/ImpuestoSubtotal[CodigoTotalImp='IGTF'] !=''">
                                                                            <fo:block>Este pago estará sujeto al cobro adicional del 3% del Impuesto a las Grandes Transacciones Financieras (IGTF), de conformidad con la Providencia Administrativa SNAT/2022/000013 publicada en la G.O.N 42.339 del 17-03-2022, en caso de ser cancelado en divisas. No aplica en pago en Bs.</fo:block>
                                                                        </xsl:when>
                                                                        <xsl:otherwise>
                                                                        </xsl:otherwise>
                                                                    </xsl:choose>
                                                                </xsl:otherwise>
                                                            </xsl:choose>    
                                                                <xsl:choose>
                                                                    <xsl:when test="//TotalesOtraMoneda">
                                                                        <fo:block padding-top="1mm">Este documento se expresa en <xsl:choose><xsl:when test="//IdentificacionDocumento/Moneda = 'USD'"> Dólares Americanos</xsl:when> <xsl:otherwise>Bolívares</xsl:otherwise></xsl:choose> con su equivalente en <xsl:choose><xsl:when test="//IdentificacionDocumento/Moneda = 'USD'">Bolívares</xsl:when><xsl:otherwise>Dólares Americanos</xsl:otherwise></xsl:choose>, al tipo de cambio corriente del mercado a la fecha de su emisión, según lo establecido en el articulo 13 numeral 14 de la Providencia Administrativa SNAT /2011/0071 (..) en concordancia con el artículo 128  de la Ley del Banco Central de Venezuela (BCV); artículo 25 de la Ley que establece el Impuesto al Valor Agregado (IVA) y 38 del Reglamento General de la Ley que establece el Impuesto al Valor Agregado (RLIVA).</fo:block>
                                                                    </xsl:when>
                                                                    <xsl:otherwise>
                                                                    </xsl:otherwise>
                                                                </xsl:choose>
                                                        </xsl:otherwise>
                                                    </xsl:choose>
                                                </fo:block>
                                            </fo:table-cell>
                                        </fo:table-row>
                                    </fo:table-body>
                                </fo:table>
                            </xsl:otherwise>
                        </xsl:choose>
                    </fo:block>
                </fo:flow>
            </fo:page-sequence>
        </fo:root>
    </xsl:template>

     <xsl:template name="FilaTotal">
        <xsl:param name="Etiqueta"/>
        <xsl:param name="Moneda"/>
        <xsl:param name="Valor"/>
        <fo:table-row>
            <fo:table-cell padding-top="0.4mm" padding-bottom="0.4mm"><fo:block font-weight="bold" font-size="7pt" color=""><xsl:value-of select="$Etiqueta"/></fo:block></fo:table-cell>
            <fo:table-cell padding-top="0.4mm" padding-bottom="0.4mm"><fo:block text-align="left" font-size="7pt" color=""><xsl:value-of select="$Moneda"/></fo:block></fo:table-cell>
            <fo:table-cell padding-top="0.4mm" padding-bottom="0.4mm"><fo:block text-align="right" font-size="7.5pt" color="">
                <xsl:choose>
                    <xsl:when test="$Valor > 0.00">
                        <xsl:value-of select="format-number($Valor, '###.##0,00','customFormat')"/>
                    </xsl:when>
                    <xsl:otherwise>
                        0,00
                    </xsl:otherwise>
                </xsl:choose>
            </fo:block></fo:table-cell>
        </fo:table-row>
    </xsl:template>

     <xsl:template name="FilaTotalPrincipal">
        <xsl:param name="Etiqueta"/>
        <xsl:param name="Moneda"/>
        <xsl:param name="Valor"/>
        <fo:table-row>
            <fo:table-cell padding-top="1.5mm" padding-bottom="1.2mm" border-top-style="solid" border-top-width="1.5pt" border-top-color="#000000"><fo:block font-weight="bold" font-size="9pt" color="#000000"><xsl:value-of select="$Etiqueta"/></fo:block></fo:table-cell>
            <fo:table-cell padding-top="1.5mm" padding-bottom="1.2mm" border-top-style="solid" border-top-width="1.5pt" border-top-color="#000000"><fo:block text-align="left" font-weight="bold" font-size="9pt" color="#000000"><xsl:value-of select="$Moneda"/></fo:block></fo:table-cell>
            <fo:table-cell padding-top="1.5mm" padding-bottom="1.2mm" border-top-style="solid" border-top-width="1.5pt" border-top-color="#000000"><fo:block text-align="right" font-weight="bold" font-size="9pt" color="#000000">
                <xsl:choose>
                    <xsl:when test="$Valor > 0.00">
                        <xsl:value-of select="format-number($Valor, '###.##0,00','customFormat')"/>
                    </xsl:when>
                    <xsl:otherwise>
                         0,00
                    </xsl:otherwise>
                </xsl:choose>
            </fo:block></fo:table-cell>
        </fo:table-row>
    </xsl:template>

</xsl:stylesheet>