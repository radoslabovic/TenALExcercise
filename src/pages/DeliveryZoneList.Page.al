namespace MyALProject;

page 50100 "Delivery Zone List"
{
    // Tip stranice - List je za prikaz više zapisa u tablici (popis)
    PageType = List;

    // Dostupna u svim modulima
    ApplicationArea = All;

    // Prikazuje se u Tell Me pretraživanju pod "Lists"
    UsageCategory = Lists;

    // Tablica iz koje stranica čita podatke
    SourceTable = "Delivery Zone";

    // Naslov stranice
    Caption = 'Delivery Zones';

    // Kada korisnik dvostruko klikne red ili pritisne Edit, otvara se ova kartica
    CardPageId = "Delivery Zone Card";

    layout
    {
        area(Content)
        {
            // Repeater prikazuje listu zapisa (svaki red = jedan zapis)
            repeater(Group)
            {
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unique code for the delivery zone.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the delivery zone.';
                }
                field("Base Delivery Cost"; Rec."Base Delivery Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the base delivery cost for the delivery zone.';
                }
                field("Cost Per Km"; Rec."Cost Per Km")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost per kilometer for the delivery zone.';
                }
                field("Max Distance Km"; Rec."Max Distance Km")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the maximum distance in kilometers for the delivery zone.';
                }
            }
        }
        area(FactBoxes)
        {
            // Ovdje možete dodati FactBox-ove za dodatne informacije
        }
    }

    actions
    {
        area(Processing)
        {
            action(ActivateAll)
            {
                ApplicationArea = All;
                Caption = 'Activate All';
                Image = Approve;
                ToolTip = 'Activates all delivery zones.';

                trigger OnAction()
                var
                    DeliveryZone: Record "Delivery Zone";
                begin
                    if Confirm('Do you want to activate all delivery zones?') then begin
                        DeliveryZone.ModifyAll(Active, true);
                        Message('All zones have been activated.');
                    end;
                end;
            }
        }
        /*         area(Promoted)
                {
                    group(Category_Process)
                    {
                        Caption = 'Process';

                        actionref(ActivateAll_Promoted; ActivateAll) { }
                    }
                } */
    }
}
