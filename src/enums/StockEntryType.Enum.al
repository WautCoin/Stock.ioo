enum 50100 "Stock Entry Type"
{
    Extensible = true;
    Caption = 'Stock Entry Type';

    value(0; None)
    {
        Caption = 'None';
    }
    value(1; "Positive Adjustment")
    {
        Caption = 'Positive Adjustment';
    }
    value(2; "Negative Adjustment")
    {
        Caption = 'Negative Adjustment';
    }
    value(3; Purchase)
    {
        Caption = 'Purchase';
    }
    value(4; Sale)
    {
        Caption = 'Sale';
    }
    value(5; Transfer)
    {
        Caption = 'Transfer';
    }
}
