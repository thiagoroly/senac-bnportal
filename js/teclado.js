
function onKeyPress(evt){var asciiF5=116;var asciiF12=123;var bRet=true;window.status='';var oEvent=(window.event)?window.event:evt;var nKeyCode=oEvent.keyCode?oEvent.keyCode:oEvent.which?oEvent.which:void 0;var bIsFunctionKeyF5=false;var bIsFunctionKeyF12=false;if(oEvent.charCode==null||oEvent.charCode==0){bIsFunctionKeyF5=(nKeyCode==asciiF5);bIsFunctionKeyF12=(nKeyCode==asciiF12)}
try{if(bIsFunctionKeyF5){bRet=false;try{oEvent.returnValue=false;oEvent.cancelBubble=true;if(document.all){oEvent.keyCode=0;}else{oEvent.preventDefault();oEvent.stopPropagation();}
window.status=msg;}catch(ex){ctygNextPag(aBackXml[qtdBack],aBackView[qtdBack],aBackDivResp[qtdBack],false,aBackCarredado[qtdBack],aBackCarredando[qtdBack]);}}}
catch(e){}
if(bIsFunctionKeyF12){if(monitorCty.isClosed()){monitorCty.open();}else{monitorCty.close();}}
return bRet;}
function initTeclado(){Event.observe(document,'keydown',onKeyPress);}