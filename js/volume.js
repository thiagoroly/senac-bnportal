function findPos(obj) {
    var curleft = curtop = 0;
    if (obj.offsetParent) {
        curleft = obj.offsetLeft
        curtop = obj.offsetTop
        while (obj = obj.offsetParent) {
            curleft += obj.offsetLeft
            curtop += obj.offsetTop
        }
    }
    return [curleft, curtop];
}

function abrevolumes(elBotao) {
    var botao = $(elBotao);
    var div = botao.next('div');
	
    if (div) {
        if (div.style.display == "none") {
            div.style.position = "absolute";
            new Effect.toggle(div, 'blind');
            var x = findPos(botao)[0] + 20;
            var y = findPos(botao)[1] + 10;
            div.style.left = x + "px";
            div.style.top = y + "px";
        } else {
            new Effect.DropOut(div);
        }
    }
}

function onClickVerificaReserva(cod_acervo) {
    el = $('rsv' + cod_acervo);
    var loading = el.down('span');
    var input = el.down('input[type=image]');
    if (loading) {
        loading.show();
    }
    if (input) {
        input.src = $('dir_img').value + 'refReservarGray.gif';
        input.onclick = function() {};
    }
    if (el) {
        el.className = '';
        xmlXslToHtml('?acao=volumes&cod_acervo=' + cod_acervo + '&alias=' + $('alias').value, 'vbiblvol0', el.id, false, function() {
            el.down('input[type=image]').onclick();
        });
    }
}


function onClickVerificaSolicitacaoEmpBib(cod_acervo) {
    
    el = $('seb' + cod_acervo);
    var loading = el.down('span');
    var input = el.down('input[type=image]');
    if (loading) {
        loading.show();
    }
    if (el) {
        el.className = '';
        xmlXslToHtml('?acao=volumes_eeb&cod_acervo=' + cod_acervo + '&alias=' + $('alias').value, 'vbiblvol2', el.id, false, function() {
            el.down('input[type=image]').onclick();
        });
    }
}
