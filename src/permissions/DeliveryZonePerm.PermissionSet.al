namespace MyALProject;

permissionset 50100 "Delivery Zone Perm"
{
    Assignable = true;
    Caption = 'Delivery Zone Permissions';

    Permissions =
        tabledata "Delivery Zone" = RIMD;
}
