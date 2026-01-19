
function doGetPage(i){if(i){if((i<qtdBack)||(i>qtdBack)){qtdBack=i;var xml=aBackXml[qtdBack];var view=aBackView[qtdBack];var funcCarregado=aBackCarredado[qtdBack];var funcCarregando=aBackCarredando[qtdBack];var divResp=aBackDivResp[qtdBack];carregaPagina(xml,view,divResp,funcCarregado,funcCarregando);}}}
var PageHolderHandler={ashtml:function(result){setContent(result);}}
function PageLocator(propertyToUse,dividingCharacter){this.propertyToUse=propertyToUse;this.defaultQS=1;this.dividingCharacter=dividingCharacter;}
PageLocator.prototype.getLocation=function(){return eval(this.propertyToUse);}
PageLocator.prototype.getHash=function(){var url=this.getLocation();if(url.indexOf(this.dividingCharacter)>-1){var url_elements=url.split(this.dividingCharacter);return url_elements[url_elements.length-1];}else{return this.defaultQS;}}
PageLocator.prototype.getHref=function(){var url=this.getLocation();var url_elements=url.split(this.dividingCharacter)
return url_elements[0];}
PageLocator.prototype.makeNewLocation=function(new_qs){return this.getHref()+this.dividingCharacter+new_qs;}
function AjaxIframesFixer(iframeid){this.iframeid=iframeid;if($('ajaxnav')){this.locator=new PageLocator("document.frames['"+this.iframeid+"'].getLocation()","?hash=");this.windowlocator=new PageLocator("window.location.href","#");this.timer=new Timer(this);this.delayInit();}}
AjaxIframesFixer.prototype.delayInit=function(){this.timer.setTimeout("checkBookmark",100,"");}
AjaxIframesFixer.prototype.checkBookmark=function(){window.location=this.windowlocator.makeNewLocation(this.locator.getHash());this.checkWhetherChanged(0);}
AjaxIframesFixer.prototype.checkWhetherChanged=function(location){if(this.locator.getHash()!=location){doGetPage(this.locator.getHash());window.location=this.windowlocator.makeNewLocation(this.locator.getHash());}
this.timer.setTimeout("checkWhetherChanged",200,this.locator.getHash());}
function AjaxUrlFixer(){this.locator=new PageLocator("window.location.href","#");this.timer=new Timer(this);this.checkWhetherChanged(0);}
AjaxUrlFixer.prototype.checkWhetherChanged=function(location){if(this.locator.getHash()!=location){doGetPage(this.locator.getHash());}
this.timer.setTimeout("checkWhetherChanged",200,this.locator.getHash());}
function setContent(new_content){if(!document.getElementById||!document.getElementsByTagName)return;var container=$("container");container.innerHTML=new_content;}
function FixBackAndBookmarking(){if(!document.getElementById||!document.getElementsByTagName)return;if(document.iframesfix){fix=new AjaxIframesFixer('ajaxnav');}else{fix=new AjaxUrlFixer();}}
function initBackButton(){var detect=navigator.userAgent.toLowerCase();if(detect.indexOf("msie")>-1)document.iframesfix=true;if(document.iframesfix){var windowlocator=new PageLocator("window.location.href","#");$('IEnavigator').innerHTML="<iframe onload='FixBackAndBookmarking()' id='ajaxnav' name='ajaxnav' src="+$('dir_xsl').value+"'IEnavigator.html?hash="+windowlocator.getHash()+"' style='display: none;'></iframe>";}else{window.location.href='#0';FixBackAndBookmarking();}}