function getURLParam(strParamName, vhref) {
    var strReturn = '';
    if (vhref == null) {
        var strHref = window.location.href;
    } else {
        var strHref = vhref;
    }
    if (strParamName == null) {
        var idx = document.URL.indexOf('?');
        strReturn = document.URL.substring(idx, document.URL.length);
    } else {
        if (strHref.indexOf('?') > -1) {
            var strQueryString = strHref.substr(strHref.indexOf('?')).toLowerCase();
            if (strQueryString.indexOf('#') > 0) {
                var strQueryString = strQueryString.substr(0, strQueryString.indexOf('#')).toLowerCase();
            }
            var aQueryString = strQueryString.split('&');
            for (var iParam = 0; iParam < aQueryString.length; iParam++) {
                if (aQueryString[iParam].indexOf(strParamName + '=') > -1) {
                    var aParam = aQueryString[iParam].split('=');
                    strReturn = aParam[1];
                    break;
                }
            }
        }
    }
    var strReplaceAll = strReturn;
    var intIndexOfMatch = strReplaceAll.indexOf('+');
    while (intIndexOfMatch != -1) {
        strReplaceAll = strReplaceAll.replace('+', ' ')
        intIndexOfMatch = strReplaceAll.indexOf('+');
    }
    return strReplaceAll;
}

function getURLParamList(strParamName, vhref) {
    var strReturn = new Array();
    if (!vhref) {
        var strHref = window.location.href;
    } else {
        var strHref = vhref;
    }
	strHref = unescape(strHref);
	
    if (strHref.indexOf('?') > -1) {
        var strQueryString = strHref.substr(strHref.indexOf('?'));
        if (strQueryString.indexOf('#') > 0) {
            var strQueryString = strQueryString.substr(0, strQueryString.indexOf('#'));
        }
        var aQueryString = strQueryString.split('&');
        for (var iParam = 0; iParam < aQueryString.length; iParam++) {
            if (aQueryString[iParam].indexOf(strParamName + '[]=') > -1) {
                var aParam = aQueryString[iParam].split('[]=');
                strReturn.push(aParam[1].replaceAll('+', ' ').toString());
            }
        }
    }
    return strReturn;
}

function verificaView(strView) {
    var teste = getURLParam('acao');
    var result = '';
    if ((strView == null) || (strView == '')) {
        if ((teste == 'busca')) {
            result = 'vbibltit0';
        } else {
            if (teste == 'dados_completos') {
                result = 'vbibltit1';
            } else {
                result = strView;
            }
        }
    } else {
        result = strView;
    }
    return result;
}

function getUrl() {
    if (document.URL.indexOf('?') != -1) {
        return document.URL.substring(0, document.URL.indexOf('?'));
    } else {
        if (document.URL.indexOf('#') != -1) {
            return document.URL.substring(0, document.URL.indexOf('#'));
        } else {
            return document.URL;
        }
    }
}