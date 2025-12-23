namespace Comdata.DeliveryManagement;

// Enum za status dostave - definira moguće statuse kroz koje prolazi dostava
enum 50100 "Delivery Status"
{
    // Extensible = true omogućava drugim ekstenzijama da dodaju nove vrijednosti
    Extensible = true;

    // Pending - dostava kreirana ali još nije započeta
    value(0; Pending)
    {
        Caption = 'Pending';
    }

    // In Transit - dostava je u tijeku, vozilo je na putu
    value(1; "In Transit")
    {
        Caption = 'In Transit';
    }

    // Delivered - dostava je uspješno završena
    value(2; Delivered)
    {
        Caption = 'Delivered';
    }

    // Cancelled - dostava je otkazana
    value(3; Cancelled)
    {
        Caption = 'Cancelled';
    }

    // Failed - dostava nije uspjela (npr. kupac nije dostupan)
    value(4; Failed)
    {
        Caption = 'Failed';
    }
}
