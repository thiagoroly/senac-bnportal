/*
 * objeto principal  
 */
cty = {
	
	getTime: function(){
		var dt = new Date();
		return dt.getMinutes() +""+ dt.getSeconds() +""+ dt.getMilliseconds();
	},
	
	windowOpen: function(url, name, width, height){
		if(!width){
			width = 800;
		}
		if(!height){
			height = 600;
		}
		window.open(url, name, 'status=no, width='+width+', height='+height);	
	},
	
	move2TopPage: function(){
		if (document.documentElement.scrollTop) {
	        document.documentElement.scrollTop = 0
	    }
	    else if (document.body.scrollTop) {
	        document.body.scrollTop = 0
	    }
	}
	
};

/**
 * Funções para objeto string
 */
Object.extend(String.prototype, {

	/**
	 * Função de timar string
	 */
	trim: function(){
	  return this.replace(/^\s*/, "").replace(/\s*$/, "");
	},
	
	/**
	 * Função de sunstituir varias ocorrencias
	 */
	replaceAll: function(token, newtoken) {
		var string = this;
		while (string.indexOf(token) != -1) {
	 		string = string.replace(token, newtoken);
		}
		return string;
	},
	
	/**
	 * Sebrescreve metodo padrao do prototipe para utilizar codificação iso
	 * @param {Object} separator
	 */
	toQueryParams: function(separator) {
		var match = this.strip().match(/([^?#]*)(#.*)?$/);
		if (!match) return { };
		
		return match[1].split(separator || '&').inject({ }, function(hash, pair) {
			if ((pair = pair.split('='))[0]) {
				var key = unescape(pair.shift()),
				value = pair.length > 1 ? pair.join('=') : pair[0];
				
				if (value != undefined) value = unescape(value);
				
				if (key in hash) {
					if (!Object.isArray(hash[key])) hash[key] = [hash[key]];
					hash[key].push(value);
				}
				else hash[key] = value;
			}
			return hash;
		});
	},
	
	/**
	 * Remove caracteres acentuados
	 */
	clearAccent: function(){
		
		var ComAcento = ['à','á','ã','ä','â','À','Á','Ã','Ä','Â','è','é','ë','ê','È','É','Ë','Ê','ì','í','ï','î','Ì','Í','Ï','Î','ò','ó','õ','ö','ô','Ò','Ó','Õ','Ö','Ô','ù','ú','ü','û','Ù','Ú','Ü','Û','ç','Ç','ñ','Ñ'];
		var SemAcento = ['a','a','a','a','a','A','A','A','A','A','e','e','e','e','E','E','E','E','i','i','i','i','I','I','I','I','o','o','o','o','o','O','O','O','O','O','u','u','u','u','U','U','U','U','c','C','n','N'];
		var letra     = '';
		var result    = '';
			
		for (var i=0; i <= this.length-1; i++) {
			
			letra = this.substring(i,i+1);
			if (ComAcento.indexOf(letra) != -1){
				
				letra = SemAcento[ComAcento.indexOf(letra)];
			}
			result = result + letra;
		}
		return result;
	}

});

/**
 * Funções para objeto function
 */
Object.extend(Function.prototype, {
	
	 sequence: function(newFn, scope) {
	 	var origFn = this; 
        if (!Object.isFunction(newFn)) {
            return origFn;
        }
        else {
            return function() {
                var retval = origFn.apply(this || window, arguments);
                newFn.apply(scope || this || window, arguments);
                return retval;
            };
        }
    }

});

/**
 * Funcções do objeto Hash
 */

Object.extend(Hash.prototype, (function(){
	
	function encodeURI(uri){
		var str = uri;
		(str.match(/[àáãäâÀÁÃÄÂèéëêÈÉËÊìíïîÌÍÏÎòóõöôÒÓÕÖÔùúüûÙÚÜÛçÇºª\/"+ ]/g)||[]).each(function(chr){
			str = str.replace(chr, '%'+chr.charCodeAt().toString(16).toUpperCase());	
		});
		return str;
	}
			
	function toQueryPair(key, value) {
		if (Object.isUndefined(value)) return key;
		return key + '=' + encodeURI(String.interpret(value));
	}
	
	return {
		toQueryString: function() {
			return this.inject([], function(results, pair) {
				var key = encodeURI(pair.key), values = pair.value;
				
				if (values && typeof values == 'object') {
					if (Object.isArray(values)) {
						var queryValues = [];
						for (var i = 0, len = values.length, value; i < len; i++) {
							value = values[i];
							queryValues.push(toQueryPair(key, value));
						}
						return results.concat(queryValues);
					}
				} else results.push(toQueryPair(key, values));
				return results;
			}).join('&');
		}
	}
		
		
})());


/**
 * Testes de browsers 
 */
check = function(r){
    return r.test(navigator.userAgent.toLowerCase());
}
DOC = document;
isStrict = DOC.compatMode == "CSS1Compat";
isOpera = check(/opera/);
isChrome = check(/\bchrome\b/);
isWebKit = check(/webkit/);
isSafari = !isChrome && check(/safari/);
isSafari2 = isSafari && check(/applewebkit\/4/); // unique to Safari 2
isSafari3 = isSafari && check(/version\/3/);
isSafari4 = isSafari && check(/version\/4/);
isIE = !isOpera && check(/msie/);
isIE7 = isIE && check(/msie 7/);
isIE8 = isIE && check(/msie 8/);
isIE9 = isIE && check(/msie 9/);
isIE10 = isIE && check(/msie 10/);
isIE55 = isIE && check(/msie 5\.5/);
isIE6 = isIE && !isIE7 && !isIE8 && !isIE9 && !isIE10 && !isIE55;
isGecko = !isWebKit && check(/gecko/);
isGecko2 = isGecko && check(/rv:1\.8/);
isGecko3 = isGecko && check(/rv:1\.9/);
isBorderBox = isIE && !isStrict;
isWindows = check(/windows|win32/);
isMac = check(/macintosh|mac os x/);
isAir = check(/adobeair/);
isLinux = check(/linux/);
check = null;

/**
 * Metodo estatico sobrescrito para reconhecer o objeto ActiveXObject("MSXML2.DOMDocument") no ie  
 * @override
 */
Ajax.getTransport = function() {
	return Try.these(
		function() {return new ActiveXObject("MSXML2.DOMDocument")},
		function() {return new XMLHttpRequest()},
		function() {return new ActiveXObject('Msxml2.XMLHTTP')},
		function() {return new ActiveXObject('Microsoft.XMLHTTP')}
	) || false;
};

/**
 * 
 * @param {Object} request
 */
Ajax.Response.prototype.initialize = function(request){
    this.request = request;
    var transport = this.transport = request.transport, readyState = this.readyState = transport.readyState;
   	
    if ((readyState > 2 && !Prototype.Browser.IE) || readyState == 4) {
        this.status = this.getStatus();
        this.statusText = this.getStatusText();
        this.responseText = String.interpret(transport.responseText);
        this.headerJSON = this._getHeaderJSON();
    }
    
    if (readyState == 4) {
        var xml = transport.responseXML;
		if (Object.isUndefined(xml)) {
			this.responseXML = Prototype.Browser.IE?transport:null;
		} else {			
			this.responseXML = xml;
		}
        //this.responseXML = Object.isUndefined(xml) ? null : xml;
        this.responseJSON = this._getResponseJSON();
    }
};

/**
 * Função de auto complete utilizando ajax com XML/XSL
 * @extends ScriptAculoUs Autocompleter.Base
 *
 */
Ajax.AutocompleterXmlXsl = Class.create();
Object.extend(Object.extend(Ajax.AutocompleterXmlXsl.prototype, Autocompleter.Base.prototype), {
    initialize: function(element, update, url, options){
        this.baseInitialize(element, update, options);
        this.options.asynchronous  = true;
		this.options.onComplete    = this.onComplete.bind(this);
		this.options.defaultParams = this.options.parameters || null;
        this.url = url;
        this.idUpdate = update;
		this.idElement = element;
    },
    
	getUpdatedChoices: function() {
		this.startIndicator();

		var entry = encodeURIComponent(this.options.paramName) + '=' +
		encodeURIComponent(this.getToken());

		this.options.parameters = this.options.callback ? this.options.callback(this.element, entry) : entry;

		if(this.options.defaultParams)
			this.options.parameters += '&' + this.options.defaultParams;

        xmlXslToHtml(this.url + '&' + this.options.parameters, 'vbiblexp0', this.idUpdate, false, function(){
			if ($(this.idUpdate).innerHTML != '') {
				this.updateChoices($(this.idUpdate).innerHTML);
			}
        }.bind(this));
	},
    
    markPrevious: function(){
        if (this.index > 0) 
            this.index--
        else 
            this.index = this.entryCount - 1;
        this.getEntry(this.index);
    },
    
    markNext: function(){
        if (this.index < this.entryCount - 1) 
            this.index++
        else 
            this.index = 0;
        this.getEntry(this.index);
    },
    
    onComplete: function(request){
    }
});


/**
 * 
 * @param {Object} url
 * @override
 */
Object.extend(Ajax.Request.prototype, {
	
    request: function(url) {
		
		this.url    = url;
		this.method = this.options.method;
		var params = Object.isString(this.options.parameters) ?
          this.options.parameters :
          Object.toQueryString(this.options.parameters);
		
		if (!['get', 'post'].include(this.method)) {
	      	params += (params ? '&' : '') + "_method=" + this.method;
	      	this.method = 'post';
	    }
		
		if (params && this.method === 'get') {
	      	this.url += (this.url.include('?') ? '&' : '?') + params;
	    }		
		
		this.parameters = params.toQueryParams();

		try {
			var response = new Ajax.Response(this);
			if (this.options.onCreate) this.options.onCreate(response);
			Ajax.Responders.dispatch('onCreate', this, response);
			
			
			try{
				this.transport.open(
					this.method.toUpperCase(), 
					this.url,
					this.options.asynchronous
				);	
			}catch(e){
				//this.transport.method = this.method.toUpperCase();
				//console.debug(this.transport);
				this.transport.async = this.options.asynchronous;
				this.transport.load(this.url);
			}
			
			if (this.options.asynchronous) this.respondToReadyState.bind(this).defer(1);
			
			/**
			 * Modificado pois estava dando erro no FF35
			 */
			if(isGecko3){
				this.transport.onload = this.transport.onerror = this.transport.onabort = this.onStateChange.bind(this);
			}else{
				this.transport.onreadystatechange = this.onStateChange.bind(this);	
			}
			
			
			this.setRequestHeaders();
			
			//this.transport.setRequestHeader('Content-Type','text/xml; charset=iso-8859-1');
			//this.transport.setRequestHeader('encoding','ISO-8859-1');
			
			this.body = this.method == 'post' ? (this.options.postBody || params) : null;
			this.transport.send(this.body);
			
			/* Force Firefox to handle ready state 4 for synchronous requests */
			if (!this.options.asynchronous && this.transport.overrideMimeType)
			this.onStateChange();
			
			}
		catch (e) {
			this.dispatchException(e);
		}
	}
});


/**
 * Metodo transformNode criado para compatibilizar com o existente 
 * no ie
 * @param {Object} objStylesheet
 */
if (!window.ActiveXObject) {
	XMLHttpRequest.prototype.transformNode = function(objStylesheet){
		var oProcessor = new XSLTProcessor();
		var xslStylesheet = objStylesheet.responseXML;
	    oProcessor.importStylesheet(xslStylesheet);
	    var oResultDom = oProcessor.transformToFragment(this.responseXML, document);
	    return oResultDom;	
	}
}


/**
 * create sequence 
 */
Function.prototype.createSequence = function(fcn, scope){
    var __method = this;
    return (typeof fcn != 'function') ?
	        this :
	        function(){
	            var retval = __method.apply(this || window, arguments);
	            fcn.apply(scope || this || window, arguments);
	            return retval;
	        };
}