
var campos = new Array(5);
var operadores = new Array(3);
var contCampos = new Array(100);
var contOp = new Array(100);
var qtdBuscas;
var qtdOperador;
function initConsulta(){
    qtdBuscas = 7
    qtdOperador = 1;
    contCampos[2] = 0;
    contCampos[3] = 1;
    contCampos[4] = 2;
    contCampos[5] = 3;
    contCampos[6] = 4;
    contOp[2] = 0;
    contOp[3] = 0;
    contOp[4] = 0;
    contOp[5] = 0;
    campos[0] = message.autor;
    campos[1] = message.titulo;
    campos[2] = message.editor;
    campos[3] = message.assunto;
    campos[4] = message.expressao;
    operadores[0] = message.e;
    operadores[1] = message.ou;
    operadores[2] = message.eNao;
}

function mudaCampoBusca(campo1, indCampo){
    if (contCampos[indCampo] >= 4) {
        contCampos[indCampo] = 0;
    }
    else {
        contCampos[indCampo] += 1;
    }
    $(campo1).innerHTML = campos[contCampos[indCampo]];
}

function mudaOperador(op1, indOp){
    if (contOp[indOp] >= 2) {
        contOp[indOp] = 0;
    }
    else {
        contOp[indOp] += 1;
    }
    $(op1).innerHTML = operadores[contOp[indOp]];
}

function limparCamposBusca(){
    var num = qtdBuscas;
    var i = num;
    while (i > 7) {
        delCampoBusca();
        i--;
    }
    i = 2;
    while ((i < 6)) {
        $("op" + i).innerHTML = operadores[0];
        contOp[i] = 0;
        i++;
    }
    i = 2;
    while (i < 7) {
        $("campo" + i).innerHTML = campos[i - 2];
        contCampos[6] = i - 2;
        i++;
    }
    initConsulta()
}

function delCampoBusca(){
    var num = qtdBuscas;
    var numOp = qtdOperador;
    var lnDel = $("linhaBusca" + (num - 1));
    var formConsulta = $("tbConsulta");
    formConsulta.removeChild(lnDel);
    var btnAddCampo = document.createElement('span');
    btnAddCampo.className = 'AddCampoBusca';
    btnAddCampo.innerHTML = '&nbsp;';
    btnAddCampo.title = message.msg1;
    btnAddCampo.alt = message.msg1;
    Event.observe(btnAddCampo, 'click', addCampoBusca);
    num--;
    numOp--;
    var ultimoComboOperador = $('ultimoComboOperador' + (numOp))
    ultimoComboOperador.innerHTML = "";
    ultimoComboOperador.appendChild(btnAddCampo);
    $("campoBusca" + (num - 1)).focus();
    if (num != 7) {
        var btnDelCampo = document.createElement('span');
        btnDelCampo.className = 'DelCampoBusca';
        btnDelCampo.innerHTML = '&nbsp;';
        btnDelCampo.title = message.msg1;
        btnDelCampo.alt = message.msg1;
        Event.observe(btnDelCampo, 'click', delCampoBusca);
        ultimoComboOperador.appendChild(btnDelCampo);
    }
    qtdBuscas = num;
    qtdOperador = numOp;
}

function addCampoBusca(){
    var num = qtdBuscas;
    var numOp = qtdOperador;
    var edtCampo = document.createElement('INPUT');
    edtCampo.type = 'text';
    edtCampo.id = 'campoBusca' + num;
    edtCampo.className = 'Edit';
    var cmbCampo = document.createElement('span');
    cmbCampo.id = 'campo' + num;
    cmbCampo.className = 'Combo';
    cmbCampo.innerHTML = message.expressao;
    cmbCampo.title = message.msg2;
    cmbCampo.alt = message.msg2;
    Event.observe(cmbCampo, 'click', function(){
        mudaCampoBusca("campo" + (num - 1), (num - 1))
    });
    var cmbCampoSeta = document.createElement('span');
    cmbCampoSeta.className = 'ComboSeta';
    cmbCampoSeta.innerHTML = '.';
    cmbCampoSeta.title = message.msg2;
    cmbCampoSeta.alt = message.msg2;
    Event.observe(cmbCampoSeta, 'click', function(){
        mudaCampoBusca("campo" + (num - 1), +(num - 1))
    });
    var cmbOp = document.createElement('span');
    cmbOp.id = 'op' + (num - 1);
    cmbOp.className = 'Combo';
    cmbOp.innerHTML = message.e;
    cmbOp.title = message.msg3;
    cmbOp.alt = message.msg3;
    Event.observe(cmbOp, 'click', function(){
        mudaOperador("op" + (num - 2), (num - 2))
    });
    var cmbOpSeta = document.createElement('span');
    cmbOpSeta.className = 'ComboSeta';
    cmbOpSeta.innerHTML = '.';
    cmbOpSeta.title = message.msg3;
    cmbOpSeta.alt = message.msg3;
    Event.observe(cmbOpSeta, 'click', function(){
        mudaOperador("op" + (num - 2), +(num - 2))
    });
    var btnAddCampo = document.createElement('span');
    btnAddCampo.className = 'AddCampoBusca';
    btnAddCampo.innerHTML = '&nbsp;';
    btnAddCampo.title = message.msg1;
    btnAddCampo.alt = message.msg1;
    Event.observe(btnAddCampo, 'click', addCampoBusca);
    var btnDelCampo = document.createElement('span');
    btnDelCampo.className = 'DelCampoBusca';
    btnDelCampo.innerHTML = '&nbsp;';
    btnDelCampo.title = message.msg4;
    btnDelCampo.alt = message.msg4;
    Event.observe(btnDelCampo, 'click', delCampoBusca);
    contCampos[num] = 4;
    contOp[num - 1] = 0;
    var tr1 = document.createElement('TR');
    tr1.id = "linhaBusca" + num;
    var td1 = document.createElement('TD');
    var td2 = document.createElement('TD');
    var td3 = document.createElement('TD');
    td1.align = "right";
    td1.setAttribute('nowrap', 'nowrap');
    td2.align = "center";
    td3.align = "left";
    td3.setAttribute('nowrap', 'nowrap');
    td2.appendChild(edtCampo);
    td3.id = 'ultimoComboOperador' + (numOp + 1);
    td1.appendChild(cmbCampo);
    td1.appendChild(cmbCampoSeta);
    tr1.appendChild(td1);
    tr1.appendChild(td2);
    tr1.appendChild(td3);
    var ultimoComboOperador = $('ultimoComboOperador' + numOp);
    ultimoComboOperador.innerHTML = "";
    ultimoComboOperador.appendChild(cmbOp);
    ultimoComboOperador.appendChild(cmbOpSeta);
    $('tbConsulta').appendChild(tr1);
    num++;
    numOp++;
    var atualComboOperador = $('ultimoComboOperador' + numOp);
    atualComboOperador.appendChild(btnAddCampo);
    atualComboOperador.appendChild(btnDelCampo);
    edtCampo.focus();
    qtdBuscas = num;
    qtdOperador = numOp;
}

function verificaUltimoVazio(idCampo){
    var i = idCampo + 1;
    var tem = 0;
    while (i < qtdBuscas) {
        if ($('campoBusca' + (i)).value != '') {
            tem = 1
        }
        i++;
    }
    if (tem) {
        return true;
    }
    else {
        return false;
    }
}

function getOp(idCampo){
    if (idCampo != (qtdBuscas - 1)) {
        if (verificaUltimoVazio(idCampo)) {
            switch (contOp[idCampo]) {
                case 0:
                    return ' ';
                    break;
                case 1:
                    return '+';
                    break;
                case 2:
                    return '^';
                    break;
            }
        }
        else {
            return '';
        }
    }
    else {
        return '';
    }
}

function getCampo(idCampo){
    switch (contCampos[idCampo]) {
        case 0:
            return '/AUTOR';
            break;
        case 1:
            return '/TITULO';
            break;
        case 2:
            return '/EDITOR';
            break;
        case 3:
            return '/ASSUNTO';
            break;
        case 4:
            return '';
            break;
    }
}

function semAcentoInvert(linha){
    var LinhaNova = '';
    var Acento = '';
    var Letra = '';
    var ComAcento = ['à', 'á', 'ã', 'ä', 'â', 'À', 'Á', 'Ã', 'Ä', 'Â', 'è', 'é', 'ë', 'ê', 'È', 'É', 'Ë', 'Ê', 'ì', 'í', 'ï', 'î', 'Ì', 'Í', 'Ï', 'Î', 'ò', 'ó', 'õ', 'ö', 'ô', 'Ò', 'Ó', 'Õ', 'Ö', 'Ô', 'ù', 'ú', 'ü', 'û', 'Ù', 'Ú', 'Ü', 'Û', 'ç', 'Ç', 'ñ', 'Ñ', '_'];
    var SemAcento = ['A', 'A', 'A', 'A', 'A', 'A', 'A', 'A', 'A', 'A', 'E', 'E', 'E', 'E', 'E', 'E', 'E', 'E', 'I', 'I', 'I', 'I', 'I', 'I', 'I', 'I', 'O', 'O', 'O', 'O', 'O', 'O', 'O', 'O', 'O', 'O', 'U', 'U', 'U', 'U', 'U', 'U', 'U', 'U', 'C', 'C', 'N', 'N', '_'];
    var alf = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'X', 'W', 'Y', 'Z']
    var numero = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    var del = ['/', '$', '*', '^', '"', '%', '+', '(', ')'];
    for (var i = 0; i <= linha.length - 1; i++) {
        Letra = linha.substring(i, i + 1);
        if (ComAcento.indexOf(Letra) != -1) {
            Letra = SemAcento[ComAcento.indexOf(Letra)].toUpperCase();
        }
        else {
            if (alf.indexOf(Letra.toUpperCase()) != -1) {
                Letra = Letra.toUpperCase();
            }
            else {
                if ((del.indexOf(Letra) != -1) || (numero.indexOf(Letra) != -1)) {
                    Letra = Letra;
                }
                else {
                    Letra = ' ';
                }
            }
        }
        LinhaNova = LinhaNova + Letra;
    }
    return LinhaNova;
}

function acertaCamposInvert(svalor, campo){
    var expressao = '';
    var valor = svalor.trim();
    if (campo.trim() != '') {
        valor = semAcentoInvert(valor);
    }
    else {
        return valor;
    }
    var i = 2;
    var y = 0;
    var resul = '';
    var pode = true;
    var ant = valor.substring(0, 1);
    var letra = '';
    var del = [' ', '$', '*', '^', '&', '+', '/', ')', '('];
    var alf = ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'y', 'x', 'z', 'A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'Y', 'X', 'Z', 'à', 'á', 'ã', 'ä', 'â', 'À', 'Á', 'Ã', 'Ä', 'Â', 'è', 'é', 'ë', 'ê', 'È', 'É', 'Ë', 'Ê', 'ì', 'í', 'ï', 'î', 'Ì', 'Í', 'Ï', 'Î', 'ò', 'ó', 'õ', 'ö', 'ô', 'Ò', 'Ó', 'Õ', 'Ö', 'Ô', 'ù', 'ú', 'ü', 'û', 'Ù', 'Ú', 'Ü', 'Û', 'ç', 'Ç', 'ñ', 'Ñ', '1', '2', '3', '4', '5', '6', '7', '8', '9', '0', '_'];
    resul = '';
    if (valor != '') {
        for (var y = 0; y <= valor.length - 1; y++) {
            letra = valor.substring(y, y + 1);
            if (letra == '"') {
                pode = !(pode);
            }
            if (pode) {
                switch (letra) {
                    case '"':
                        resul += letra;
                        if (y == (valor.length - 1)) {
                            resul += campo + ' ';
                        }
                        break;
                    default:
                        if (del.indexOf(letra) != -1) {
                            if (del.indexOf(ant) != -1) {
                                resul += letra;
                            }
                            else {
                                if (letra == '$') {
                                    resul += letra + campo;
                                }
                                else {
                                    resul += campo + letra;
                                }
                            }
                        }
                        else {
                            if (alf.indexOf(letra) != -1) {
                                resul += letra;
                                if (y + 1 == valor.length) {
                                    resul += campo;
                                }
                            }
                            else {
                                resul += campo + ' ';
                            }
                        }
                        break;
                }
            }
            else {
                resul += letra;
            }
            ant = letra;
        }
        if (campo != '') {
            expressao += '(' + resul.trim() + ')';
        }
        else {
            expressao += resul.trim();
        }
    }
    return expressao;
}

function camposToExpressao(){
    var indice = $('campoBusca1').selectedIndex;
    var livs = new Array("LIV", "LID", "LIB", "LIJ", "LIR", "LIT", "RFR", "LRA");
    var muls = new Array("ANI", "BEL", "CDR", "CTZ", "DFK", "DOM", "DQT", "FOR", "FTS", "FVD", "JED", "KIT", "LCU", "MFC", "MFL", "MGA", "MTE", "SDE", "SIT", "SOF", "TRS", "VDL");
    var hemero = new Array("AIN", "ANL", "ENJ", "PCD", "PCL", "PDN", "PDV", "PEV", "PFT", "PFV", "PPE", "PPL", "RCT");
    var expressao = '';
    var valor = '';
    if (indice > 0) {
        expressao += "(";
        var sele = $('campoBusca1').options[indice].value;
        if (sele == "LIV") {
            for (x = 0; x < livs.length; x++) {
                expressao += livs[x] + "/TIPO";
                if (x != (livs.length - 1)) 
                    expressao += " + ";
            }
        }
        else 
            if (sele == "MMM") {
                for (x = 0; x < muls.length; x++) {
                    expressao += muls[x] + "/TIPO";
                    if (x != muls.length - 1) 
                        expressao += " + ";
                }
            }
            else 
                if (sele == "HHH") {
                    for (x = 0; x < hemero.length; x++) {
                        expressao += hemero[x] + "/TIPO";
                        if (x != hemero.length - 1) 
                            expressao += " + ";
                    }
                }
                else 
                    expressao += sele + "/TIPO";
        expressao += ") ";
    }
	var unidade = $('cod_unidade').value;
	if (unidade.trim() != '') {unidade = '"'+unidade+'"';}
	var idioma = $('cod_idioma').value;
	if (idioma.trim() != '') {idioma = '"'+idioma+'"';}
    expressao += acertaCamposInvert(unidade, '/UNIDADE') + ' ';
    expressao += acertaCamposInvert(idioma, '/IDIOMA') + ' ';
    //expressao += acertaCamposInvert($('cod_acon').value, '/AREACON') + ' '
    var i = 2;
    while (i < qtdBuscas) {
        valor = document.getElementById('campoBusca' + i).value.trim();
        expressao += acertaCamposInvert(valor, getCampo(i)) + getOp(i);
        i++;
    }
    return expressao.trim();
}

function montaExpressao(capas){
    var alias = $('alias').value;
    var expressao = '';
    var exp_default = '';
    if ($('expressao')) {
        setCookie('bnp_exp', $('expressao').value);
        expressao = acertaCamposInvert($('expressao').value, '');
        if (expressao.trim() != '') {
            var indextabset = getCookie('indextabset');
            switch (indextabset) {
                case "1":
                    exp_default = '(LIV/TIPO+LID/TIPO+LIB/TIPO+LIJ/TIPO+LIR/TIPO+LIT/TIPO+RFR/TIPO+LRA/TIPO+LTE/TIPO)*';
                    break;
                case "2":
                    exp_default = '(EBK/TIPO)*';
                    break;
                case "3":
                    exp_default = '(DVD/TIPO+FLM/TIPO+FVD/TIPO+VDL/TIPO)*';
                    break;
                case "4":
                    exp_default = '(CDS/TIPO+DSN/TIPO+FTA/TIPO)*';
                    break;
                case "5":
                    exp_default = '(ART/TIPO+HEM/TIPO+PEV/TIPO+PLV/TIPO+PTA/TIPO+PTC/TIPO+PTD/TIPO+PTF/TIPO+PTR/TIPO)*';
                    break;
                case "6":
                    exp_default = '(AUT/TIPO+CPL/TIPO+CTR/TIPO+DIM/TIPO+IOR/TIPO+JUR/TIPO+LEG/TIPO+PAP/TIPO+PAS/TIPO+PAT/TIPO+PRC/TIPO+PRO/TIPO+PRP/TIPO)*';
                    break;
            }
        }
    }
    if (expressao.trim() == '') {
        expressao = camposToExpressao();
        setCookie('bnp_exp', expressao);
    }
    if (expressao.trim() == '') {
        alert(message.msg5);
        return;
    }
	if ($('capas'))setCookie('bnp_capas', $('capas').checked ? '1' : '0');
    var view = 'vbibltit0';
    if (capas) {
        view = 'vbiblcap0';
    }
    ctygNextPag('?acao=busca&alias=' + alias + '&exp[]=' + escape(expressao) + '&exp_default=' + exp_default + '&view=' + view, view, 'Resp', true, onCarregadoBusca);
    return;
}

function onCarregadoConsulta(){
    initConsulta();
    if ($('campoBusca6')) {
        if ($('campoBusca6').up('table').style.display != 'none') {
            setTimeout(function(){
                $('campoBusca6').value = getCookie('bnp_exp');
                $('campoBusca6').focus();
            }, 1);
        }
        else {
            setTimeout(function(){
                $('expressao').value = getCookie('bnp_exp');
                $('expressao').focus();
            }, 1);
        }
    }
    else {
        if ($('expressao')) {
            setTimeout(function(){
                $('expressao').value = getCookie('bnp_exp');
                $('expressao').focus()
            }, 1);
        }
    }
    setCookie('indextabset', '');
    setCookie('bnp_capas', '');
    carregaTabSetNav('tabsetnav');
    return;
}
