page 50100 "Stock Item List"
{
    ApplicationArea = All;
    Caption = 'Stock Items';
    CardPageId = "Stock Item Card";
    Editable = false;
    PageType = List;
    SourceTable = "Stock Item";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(StockItems)
            {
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
                field("Cost Center Code"; Rec."Cost Center Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the cost center (CC) responsible for this stock item.';
                }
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
                field("Total Cost"; Rec."Total Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total cost of all ledger entries for this stock item.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the location where the stock item is stored.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies whether the stock item is blocked from being used in transactions.';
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
                ToolTip = 'View the ledger entries for the selected stock item.';
            }
        }
        area(Processing)
        {
            action(NewItem)
            {
                ApplicationArea = All;
                Caption = 'New';
                Image = NewItem;
                RunObject = page "Stock Item Card";
                RunPageMode = Create;
                ToolTip = 'Create a new stock item.';
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Rec.CalcFields(Quantity, "Total Cost");
    end;
}
