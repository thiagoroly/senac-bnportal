

function onCarregadoLista() {
	if($('exp')) {
		setTimeout(function() {
			$('exp').focus();
		}, 1);
	}
}


function onCarregadoEbook() {

	
	jQuery('.carrossel-ebook').slick({
	  slidesToShow: 4,
	  slidesToScroll: 1,
	  autoplay: true,
	  autoplaySpeed: 2000,
	});


}


function onCarregadoListaNAQP() {
	if ($('tipo')) {
		$('tipo').id = 'tp_filtro';
	}
	onCarregadoLista();
}