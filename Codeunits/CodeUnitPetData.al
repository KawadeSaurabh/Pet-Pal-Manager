codeunit 50170 "Initialize Pet Data"
{
    Subtype = Install;

    local procedure InsertPetTypes()
    var
        PetType: Record "Pet Type";
    begin
        if not PetType.IsEmpty then
            exit;

        InsertPetType('DOG', 'Dog');
        InsertPetType('CAT', 'Cat');
        InsertPetType('BIRD', 'Bird');
        InsertPetType('FISH', 'Fish');
        InsertPetType('RABBIT', 'Rabbit');
        InsertPetType('TURTLE', 'Turtle');
        InsertPetType('HAMSTER', 'Hamster');
        InsertPetType('GUINEA_PIG', 'Guinea_Pig');
        InsertPetType('REPTILE', 'Reptile');
    end;

    local procedure InsertPetBreeds()
    var
        PetBreed: Record "Pet Breed";
    begin

    end;

    local procedure InsertPetType(Code: Code[20]; Description: Text[100])
    var
        PetType: Record "Pet Type";
    begin
        PetType.Init();
        PetType.Code := Code;
        PetType.Description := Description;
        PetType.Insert();
    end;

    local procedure InsertPetBreeds(PetType: Code[20]; Code: Code[20]; Description: Text[100])
    var
        PetBreed: Record "Pet Breed";
    begin
        PetBreed.Init();
        PetBreed."Pet Type" := PetType;
        PetBreed.Code := Code;
        PetBreed.Description := Description;
        PetBreed.Insert();
    end;
}