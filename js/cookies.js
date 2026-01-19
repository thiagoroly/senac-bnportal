
function getCookie(name){var start=document.cookie.indexOf(name+"=");var len=start+name.length+1;if((!start)&&(name!=document.cookie.substring(0,name.length)))
return'';if(start==-1)
return'';var end=document.cookie.indexOf(";",len);if(end==-1)
end=document.cookie.length;return unescape(document.cookie.substring(len,end));}
function setCookie(name,value){var cookieString=name+"="+escape(value)+";path=/";document.cookie=cookieString;}
function delCookie(name){if(getCookie(name)){var cookieString=name+"=;path=/;expires=Thu, 01-Jan-70 00:00:01 GMT";document.cookie=cookieString;}}