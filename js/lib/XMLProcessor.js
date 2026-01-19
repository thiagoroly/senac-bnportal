
function makeMessagesJQuery(request){
	
	request.find('label[message]').each(function(){
		var el = jQuery(this);
		el.replaceWith( document.createTextNode( message[el.attr('message')] ) )
	});
	
	request.find('option[message]').each(function(){
		var el = jQuery(this);
		el.text( message[el.attr('message')] )
		el.removeAttr('message');
	});
	
	request.find('span[message]').each(function(){
		var el = jQuery(this);
		el.attr('title', message[el.attr('message')]);
		el.attr('alt', message[el.attr('message')]);
		el.removeAttr('message');
	});
	
	
	request.find('input[type="image"][message]').each(function(){
		var el = jQuery(this);
		el.attr('title', message[el.attr('message')]);
		el.attr('alt', message[el.attr('message')]);
		el.removeAttr('message');
	});
	
	request.find('input[type="reset"][message],input[type="submit"][message],input[type="button"][message]').each(function(){
		var el = jQuery(this);
		el.attr('value', message[el.attr('message')]);
		el.removeAttr('message');
	});
}

UTF8 = {
	encode: function(s){
		for(var c, i = -1, l = (s = s.split("")).length, o = String.fromCharCode; ++i < l;
			s[i] = (c = s[i].charCodeAt(0)) >= 127 ? o(0xc0 | (c >>> 6)) + o(0x80 | (c & 0x3f)) : s[i]
		);
		return s.join("");
	},
	decode: function(s){
		for(var a, b, i = -1, l = (s = s.split("")).length, o = String.fromCharCode, c = "charCodeAt"; ++i < l;
			((a = s[i][c](0)) & 0x80) &&
			(s[i] = (a & 0xfc) == 0xc0 && ((b = s[i + 1][c](0)) & 0xc0) == 0x80 ?
			o(((a & 0x03) << 6) + (b & 0x3f)) : o(128), s[++i] = "")
		);
		return s.join("");
	}
};

//	var processor = new XMLProcessor({
//		renderTo: 'container',
//		xml: {
//			base: '',
//			url: 'xml.xml',
//			onFailure: function(url){
//				alert('xml erro '+url)
//			}
//		},
//		xslt: {
//			base: 'templates/',
//			url: 'xslt.xsl',
//			onFailure: function(url){
//				alert('xsl erro '+url)
//			}
//		},
//		onSuccess: function(){
//			alert('foi')
//		},
//		onTransformError: function( urlXml, urlXslt, erro ){
//			alert( urlXml+' - '+urlXslt+' - '+erro )
//		}
//	});

XSLTCache = function(){
	
	this.list = [];
		
}

XSLTCache.DEBUG = false;
XSLTCache.prototype = {
	
	add: function( url, xslt ) {
		
		if (!XSLTCache.DEBUG) {
			this.list[url] = xslt;
		}
	},
	get: function( url ) {
		
		return this.list[url];
	},
	exists: function( url ) {
		
		return !XSLTCache.DEBUG && this.list[url];
	}
}
 
XMLProcessor = function( conf ){
	
	conf = conf||{};
	
	if (!conf.xml && !conf.xml.base && !conf.xml.url) {
		throw "XMLProcessor.xml is not defined";
	}
	if (!conf.xslt && !conf.xslt.base && !conf.xslt.url) {
		throw "XMLProcessor.urlxslt is not defined";
	}
	if (!conf.renderTo) {
		throw "XMLProcessor.renderTo is not defined";
	}
	this.attempts = 0;
	
	/*if (isChrome) {
	
		var sourceUrl = conf.xml.base + conf.xml.url;
		var stylesheetUrl = conf.xslt.url;
		stylesheetUrl = stylesheetUrl.replace(/\.xsl.*$/, '');
		
		var parameters = null;
		var url = sourceUrl;
		
		if (url.indexOf('?') > -1) {
			parameters = url.substr( url.indexOf('?')+1, url.length );
			url = url.substr( 0, url.indexOf('?') );
		}
		
		if (conf.xml.onBeforeLoad) {
			conf.xml.onBeforeLoad();
		}
		if (conf.xslt.onBeforeLoad) {
			conf.xslt.onBeforeLoad();
		}
		
		var params = parameters.toQueryParams();
			
		// Defini o xsl para executar o onload
		// var xsl  = params.xsl||params.view;
		
		if (params.view != stylesheetUrl) {
			if (params.xsl != stylesheetUrl) {
				params.xsl = stylesheetUrl;
			}
		}
		params.xml = 2;
		parameters = Object.toQueryString(params)
		
		new Ajax.Request( url, {
			method: 'post',
			parameters: parameters,
			//encoding: 'iso-8856-1',
			onSuccess: function( request ){
				
				if ((typeof conf.renderTo) != 'object') {
					if (document.getElementById(conf.renderTo)) {
						conf.renderTo = document.getElementById(conf.renderTo);	
					}						
				}
				
				var html = jQuery(request.responseText);
				makeMessagesJQuery(html);
				jQuery(conf.renderTo).html( html );
				
				if (conf.xml.onLoad) {
					conf.xslt.onLoad(url);
				}
				if (conf.xslt.onLoad) {
					conf.xslt.onLoad(url);
				}
				
				if (conf.onSuccess) {
					conf.onSuccess( request.responseXML?request.responseXML:this.parse( request.responseText ) );
				}
				
			}.bind(this),
			onFailure: function(){
				
				if (conf.onFailure) {
					conf.onFailure( url )	
				}
			}
		});
	
	} else {*/

		this.loadXML(conf.xml, {
			onBeforeLoad : conf.xml.onBeforeLoad,
			onLoad       : conf.xml.onLoad,
			onSuccess    : function() {
				
				this.loadXSLT(conf.xslt, {
					onBeforeLoad : conf.xslt.onBeforeLoad,
					onLoad       : conf.xslt.onLoad,
					onSuccess    : function() {
				
						if ((typeof conf.renderTo) != 'object') {
							if (document.getElementById(conf.renderTo)) {
								conf.renderTo = document.getElementById(conf.renderTo);	
							}						
						}
						
						try {
						
							this.transform(conf.renderTo);
							if (conf.onSuccess) {
								conf.onSuccess();	
							}	
						} catch(e) {
							
							if (conf.onTransformError) {
								conf.onTransformError( conf.xml.base+conf.xml.url, conf.xslt.base+conf.xslt.url, e.message );	
							}
						}	
						
					}.bind(this),
					onFailure: conf.xslt.onFailure
				});  
				
			}.bind(this),
			onFailure: conf.xml.onFailure 	
		});
//	}

};

XMLProcessor.xsltCache = new XSLTCache();
XMLProcessor.MSXML = ["Msxml2.DOMDocument.6.0", "Msxml2.DOMDocument.5.0", "Msxml2.DOMDocument.4.0", "Msxml2.DOMDocument.3.0", "MSXML2.DOMDocument", "Microsoft.XMLDOM"];
XMLProcessor.prototype = {
		
    getXML: function(){
        return this.xml
    },
    getXSLT: function(){
        return this.xslt
    },
    loadXML: function(url, conf){
        
		conf = conf||{};
		
        this.loadDocument(url.base+url.url, {
			onBeforeLoad : conf.onBeforeLoad,
			onLoad       : conf.onLoad,
			onSuccess    : function( xml ) {
				
				this.xml = xml;
	        	
	        	if (conf.onSuccess){
	        		conf.onSuccess();
	        	}	
				
			}.bind(this),
			onFailure: conf.onFailure
		});
    },
    loadXSLT: function(url, conf){

		conf = conf||{};
		
		if (XMLProcessor.xsltCache.exists( url.url )) {
		
			this.xslt = XMLProcessor.xsltCache.get( url.url );
			
			if (conf.onSuccess) {
				conf.onSuccess();
			}
			
		} else {
			
			this.loadDocument(url.base+url.url, {
				onBeforeLoad : conf.onBeforeLoad,
				onLoad       : conf.onLoad,
				onSuccess    : function( xslt ){
	
					this.xslt = xslt;
		        	
					this.loadIncludes( url.base, {
						onSuccess: function(){
							
							makeMessages(this.xslt);

							XMLProcessor.xsltCache.add( url.url, this.xslt );

							if (conf.onSuccess) {
								conf.onSuccess();
							}							
						}.bind(this),
						onFailure: conf.onFailure
					});
					
				}.bind(this),
				onFailure: conf.onFailure
			});
		}   
    },
	/**
	 * Somente para chrome e safari
	 * É para ser usado depois do loadXSLT
	 * @param {Element} include
	 */
	loadIncludes: function(urlBase, conf) {
		
		conf = conf||{};
		
		var includes = this.xslt.getElementsByTagName('include');
		if (includes && includes.length == 0) {
			includes = this.xslt.getElementsByTagName('xsl:include');
		}
				
		//if ((isChrome || isSafari) && includes.length > 0) {
		if (includes.length > 0) {
			
			var urlInc = includes[0].getAttribute('href')+'?vrs='+$('versao').value;
			
			if (XMLProcessor.xsltCache.exists(urlInc)) {
			
				var docInc = XMLProcessor.xsltCache.get(urlInc);
									
				this.loadTemplates( docInc, includes[0] );
				
				this.loadIncludes( urlBase, conf );					
			} 
			else {
				
				this.loadDocument( urlBase + urlInc, {
					onSuccess: function( docInc ) {
						
						makeMessages(docInc);

						XMLProcessor.xsltCache.add( urlInc, docInc );
						
						this.loadTemplates( docInc, includes[0] );
						
						this.loadIncludes( urlBase, conf );		
						
					}.bind(this),
					onFailure: conf.onFailure 			
				});
			}	
				
			
		} else {
			
			if (conf.onSuccess){
        		conf.onSuccess();
        	}
			
		}
	},
	loadTemplates: function( docInc, nodeInc ){

		var t, templates, node;
		
		templates = docInc.getElementsByTagName('template');
		if (templates && templates.length == 0) {
			templates = docInc.getElementsByTagName('xsl:template');
		}
		
		for (t = 0; t < templates.length; t++) {

			node = templates[t];
			if (this.xslt.importNode) {
				node = this.xslt.importNode( node, true );
			}else{
				node = node.cloneNode(true);
			}			
			this.xslt.lastChild.insertBefore( node, nodeInc );
		}
		
		this.xslt.lastChild.removeChild( nodeInc );
		
	},
	loadDocument: function(url, conf){
    	
		function _time(){
			dt = new Date();
		    t = dt.getMinutes() + "" + dt.getSeconds() + "" + dt.getMilliseconds();
		    return t;
		}
		
		//url = this.encodeURI( url );
		url = url + (url.indexOf('?')==-1?'?':'&') + 'time='+_time();		
		
		conf = conf||{};
		if (conf.onBeforeLoad) {
			conf.onBeforeLoad(url);
		}
		
		var parameters = null;
		
		if (url.indexOf('?') > -1) {
			parameters = url.substr( url.indexOf('?')+1, url.length );
			url = url.substr( 0, url.indexOf('?') );
		}
		//davidson
		new Ajax.Request( url, {
			method: (/\.xsl$/.test(url)?'get':'post'),
			parameters: parameters,
			//encoding: 'iso-8856-1',
			onSuccess: function( request ){
				
				if (conf.onLoad) {
					conf.onLoad(url);
				}
				if (conf.onSuccess) {
					conf.onSuccess( request.responseXML?request.responseXML:this.parse( request.responseText ) );
				}
			}.bind(this),
			onFailure: function(){
				
				if (conf.onFailure) {
					conf.onFailure( url )	
				}
			}
		});
		
    },
    transform: function(target){
		if (!target) {
			return;
		}
		
		function _sleep(milliSeconds){
			var startTime = new Date().getTime(); // get the current time
			while (new Date().getTime() < startTime + milliSeconds); // hog cpu
		}
		
		// FF, Safari, Chrome etc
        if (typeof (XSLTProcessor) != "undefined") {
		
			var processor = new XSLTProcessor();
			if (processor.importStylesheet) {
				
				try {
				    var ver = parseInt(navigator.appVersion.match( /Chrome\/(\d{2,3})/ )[1]);
						if( ver >= 65 ) {   // chrome bug workaround
							var parser = new DOMParser();
							this.xslt = parser.parseFromString( this.xslt.documentElement.outerHTML, "application/xml" );
							this.xml = parser.parseFromString( this.xml.documentElement.outerHTML, "application/xml" );
						}
					} catch( e ) {
					}
				
				
				
            	processor.importStylesheet(this.xslt);
			}
			try{
				var doc;	
				if (processor.transformToFragment)
            		doc = processor.transformToFragment(this.xml, document);
				if (target) {
					target.innerHTML = '';
					if (target.appendChild){
						target.appendChild(doc);
					}				
				}	
			}catch(e){
				var msg = e.message;
				if (this.attempts > 3 || (e.message.indexOf('NS_ERROR_ILLEGAL_VALUE') == -1 && e.message.indexOf('transformToFragment') == -1)){
					throw msg;
				}else{
					this.attempts++;
					try {
						_sleep(100);
						this.transform(target);
					} catch(e) {
						throw {
							message: msg
						};
					}
				}				
			}				
        }
        else 
		// IE6, IE7, IE8, IE9
		if (typeof (this.xml.transformNode) != "undefined") {
			target.innerHTML = this.xml.transformNode(this.xslt)
        }
		// >= IE10
		else {
			try { 
			
				var xslt = new ActiveXObject("Msxml2.XSLTemplate");
				var xslDoc = new ActiveXObject("Msxml2.FreeThreadedDOMDocument");
				// Fix bug IE11
				if (isIE10 || isIE11) {
					var list = this.xslt.querySelectorAll(':empty:not(input):not(br):not(img)');
					for (i=0; i < list.length; i++) {
						if (list[i].tagName.indexOf('xsl:') == -1) {
							//console.log(list[i].tagName);
							list[i].appendChild(document.createTextNode(''));
						}
					}
				}
				xslDoc.loadXML(this.serialize(this.xslt));
				xslt.stylesheet = xslDoc;
				var xslProc = xslt.createProcessor();
				xslProc.input = this.xml;
				xslProc.transform();
				target.innerHTML = xslProc.output
								   // Fix bug IE10 IE11
								   .replace(/\&\#xA\;/g, '');
				
			}
			catch (e) {
				throw {
					message: e.message
				};
				//alert("The type [XSLTProcessor] and the function [XmlDocument.transformNode] are not supported by this browser, can't transform XML document to HTML string!");
			}
        }
    },	
    decode: function(str){
        str = str.replace(/&amp;/g, '&');
        str = str.replace(/&lt;/g, '<');
        str = str.replace(/&gt;/g, '>');
        str = str.replace(/&quot;/g, '"');
        str = str.replace(/&#039;/g, '\'');
        return str
    },
    encode: function(str){
        str = str.replace(/&/g, '&amp;');
        str = str.replace(/</g, '&lt;');
        str = str.replace(/>/g, '&gt;');
        str = str.replace(/"/g, '&quot;');
        str = str.replace(/'/g, '&apos;');
        return str
    },
    serialize: function(xml, encode){
        if (window.XMLSerializer) {
            serializer = new XMLSerializer();
            str = serializer.serializeToString(xml);
            return encode ? this.encode(str) : str
        }
        else 
            if (typeof(xml.xml || xml.outerHTML) == 'string') {
                var str = xml.xml || xml.outerHTML;
                return encode ? this.encode(str) : str
            }
    },
    parse: function(str){
        //str = this.decode(str);
		var xml;
        if (window.DOMParser) {
			var parser = new DOMParser();
			xml = parser.parseFromString(str, "text/xml")
		}
		else 
			if (window.ActiveXObject) {
			
				if (isIE && str.indexOf('xsl:stylesheet') > 0) {
					xml = new ActiveXObject("MSXML2.DOMDocument");
					xml.async = false;
					xml.loadXML(UTF8.encode(str))
				}
				else {
					xml = new ActiveXObject("Microsoft.XMLDOM");
					xml.async = false;
					xml.loadXML(str)
				}
			}
		return xml
    },
    createDocument: function(){
        var doc;
        if (document.implementation && document.implementation.createDocument) {
            doc = document.implementation.createDocument("", "", null)
        }
        else 
            if (window.ActiveXObject) {
                for (var i = 0; i < XMLProcessor.MSXML.length; i++) {
                    try {
                        doc = new ActiveXObject(XMLProcessor.MSXML[i])
                    } 
                    catch (e) {
                    }
                }
            }
        return doc
    },
    find: function(query){
        if (typeof this.xml.selectNodes != 'undefined') {
            return this.xml.selectNodes(query)
        }
        else 
            if (document.implementation.hasFeature('XPath', '3.0')) {
                var nodes = [];
                var resolver = this.xml.createNSResolver(this.xml.documentElement);
                var items = this.xml.evaluate(query, this.xml, resolver, XPathResult.ORDERED_NODE_SNAPSHOT_TYPE, null);
                for (var i = 0; i < items.snapshotLength; i++) {
                    nodes[i] = items.snapshotItem(i)
                }
                return nodes
            }
            else {
                return []
            }
    }
}