function makeMessagesIndex(){
	$$('label[message]').each(function(el){
		if (el.nodeName == 'LABEL'){
			
			el.up().replaceChild( document.createTextNode( message[el.getAttribute('message')] ), el );
		}
	})
}
/*
function makeMessages(){
	$$('label[message]', 'option[message]', 'span[message]', 'input[message]').each(function(el){
		if (el.nodeName == 'LABEL'){
			
			el.up().replaceChild( document.createTextNode( message[el.getAttribute('message')] ), el );
		}else
		if (el.nodeName == 'OPTION'){
			
			el.innerHTML = message[el.getAttribute('message')];
		}else
		if (el.nodeName == 'SPAN'){
			
			el.setAttribute( 'title', message[el.getAttribute('message')] ); 
			el.setAttribute( 'alt', message[el.getAttribute('message')] );	
		}else
		if (el.nodeName == 'INPUT'){
			
			var type = el.getAttribute('type');
			if (type == "reset" || type == "submit" || type == "button") {
				
				el.setAttribute( 'value', message[el.getAttribute('message')] );	
			}else
			if (type == "image") {
				
				el.setAttribute( 'title', message[el.getAttribute('message')] ); 
				el.setAttribute( 'alt', message[el.getAttribute('message')] );
			}	
		}
		el.removeAttribute('message');
	});
}
*/

function makeMessages(request){
	
	$A(request.getElementsByTagName('label')).each(function(el){
		if (el.getAttribute('message')) {
			el.parentNode.replaceChild( request.createTextNode( message[el.getAttribute('message')] ), el );
		}			
	});
	$A(request.getElementsByTagName('option')).each(function(el){
		if (el.getAttribute('message')) {
			el.appendChild(request.createTextNode( message[el.getAttribute('message')] ));
			el.removeAttribute('message');
		}			
	});
	var xslAttrs = request.getElementsByTagName('attribute');
	if (xslAttrs && xslAttrs.length == 0) {
		xslAttrs = request.getElementsByTagName('xsl:attribute');
	} 
	$A(xslAttrs).each(function(el){
		if (el.getAttribute('name') == 'message' && el.parentNode.getAttribute('name') == 'option') {
			el.parentNode.replaceChild( request.createTextNode( message[el.firstChild.data] ), el );
		}			
	});
	$A(request.getElementsByTagName('span')).each(function(el){
		if (el.getAttribute('message')) {
			el.setAttribute( 'title', message[el.getAttribute('message')] ); 
			el.setAttribute( 'alt', message[el.getAttribute('message')] );
			el.removeAttribute('message');
		}			
	});
	var type = '';
	$A(request.getElementsByTagName('input')).each(function(el){
		if (el.getAttribute('message')) {
			type = el.getAttribute('type');
			if (type == "reset" || type == "submit" || type == "button") {
				el.setAttribute('value', message[el.getAttribute('message')]);
			}
			else 
			if (type == "image") {
				el.setAttribute('title', message[el.getAttribute('message')]);
				el.setAttribute('alt', message[el.getAttribute('message')]);
			}
			el.removeAttribute('message');
		}
	});

}