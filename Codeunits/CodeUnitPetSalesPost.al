codeunit 50171 "Pet Sales-Post"
{
    procedure PostSalesDocument(var SalesHeader: Record "Pet Sales Header")
    var
        SalesLine: Record "Pet Sales Line";
        PostedSalesHeader: Record "Posted Pet Sales Header";
        PostedSalesLine: Record "Posted Pet Sales Line";
        PetMaster: Record "PetMaster";
    begin
        PostedSalesHeader.TransferFields(SalesHeader);
    end;
}