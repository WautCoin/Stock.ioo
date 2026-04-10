table 50100 "Stock Item"
{
    Caption = 'Stock Item';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            NotBlank = true;
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(3; "Cost Center Code"; Code[20])
        {
            Caption = 'Cost Center Code';
            TableRelation = "Cost Center";
        }
        field(4; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = sum("Stock Item Ledger Entry".Quantity where("Stock Item No." = field("No.")));
        }
        field(5; "Unit Cost"; Decimal)
        {
            Caption = 'Unit Cost';
            AutoFormatType = 2;
            MinValue = 0;
        }
        field(6; "Total Cost"; Decimal)
        {
            Caption = 'Total Cost';
            AutoFormatType = 1;
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = sum("Stock Item Ledger Entry".Amount where("Stock Item No." = field("No.")));
        }
        field(7; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
        }
        field(8; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
        }
        field(9; Blocked; Boolean)
        {
            Caption = 'Blocked';
        }
        field(10; "Last Modified Date"; Date)
        {
            Caption = 'Last Modified Date';
            Editable = false;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
        key(CostCenter; "Cost Center Code") { }
    }

    trigger OnInsert()
    begin
        "Last Modified Date" := Today();
    end;

    trigger OnModify()
    begin
        "Last Modified Date" := Today();
    end;
}
