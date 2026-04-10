page 50101 "Stock Item Card"
{
    ApplicationArea = All;
    Caption = 'Stock Item Card';
    PageType = Card;
    SourceTable = "Stock Item";
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the stock item number.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the stock item.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item category of the stock item.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the stock item is blocked from being used in transactions.';
                }
                field("Last Modified Date"; Rec."Last Modified Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date when the stock item was last modified.';
                }
            }
            group(CostCenter)
            {
                Caption = 'Cost Center (CC)';

                field("Cost Center Code"; Rec."Cost Center Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost center (CC) responsible for this stock item.';
                }
                field("Total Cost"; Rec."Total Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total cost of all ledger entries for this stock item.';
                }
            }
            group(Inventory)
            {
                Caption = 'Inventory';

                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity in stock.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit cost of the stock item.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location where the stock item is stored.';
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(LedgerEntries)
            {
                ApplicationArea = All;
                Caption = 'Ledger Entries';
                Image = Entries;
                RunObject = page "Stock Item Ledger Entries";
                RunPageLink = "Stock Item No." = field("No.");
                ToolTip = 'View the ledger entries for this stock item.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.CalcFields(Quantity, "Total Cost");
    end;
}
