
function validarEliminar(){

    var id = document.getElementById("idEliminar").value;

    if(id.trim() === ""){
        alert("Debes escribir un ID antes de eliminar");
        return false; // evita que el formulario se envíe
    }

    return true; // permite continuar
}