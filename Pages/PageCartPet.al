page 50170 "Pet Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = PetMaster;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Pet ID"; Rec."Pet ID")
                {
                    ApplicationArea = All;
                    Editable = false;
                }

                field("Pet Name"; Rec."Pet Name")
                {
                    ApplicationArea = All;
                }

                field("Pet Type"; Rec."Pet Type")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;
                }
                field("Pet Breed"; Rec."Pet Breed")
                {
                    ApplicationArea = All;
                }

                part(PetImagePart; "Pet Picture")
                {
                    ApplicationArea = All;
                    SubPageLink = "Pet ID" = field("Pet ID");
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
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }

    var
        OverrideImageQst: Label 'The existing picture will be replaced. Do you want to continue?';

        DeleteImageQst: Label 'Are you sure want to delete the picture?';

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        if Rec."Pet ID" = ' ' then
            Error('Pet Id cannot be empty');
    end;
}