$('document').ready(function() {
    xHair = {}
    xHair.show = function(data){
        document.getElementById("crosshair").style.display = "block";
    };

    xHair.hide = function() {
        document.getElementById("crosshair").style.display = "none";
    };
    window.addEventListener('message', function(event) {
        switch(event.data.display) {
            case 'crosshairShow':
                document.getElementById("crosshair").style.display = "block";
            break;
            case 'crosshairHide':
                document.getElementById("crosshair").style.display = "none";
            break;
        }
    });
})