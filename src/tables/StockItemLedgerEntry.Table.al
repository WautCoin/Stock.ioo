table 50101 "Stock Item Ledger Entry"
{
    Caption = 'Stock Item Ledger Entry';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Stock Item No."; Code[20])
        {
            Caption = 'Stock Item No.';
            TableRelation = "Stock Item";
        }
        field(3; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(4; "Entry Type"; Enum "Stock Entry Type")
        {
            Caption = 'Entry Type';
        }
        field(5; Quantity; Decimal)
        {
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
        }
        field(6; Amount; Decimal)
        {
            Caption = 'Amount';
            AutoFormatType = 1;
        }
        field(7; "Cost Center Code"; Code[20])
        {
            Caption = 'Cost Center Code';
            TableRelation = "Cost Center";
        }
        field(8; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(9; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(StockItem; "Stock Item No.", "Posting Date") { }
        key(CostCenter; "Cost Center Code", "Posting Date") { }
    }
}
