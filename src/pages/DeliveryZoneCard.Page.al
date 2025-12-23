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

                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Active; Rec.Active)
                {
                    ApplicationArea = All;
                }
            }
            group(Pricing)
            {
                Caption = 'Pricing';

                field("Base Delivery Cost"; Rec."Base Delivery Cost")
                {
                    ApplicationArea = All;
                }
                field("Cost Per Km"; Rec."Cost Per Km")
                {
                    ApplicationArea = All;
                }
                field("Max Distance Km"; Rec."Max Distance Km")
                {
                    ApplicationArea = All;
                }
            }
            group(Audit)
            {
                Caption = 'Audit';

                field("Created DateTime"; Rec."Created DateTime")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Modified DateTime"; Rec."Modified DateTime")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ToggleActive)
            {
                Caption = 'Toggle Active';
                ToolTip = 'Toggle the active status of this delivery zone.';
                Image = Change;
                trigger OnAction()
                begin
                    Rec.Active := not Rec.Active;
                    Rec.Modify(true);
                end;
            }

            action(CalculateTotalCost)
            {
                Caption = 'Calculate Total Cost';
                ToolTip = 'Calculate the total cost for this delivery zone.';
                Image = Calculate;
                trigger OnAction()
                begin
                    // Logika za kalkulaciju
                    Message('Total cost: ...');
                end;
            }
        }
    }
}
