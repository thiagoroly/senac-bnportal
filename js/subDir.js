var aberta = new Image();
var fechada = new Image();

function initSubDir(dir) {
    aberta.src = dir + "pastaAberta.gif";
    fechada.src = dir + "pastaFechada.gif";
}

function abreFechaPasta(codigo, finish) {
    subdir = $('sub' + codigo);
    imagem = $('img' + codigo);
    imagem.disabled = true;
    if (subdir.style.display == 'none') {
        if (!is_ie55) {
            new Effect.SlideDown('sub' + codigo, {
                duration: 0.5,
                afterFinish: function() {
                    imagem.src = aberta.src;
                    imagem.disabled = false;
                    if (finish) {
                        setTimeout(function() {
                            finish()
                        }, 1);
                    }
                }
            });
        } else {
            $('sub' + codigo).show();
            imagem.src = aberta.src;
            imagem.disabled = false;
            if (finish) {
                setTimeout(function() {
                    finish()
                }, 1);
            }
        }
    } else {
        if (!is_ie55) {
            new Effect.SlideUp('sub' + codigo, {
                duration: 0.5,
                afterFinish: function() {
                    imagem.src = fechada.src;
                    imagem.disabled = false;
                    if (finish) {
                        setTimeout(function() {
                            finish()
                        }, 1);
                    }
                }
            });
        } else {
            Element.hide('sub' + codigo);
            imagem.src = fechada.src;
            imagem.disabled = false;
            if (finish) {
                setTimeout(function() {
                    finish()
                }, 1);
            }
        }
    }
}

function abreFechaSumario(codigo) {
    subdir = $(codigo).style;
    if (subdir.display == 'block') {
        subdir.display = 'none';
    } else {
        subdir.display = 'block';
    }
}

function ampliada(imagem) {
    window.open(imagem, "imagem", "width=450,height=500,top=20");
}

function escondeBotao(meuDiv) {
    meuDiv = $(meuDiv);
    meuDiv.style.display = "none";
    window.print();
    if (navigator.appName == "Netscape") {
        setTimeout('mostraBotao()', 1000);
    } else {
        setTimeout('meuDiv.style.display = "block"', 1000);
    }
}

function mostraBotao() {
    meuDiv = $('meuDiv');
    meuDiv.style.display = "block";
}