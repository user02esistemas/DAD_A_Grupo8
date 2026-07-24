function confirmarEliminacion() {
    return confirm("¿Está seguro de eliminar este registro?");
}

function confirmarAnulacion() {
    return confirm("¿Está seguro de anular esta operación?");
}

function confirmarCerrarSesion() {
    return confirm("¿Desea cerrar sesión?");
}

function calcularTotalVenta() {
    const subtotalInput = document.getElementById("txtSubtotal");
    const igvInput = document.getElementById("txtIgv");
    const totalInput = document.getElementById("txtTotal");

    if (!subtotalInput || !igvInput || !totalInput) {
        return;
    }

    const subtotal = parseFloat(subtotalInput.value) || 0;
    const igv = subtotal * 0.18;
    const total = subtotal + igv;

    igvInput.value = igv.toFixed(2);
    totalInput.value = total.toFixed(2);
}

function calcularSubtotalDetalle() {
    const cantidadInput = document.getElementById("txtCantidad");
    const precioInput = document.getElementById("txtPrecioUnitario");
    const subtotalInput = document.getElementById("txtSubtotalDetalle");

    if (!cantidadInput || !precioInput || !subtotalInput) {
        return;
    }

    const cantidad = parseFloat(cantidadInput.value) || 0;
    const precio = parseFloat(precioInput.value) || 0;
    const subtotal = cantidad * precio;

    subtotalInput.value = subtotal.toFixed(2);
}