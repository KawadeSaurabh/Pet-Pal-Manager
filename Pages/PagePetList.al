page 50171 "Pet List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = PetMaster;
    CardPageId = "Pet Card";

    layout
    {
        area(Content)
        {
            group(GroupName)
            {
                field("Pet ID"; Rec."Pet ID")
                {
                    ApplicationArea = All;
                }
                field("Pet Name"; Rec."Pet Name")
                {
                    ApplicationArea = All;
                }
                field("Pet Type"; Rec."Pet Type")
                {
                    ApplicationArea = All;
                }

                field("Pet Breed"; Rec."Pet Breed")
                {
                    ApplicationArea = All;
                }

                field("Pet Color"; Rec."Pet Color")
                {
                    ApplicationArea = All;
                }

                field("Last Vacinated Date"; Rec."Last Vacinated Date")
                {
                    ApplicationArea = All;
                }
                field("Medical Condition"; Rec."Medical Condition")
                {
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
        }

        area(FactBoxes)
        {
            part(PetImagePart; "Pet Picture")
            {
                ApplicationArea = All;
                SubPageLink = "Pet ID" = field("Pet ID");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(CardAction)
            {
                ApplicationArea = All;
                Caption = 'Card';
                Image = EditLines;
                RunObject = page "Pet Card";
                RunPageLink = "Pet ID" = field("Pet ID");
                ShortcutKey = 'Shift+F7';
                ToolTip = 'View or edit detailed information about the Pet.';
            }
        }
    }

    var
        myInt: Integer;
}