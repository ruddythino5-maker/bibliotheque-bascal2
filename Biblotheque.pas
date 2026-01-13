program Bibliotheque;

type
  Livre = record
    id: Integer;
    titre: string[100];
    auteur: string[100];
    annee: Integer;
  end;

var
  livres: array[1..100] of Livre;
  nbLivres: Integer;
  choix: Integer;

procedure AjouterLivre;
var
  nouveauLivre: Livre;
begin
  WriteLn('Entrer le titre du livre : ');
  ReadLn(nouveauLivre.titre);
  WriteLn('Entrer l''auteur du livre : ');
  ReadLn(nouveauLivre.auteur);
  WriteLn('Entrer l''année de publication : ');
  ReadLn(nouveauLivre.annee);

  nbLivres := nbLivres + 1;
  nouveauLivre.id := nbLivres;
  livres[nbLivres] := nouveauLivre;

  WriteLn('Livre ajouté avec succès !');
end;

procedure RechercherLivre;
var
  recherche: string;
  i: Integer;
  trouve: Boolean;
begin
  WriteLn('Entrez le titre ou l''auteur du livre à rechercher : ');
  ReadLn(recherche);
  trouve := False;

  for i := 1 to nbLivres do
  begin
    if (Pos(recherche, livres[i].titre) > 0) or
       (Pos(recherche, livres[i].auteur) > 0) then
    begin
      WriteLn('Livre trouvé : ', livres[i].titre, ' de ', livres[i].auteur);
      trouve := True;
    end;
  end;

  if not trouve then
    WriteLn('Aucun livre trouvé.');
end;

procedure ModifierLivre;
var
  id: Integer;
begin
  WriteLn('Entrez l''ID du livre à modifier : ');
  ReadLn(id);

  if (id > 0) and (id <= nbLivres) then
  begin
    WriteLn('Modifier le titre (actuel : ', livres[id].titre, ') : ');
    ReadLn(livres[id].titre);

    WriteLn('Modifier l''auteur (actuel : ', livres[id].auteur, ') : ');
    ReadLn(livres[id].auteur);

    WriteLn('Modifier l''année de publication (actuel : ', livres[id].annee, ') : ');
    ReadLn(livres[id].annee);

    WriteLn('Livre modifié avec succès !');
  end
  else
    WriteLn('ID invalide.');
end;

procedure SupprimerLivre;
var
  id, i: Integer;
begin
  WriteLn('Entrez l''ID du livre à supprimer : ');
  ReadLn(id);

  if (id > 0) and (id <= nbLivres) then
  begin
    for i := id to nbLivres - 1 do
      livres[i] := livres[i + 1];
    nbLivres := nbLivres - 1;

    WriteLn('Livre supprimé avec succès !');
  end
  else
    WriteLn('ID invalide.');
end;

begin
  nbLivres := 0;  { Initialisation }

  repeat
    WriteLn('------ MENU ------');
    WriteLn('1. Ajouter un livre');
    WriteLn('2. Rechercher un livre');
    WriteLn('3. Modifier un livre');
    WriteLn('4. Supprimer un livre');
    WriteLn('5. Quitter');
    WriteLn('Choisissez une option (1-5) : ');
    ReadLn(choix);

    case choix of
      1: AjouterLivre;
      2: RechercherLivre;
      3: ModifierLivre;
      4: SupprimerLivre;
      5: WriteLn('Au revoir !');
    else
      WriteLn('Option invalide. Essayez encore.');
    end;
  until choix = 5;
end.
