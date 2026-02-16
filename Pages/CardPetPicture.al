page 50172 "Pet Picture"
{
    PageType = CardPart;
    Caption = 'Pet Picture';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    SourceTable = PetMaster;

    layout
    {
        area(Content)
        {

            field(PetImage; Rec.PetImage)
            {
                ApplicationArea = All;
                ShowCaption = false;
                ToolTip = 'Specifies the Picture that has been inserted for the Item Category';
            }

        }
    }

    actions
    {
        area(Processing)
        {
            action(ImportPicture)
            {
                ApplicationArea = All;
                Caption = 'Import';
                Image = Import;
                ToolTip = 'Import Picture';
                Visible = HideActions = false;

                trigger OnAction()
                begin
                    ImportFromDevice();
                end;

            }

            action(DeletePicture)
            {
                ApplicationArea = All;
                Caption = 'Delete';
                Enabled = DeleteExportEnabled;
                Image = Delete;
                ToolTip = 'Delete Picture';
                Visible = HideActions = false;

                trigger OnAction()
                begin
                    DeleteItemPicture();
                end;
            }
        }
    }
    var
        HideActions: Boolean;
        OverrideImageQst: Label 'The existing picture will be replaced.Do you want to override the existing image?';

        DeleteImageQst: Label 'Are you sure, you want to delete the picture?';
        SelectPictureTxt: Label 'Select picture to upload';
        DeleteExportEnabled: Boolean;

        MustSpecifyDescriptionErr: Label 'You must specify a description for the picture before you can import the picture.';

    procedure TakeNewPicture()
    begin
        Rec.Find();
        Rec.TestField("Pet ID");
    end;

    procedure ImportFromDevice()
    var
        FileManagement: Codeunit "File Management";
        FileName: Text;
        ClientFileName: Text;
        InStr: InStream;
    begin
        Rec.Find();
        Rec.TestField("Pet ID");

        if Rec.PetImage.Count > 0 then
            if not Confirm(OverrideImageQst) then
                Error('');

        ClientFileName := '';
        UploadIntoStream(SelectPictureTxt, '', '', ClientFileName, InStr);
        if ClientFileName <> '' then
            FileName := FileManagement.GetFileName(ClientFileName);

        if FileName = '' then
            Error('');

        Clear(Rec.PetImage);
        Rec.PetImage.ImportStream(InStr, FileName);
        Rec.Modify(true);
    end;

    local procedure SetEditableOnPictureActions()
    begin
        DeleteExportEnabled := rec.PetImage.Count <> 0;
    end;

    procedure DeleteItemPicture()
    begin
        Rec.TestField("Pet ID");
        if not Confirm(DeleteImageQst) then
            exit;

        Clear(Rec.PetImage);
        Rec.Modify(true);
    end;
}