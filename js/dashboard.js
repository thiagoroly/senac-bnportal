
function initDashboard(){alternaDashboard();}
function pegaData(){dt=new Date();t=dt.getMinutes()+""+dt.getSeconds()+""+dt.getMilliseconds();return t;}
function alternaDashboard(index){objList=eval($('dashboard_list').value);if(!index||index>objList.length-1){index=0;}
if(objList.length==0){alert(message.msg25)
return;}
obj=objList[index];var filtro='';if(obj.filter){filtro='&busca_codigos='+encodeURIComponent(obj.filter);}
xmlXslToHtml('?acao=lista&view='+obj.view+'&order='+obj.order+'&pagina_qta='+obj.qta+'&alias='+$('alias').value+filtro+'&time='+pegaData(),obj.xsl,'Resp',true,function(){document.title='BN Dashboard - '+obj.title;$('titulo').update(obj.title);setTimeout(function(){alternaDashboard(++index);},(obj.timeout<1)?1000:obj.timeout*1000);});}