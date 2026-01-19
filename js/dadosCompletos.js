function onCarregadoDadosCompletos() {
    if ($('cod_acervo')) {
        myLightbox.end();
        myLightbox.updateImageList();
        carregaHintsBusca()
        var cod_acervo = $('cod_acervo').value;
        var alias = $('alias').value;;
        xmlXslToHtml('?acao=volumes&cod_acervo=' + cod_acervo + '&alias=' + alias, 'vbiblvol0', 'rsv' + cod_acervo);
    }
}