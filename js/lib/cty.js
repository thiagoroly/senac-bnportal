cty = {
    getTime: function() {
        var dt = new Date();
        return dt.getMinutes() + "" + dt.getSeconds() + "" + dt.getMilliseconds();
    },
    windowOpen: function(url, name, width, height) {
        if (!width) {
            width = 800;
        }
        if (!height) {
            height = 600;
        }
        window.open(url, name, 'status=no, width=' + width + ', height=' + height);
    },
    move2TopPage: function() {
        if (document.documentElement.scrollTop) {
            document.documentElement.scrollTop = 0
        } else if (document.body.scrollTop) {
            document.body.scrollTop = 0
        }
    }
};
Object.extend(String.prototype, {
    trim: function() {
        return this.replace(/^\s*/, "").replace(/\s*$/, "");
    },
    replaceAll: function(token, newtoken) {
        var string = this;
        while (string.indexOf(token) != -1) {
            string = string.replace(token, newtoken);
        }
        return string;
    },
    fixQuote: function() {
        var value = this;
        return value.replace(/“|”/g, '"');
    },
    fixEscape: function() {
        var value = this;
        value = escape(value);
        try {
            value = escape(decodeURIComponent(value))
        } catch (e) {}
        return value;
    },
    toQueryParams: function(separator) {
        var match = this.strip().match(/([^?#]*)(#.*)?$/);
        if (!match) return {};
        return match[1].split(separator || '&').inject({}, function(hash, pair) {
            if ((pair = pair.split('='))[0]) {
                var key = unescape(pair.shift()),
                    value = pair.length > 1 ? pair.join('=') : pair[0];
                if (value != undefined) value = unescape(value);
                if (key in hash) {
                    if (!Object.isArray(hash[key])) hash[key] = [hash[key]];
                    hash[key].push(value);
                } else hash[key] = value;
            }
            return hash;
        });
    },
    clearAccent: function() {
        var ComAcento = ['à', 'á', 'ã', 'ä', 'â', 'À', 'Á', 'Ã', 'Ä', 'Â', 'è', 'é', 'ë', 'ê', 'È', 'É', 'Ë', 'Ê', 'ì', 'í', 'ï', 'î', 'Ì', 'Í', 'Ï', 'Î', 'ò', 'ó', 'õ', 'ö', 'ô', 'Ò', 'Ó', 'Õ', 'Ö', 'Ô', 'ù', 'ú', 'ü', 'û', 'Ù', 'Ú', 'Ü', 'Û', 'ç', 'Ç', 'ñ', 'Ñ'];
        var SemAcento = ['a', 'a', 'a', 'a', 'a', 'A', 'A', 'A', 'A', 'A', 'e', 'e', 'e', 'e', 'E', 'E', 'E', 'E', 'i', 'i', 'i', 'i', 'I', 'I', 'I', 'I', 'o', 'o', 'o', 'o', 'o', 'O', 'O', 'O', 'O', 'O', 'u', 'u', 'u', 'u', 'U', 'U', 'U', 'U', 'c', 'C', 'n', 'N'];
        var letra = '';
        var result = '';
        for (var i = 0; i <= this.length - 1; i++) {
            letra = this.substring(i, i + 1);
            if (ComAcento.indexOf(letra) != -1) {
                letra = SemAcento[ComAcento.indexOf(letra)];
            }
            result = result + letra;
        }
        return result;
    }
});
Object.extend(Function.prototype, {
    sequence: function(newFn, scope) {
        var origFn = this;
        if (!Object.isFunction(newFn)) {
            return origFn;
        } else {
            return function() {
                var retval = origFn.apply(this || window, arguments);
                newFn.apply(scope || this || window, arguments);
                return retval;
            };
        }
    }
});
Object.extend(Hash.prototype, (function() {
    function encodeURI(uri) {
        var str = uri;
        (str.match(/[àáãäâÀÁÃÄÂèéëêÈÉËÊìíïîÌÍÏÎòóõöôÒÓÕÖÔùúüûÙÚÜÛçÇºª\/"+ ]/g) || []).each(function(chr) {
            str = str.replace(chr, '%' + chr.charCodeAt().toString(16).toUpperCase());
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
                var key = encodeURI(pair.key),
                    values = pair.value;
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
var check = function(regex) {
        return regex.test(navigator.userAgent.toLowerCase());
    },
    isStrict = document.compatMode == "CSS1Compat",
    version = function(is, regex) {
        var m;
        return (is && (m = regex.exec(navigator.userAgent.toLowerCase()))) ? parseFloat(m[1]) : 0;
    },
    docMode = document.documentMode,
    isOpera = check(/opera/),
    isOpera10_5 = isOpera && check(/version\/10\.5/),
    isChrome = check(/\bchrome\b/),
    isWebKit = check(/webkit/),
    isSafari = !isChrome && check(/safari/),
    isSafari2 = isSafari && check(/applewebkit\/4/),
    isSafari3 = isSafari && check(/version\/3/),
    isSafari4 = isSafari && check(/version\/4/),
    isSafari5_0 = isSafari && check(/version\/5\.0/),
    isSafari5 = isSafari && check(/version\/5/),
    isIE = !isOpera && (check(/msie/) || check(/trident/)),
    isIE7 = isIE && ((check(/msie 7/) && docMode != 8 && docMode != 9 && docMode != 10) || docMode == 7),
    isIE8 = isIE && ((check(/msie 8/) && docMode != 7 && docMode != 9 && docMode != 10) || docMode == 8),
    isIE9 = isIE && ((check(/msie 9/) && docMode != 7 && docMode != 8 && docMode != 10) || docMode == 9),
    isIE10 = isIE && ((check(/msie 10/) && docMode != 7 && docMode != 8 && docMode != 9) || docMode == 10),
    isIE11 = isIE && ((check(/trident\/7\.0/) && docMode != 7 && docMode != 8 && docMode != 9 && docMode != 10) || docMode == 11),
    isIE55 = isIE && check(/msie 5\.5/);
isIE6 = isIE && check(/msie 6/), isGecko = !isWebKit && !isIE && check(/gecko/), isGecko3 = isGecko && check(/rv:1\.9/), isGecko4 = isGecko && check(/rv:2\.0/), isGecko5 = isGecko && check(/rv:5\./), isGecko10 = isGecko && check(/rv:10\./), isFF3_0 = isGecko3 && check(/rv:1\.9\.0/), isFF3_5 = isGecko3 && check(/rv:1\.9\.1/), isFF3_6 = isGecko3 && check(/rv:1\.9\.2/), isWindows = check(/windows|win32/), isMac = check(/macintosh|mac os x/), isLinux = check(/linux/), scrollbarSize = null, chromeVersion = version(true, /\bchrome\/(\d+\.\d+)/), firefoxVersion = version(true, /\bfirefox\/(\d+\.\d+)/), ieVersion = version(isIE, /msie (\d+\.\d+)/), operaVersion = version(isOpera, /version\/(\d+\.\d+)/), safariVersion = version(isSafari, /version\/(\d+\.\d+)/), webKitVersion = version(isWebKit, /webkit\/(\d+\.\d+)/), isSecure = /^https/i.test(window.location.protocol);
Ajax.getTransport = function() {
    return Try.these(function() {
        return new XMLHttpRequest()
    }, function() {
        return new ActiveXObject('Msxml2.XMLHTTP')
    }, function() {
        return new ActiveXObject('Microsoft.XMLHTTP')
    }, function() {
        return new ActiveXObject("MSXML2.DOMDocument")
    }) || false;
};
Ajax.Response.prototype.initialize = function(request) {
    this.request = request;
    var transport = this.transport = request.transport,
        readyState = this.readyState = transport.readyState;
    if ((readyState > 2 && !Prototype.Browser.IE) || readyState == 4) {
        this.status = this.getStatus();
        this.statusText = this.getStatusText();
        this.responseText = String.interpret(transport.responseText);
        this.headerJSON = this._getHeaderJSON();
    }
    if (readyState == 4) {
        var xml = transport.responseXML;
        if (Object.isUndefined(xml)) {
            this.responseXML = Prototype.Browser.IE ? transport : null;
        } else {
            this.responseXML = xml;
        }
        this.responseJSON = this._getResponseJSON();
    }
};
Ajax.AutocompleterXmlXsl = Class.create();
Object.extend(Object.extend(Ajax.AutocompleterXmlXsl.prototype, Autocompleter.Base.prototype), {
    initialize: function(element, update, url, options) {
        this.baseInitialize(element, update, options);
        this.options.asynchronous = true;
        this.options.onComplete = this.onComplete.bind(this);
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
        if (this.options.defaultParams)
            this.options.parameters += '&' + this.options.defaultParams;
        xmlXslToHtml(this.url + '&' + this.options.parameters, 'vbiblexp0', this.idUpdate, false, function() {
            if ($(this.idUpdate).innerHTML != '') {
                this.updateChoices($(this.idUpdate).innerHTML);
            }
        }.bind(this));
    },
    markPrevious: function() {
        if (this.index > 0)
            this.index--
            else
                this.index = this.entryCount - 1;
        this.getEntry(this.index);
    },
    markNext: function() {
        if (this.index < this.entryCount - 1)
            this.index++
            else
                this.index = 0;
        this.getEntry(this.index);
    },
    onComplete: function(request) {}
});
Object.extend(Ajax.Request.prototype, {
    request: function(url) {
        this.url = url;
        this.method = this.options.method;
        var params = Object.isString(this.options.parameters) ? this.options.parameters : Object.toQueryString(this.options.parameters);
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
            try {
                this.transport.open(this.method.toUpperCase(), this.url, this.options.asynchronous);
            } catch (e) {
                this.transport.async = this.options.asynchronous;
                this.transport.load(this.url);
            }
            if (this.options.asynchronous) this.respondToReadyState.bind(this).defer(1);
            if (isGecko3) {
                this.transport.onload = this.transport.onerror = this.transport.onabort = this.onStateChange.bind(this);
            } else {
                this.transport.onreadystatechange = this.onStateChange.bind(this);
            }
            this.setRequestHeaders();
            this.body = this.method == 'post' ? (this.options.postBody || params) : null;
            this.transport.send(this.body);
            if (!this.options.asynchronous && this.transport.overrideMimeType)
                this.onStateChange();
        } catch (e) {
            this.dispatchException(e);
        }
    }
});
if (!window.ActiveXObject) {
    XMLHttpRequest.prototype.transformNode = function(objStylesheet) {
        var oProcessor = new XSLTProcessor();
        var xslStylesheet = objStylesheet.responseXML;
        oProcessor.importStylesheet(xslStylesheet);
        var oResultDom = oProcessor.transformToFragment(this.responseXML, document);
        return oResultDom;
    }
}
Function.prototype.createSequence = function(fcn, scope) {
    var __method = this;
    return (typeof fcn != 'function') ? this : function() {
        var retval = __method.apply(this || window, arguments);
        fcn.apply(scope || this || window, arguments);
        return retval;
    };
}
Sizzle.selectors.filters['visible'] = function(elem) {
    function test(e) {
        if (!e) {
            return true;
        }
        if (e.style.display == 'none') {
            return false;
        }
        return test(e.up(0));
    }
    return test(elem);
}
Event.observeOne = Event.observe;
Event.observe = function(elements, eventName, handler) {
    if (eventName instanceof Array) {
        $A(eventName).each(function(event) {
            if (elements instanceof Array) {
                $A(elements).each(function(element) {
                    Event.observeOne(element, event, handler);
                });
            } else {
                Event.observeOne(elements, event, handler);
            }
        });
    } else {
        if (elements instanceof Array) {
            $A(elements).each(function(element) {
                Event.observeOne(element, eventName, handler);
            });
        } else {
            Event.observeOne(elements, eventName, handler);
        }
    }
}