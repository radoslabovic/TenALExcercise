namespace MyALProject;

page 50101 "Delivery Zone Card"
{
    // Tip stranice - Card je za prikaz/uređivanje jednog zapisa (kao forma)
    // Drugi tipovi: List (popis), Document (dokument s linijama), Worksheet, API...
    PageType = Card;

    // Određuje u kojim aplikacijskim područjima je stranica dostupna
    // All = dostupna u svim modulima (Basic, Suite, Advanced...)
    ApplicationArea = All;

    // Kako korisnici pronalaze stranicu u pretraživanju (Tell Me)
    // None = ne prikazuje se u pretraživanju (otvara se samo programski ili iz druge stranice)
    // Druge opcije: Lists, Documents, Tasks, Administration...
    UsageCategory = None;

    // Tablica iz koje stranica čita/zapisuje podatke
    // Mora postojati tablica s ovim imenom
    SourceTable = "Delivery Zone";

    // Naslov koji se prikazuje korisniku na vrhu stranice
    Caption = 'Delivery Zone Card';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

            }
            group(Pricing)
            {
                Caption = 'Pricing';

            }
            group(Audit)
            {
                Caption = 'Audit';
            }
        }
    }

    actions
    {
        area(Processing)
        {

        }
    }
}
