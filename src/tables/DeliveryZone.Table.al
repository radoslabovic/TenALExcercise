namespace MyALProject;

table 50100 "Delivery Zone"
{
    Caption = 'Delivery Zone';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
            ToolTip = 'Specifies the unique code for the delivery zone.';

        }
        field(2; "Description"; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the description of the delivery zone.';
        }
        field(3; "Base Delivery Cost"; Decimal)
        {
            Caption = 'Base Delivery Cost';
            MinValue = 0;
            ToolTip = 'Specifies the base delivery cost for the delivery zone.';
            trigger OnValidate()
            begin
                // Pravilo: Poeni ne mogu biti negativni
                if Rec."Base Delivery Cost" < 0 then
                    Error('Broj poena ne može biti manji od nule.');
            end;
        }
        field(4; "Cost Per Km"; Decimal)
        {
            Caption = 'Cost Per Km';
            ToolTip = 'Specifies the cost per kilometer for the delivery zone.';
            trigger OnValidate()
            begin
                // Pravilo: Trošak po km ne može biti negativan
                if Rec."Cost Per Km" < 0 then
                    Error('Trošak po kilometru ne može biti manji od nule.');
            end;
        }
        field(5; "Max Distance Km"; Decimal)
        {
            Caption = 'Max Distance Km';
            ToolTip = 'Specifies the maximum distance in kilometers for the delivery zone.';
            trigger OnValidate()
            begin
                // Pravilo: Maksimalna udaljenost ne može biti negativna
                if Rec."Max Distance Km" < 0 then
                    Error('Maksimalna udaljenost ne može biti manja od nule.');
            end;
        }
        field(6; "Created DateTime"; DateTime)
        {
            Caption = 'Created DateTime';
            ToolTip = 'Specifies the date and time when the delivery zone was created.';

            trigger OnValidate()
            begin
                // Pravilo: Datum kreiranja ne može biti u budućnosti
                if Rec."Created DateTime" > CurrentDateTime() then
                    Error('Datum kreiranja ne može biti u budućnosti.');
            end;
        }
        field(7; "Modified DateTime"; DateTime)
        {
            Caption = 'Modified DateTime';
            ToolTip = 'Specifies the date and time when the delivery zone was last modified.';

            trigger OnValidate()
            begin
                // Pravilo: Datum izmjene ne može biti prije datuma kreiranja
                if Rec."Modified DateTime" < Rec."Created DateTime" then
                    Error('Datum izmjene ne može biti prije datuma kreiranja.');
            end;
        }
        field(8; "Active"; Boolean)
        {
            Caption = 'Active';
            ToolTip = 'Specifies whether the delivery zone is active.';
            InitValue = true;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true; //pomocu primary key ide brza pretraga
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Description, "Base Delivery Cost") // ova polja su dropdown lista
        {
        }
        fieldgroup(Brick; Code, Description, Active) // ova polja su brick view
        {
        }
    }

    trigger OnInsert()
    begin
        "Created DateTime" := CurrentDateTime();
        "Modified DateTime" := CurrentDateTime();
    end;

    trigger OnModify()
    begin
        "Modified DateTime" := CurrentDateTime();
    end;

    trigger OnDelete()
    begin
        Message('Delivery Zone %1 is being deleted.', Rec."Code");
    end;
}
