function onCarregadoColecao() {
    var alias = $('alias').value;
    var cod_per = $('cod_per').value;
    xmlXslToHtml('?acao=lista&view=vbiblunicol0&pagina_qta=1000&order=sigla_unidade&cod_per=' + cod_per + '&alias=' + alias, 'vbiblunicol0', 'optionUnidades', false, marcaUnidadeColecao);
    return;
}

function marcaUnidadeColecao() {
    var cod_unidade = $('cod_unidade').value;
    if ((cod_unidade != null) && (cod_unidade != '')) {
        $(cod_unidade).selected = true;
    }
}

function onChangeUnidadeColecao() {
    var alias = $('alias').value;
    var cbunidade = $('cbunidade').value;
    var cod_per = $('cod_per').value;
    ctygNextPag('?acao=busca_col&cod_per=' + cod_per + '&alias=' + alias + '&cod_unidade=' + cbunidade, 'vbiblcol0', 'Resp', true, onCarregadoColecao);
    return;
}

function makeLinkConsultaCol() {
    if ($('divLinkConsulta').style.display != 'none') {
        closeLinkConsultaCol();
        return;
    }
    if (document.selection) {
        $('linkConsultaButton').value = 'Copiar';
    }
    $('linkLinkConsulta').style.backgroundColor = '#EEEEEE';
    $('divLinkConsulta').style.backgroundColor = '#EEEEEE';
    var alias = $('alias').value;
    var cod_per = $('cod_per').value;
    var cod_unidade = $('cod_unidade').value;
    $('linkConsulta').value = getUrl() + '?metodo=busca_col&cod_per=' + cod_per + '&alias=' + alias + '&cod_unidade=' + cod_unidade;
    $('linkConsulta').readOnly = true;
    $('divLinkConsulta').show();
    $('linkConsulta').focus();
}

function closeLinkConsultaCol() {
    if (!$('linkLinkConsulta')) {
        return;
    }
    if (document.selection) {
        Copied = $('linkConsulta').createTextRange();
        Copied.select();
        Copied.execCommand('copy');
    }
    $('linkLinkConsulta').style.backgroundColor = '';
    $('divLinkConsulta').hide();
    $('linkConsulta').value = '';
}