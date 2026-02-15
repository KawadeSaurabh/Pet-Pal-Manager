codeunit 50170 "Initialize Pet Data"
{
    Subtype = Install;

    // Pet Types Adder
    local procedure InsertPetType(Code: Code[20]; Description: Text[100])
    var
        PetType: Record "Pet Type";
    begin
        PetType.Init();
        PetType.Code := Code;
        PetType.Description := Description;
        PetType.Insert();
    end;

    // Insert Pet types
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


    // Pet Breed Adder
    local procedure InsertPetBreed(PetType: Code[20]; Code: Code[20]; Description: Text[100])
    var
        PetBreed: Record "Pet Breed";
    begin
        PetBreed.Init();
        PetBreed."Pet Type" := PetType;
        PetBreed.Code := Code;
        PetBreed.Description := Description;
        PetBreed.Insert();
    end;

    // Insert Pet Breeds
    local procedure InsertPetBreeds()
    var
        PetBreed: Record "Pet Breed";
    begin
        if not PetBreed.IsEmpty then
            exit;
        InsertPetBreed('DOG', 'LABRADOR', 'Labrador');
        InsertPetBreed('DOG', 'PUG', 'Pug');
        InsertPetBreed('DOG', 'BEAGLE', 'Beagle');
        InsertPetBreed('DOG', 'BULLDOG', 'Bulldog');
        InsertPetBreed('DOG', 'GERMAN_SHEPHERD', 'Labrador');
        InsertPetBreed('DOG', 'GOLDEN_RETRIEVER', 'Golden Retriever');
        InsertPetBreed('DOG', 'ROTTWEILER', 'Rottweiler');
        InsertPetBreed('DOG', 'SHIH_TZU', 'Shih Tzu');
        InsertPetBreed('DOG', 'SIBERIAN_HUSKY', 'Siberian Husky');
        InsertPetBreed('DOG', 'Boxer', 'Boxer');
        InsertPetBreed('DOG', 'DACHSHUND', 'Dachshund');
        InsertPetBreed('DOG', 'CHIHUAHUA', 'Chihuahua');

        // Cat Breeds
        InsertPetBreed('CAT', 'SIAMESE', 'Siamese');
        InsertPetBreed('CAT', 'PERSIAN', 'Persian');
        InsertPetBreed('CAT', 'RAGDOLL', 'Ragdoll');
        InsertPetBreed('CAT', 'SPHYNX', 'Sphynx');
    end;

    // Medical Condition Adder
    local procedure InsertMedicalCondition(Code: Code[20]; Description: text[100])
    var
        PetMedicalCondition: Record "Pet Medical Condition";
    begin
        PetMedicalCondition.Init();
        PetMedicalCondition.Code := Code;
        PetMedicalCondition.Description := Description;
        PetMedicalCondition.Insert();
    end;

    // Insert Medical Condition 
    local procedure InsertMedicalConditions()
    var
        PetMedicalCondition: Record "Pet Medical Condition";
    begin
        if not PetMedicalCondition.IsEmpty then
            exit;

        InsertMedicalCondition('HEALTHY', 'Healthy');
        InsertMedicalCondition('SICK', 'Sick');
        InsertMedicalCondition('INJURED', 'Injured');
        InsertMedicalCondition('DISABLED', 'Disabled');
        InsertMedicalCondition('PREGNANT', 'Pregnant');
        InsertMedicalCondition('NEWBORN', 'Newborn');
        InsertMedicalCondition('ELDERLY', 'Elderly');
        InsertMedicalCondition('ALERGIC', 'Alergic');
        InsertMedicalCondition('OTHER', 'Other');
    end;
}