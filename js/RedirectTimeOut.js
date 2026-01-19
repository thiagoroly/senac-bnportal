
var RedirectTimeOut=Class.create();RedirectTimeOut.prototype={initialize:function(config){if(!config){throw('O objeto "RedirectTimeOut" não foi configurado corretamente');}
this.objTimeOut=null;this.conditional=config.conditional;this.minutes=config.minutes;this.onTimeOut=config.onTimeOut;if(this.conditional==undefined){throw('A propriedade "conditional" do objeto "RedirectTimeOut" nao foi definida');}
if(!this.conditional instanceof Function){throw('A propriedade "conditional" do objeto "RedirectTimeOut" deve ser uma função');}
if(!this.conditional()instanceof Boolean){throw('O retorno da propriedade "conditional" do objeto "RedirectTimeOut" deve ser boleano');}
if(this.minutes==undefined){throw('A propriedade "minutes" do objeto "RedirectTimeOut" nao foi definida');}
if(this.minutes<=1){throw('A propriedade "minutes" do objeto "RedirectTimeOut" deve ser maior/igual que um segundo');}
if(this.onTimeOut==undefined){throw('A propriedade "onTimeOut" do objeto "RedirectTimeOut" nao foi definida');}
if(!this.onTimeOut instanceof Function){throw('A propriedade "onTimeOut" do objeto "RedirectTimeOut" deve ser uma função');}
this.setObserves();},restart:function(){if(this.conditional()){if(this.objTimeOut){clearTimeout(this.objTimeOut);this.objTimeOut=null;}
this.objTimeOut=setTimeout(function(){if(this.onTimeOut){this.onTimeOut();}}.bind(this),1000*this.minutes);}},setObserves:function(){this.restart();['keypress','click','mouseover'].each(function(evento){Event.observe(window,evento,this.restart.bind(this));}.bind(this));}}
var redirectTimeOut;function initRedirectTimeOut(){var timeout=$('redirect_timeout').value;if(timeout>0){redirectTimeOut=new RedirectTimeOut({conditional:function(){return aBackView[qtdBack]!='consulta'&&qtdBack>0;},minutes:timeout*60,onTimeOut:function(){ctygNextPag(aBackXml[0],aBackView[0],aBackDivResp[0],true,aBackCarredado[0],aBackCarredando[0]);}});}}