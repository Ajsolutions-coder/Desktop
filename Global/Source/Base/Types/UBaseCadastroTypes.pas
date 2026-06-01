unit UBaseCadastroTypes;

interface

type
  TAcaoCadastro = (acIncluir, acAlterar, acExcluir, acVisualizar, acDuplicar);

function AcaoCadastroToLegacy(const AAcao: TAcaoCadastro): string;
function LegacyToAcaoCadastro(const AAcao: string): TAcaoCadastro;
function AcaoCadastroPermiteEdicao(const AAcao: TAcaoCadastro): Boolean;
function AcaoCadastroDescricao(const AAcao: TAcaoCadastro): string;

implementation

uses
  SysUtils;

function AcaoCadastroToLegacy(const AAcao: TAcaoCadastro): string;
begin
  case AAcao of
    acIncluir: Result := 'I';
    acAlterar: Result := 'A';
    acExcluir: Result := 'E';
    acVisualizar: Result := 'V';
    acDuplicar: Result := 'DP';
  else
    raise Exception.Create('Ação de cadastro inválida.');
  end;
end;

function LegacyToAcaoCadastro(const AAcao: string): TAcaoCadastro;
begin
  if SameText(AAcao, 'I') then
    Exit(acIncluir);

  if SameText(AAcao, 'A') then
    Exit(acAlterar);

  if SameText(AAcao, 'E') then
    Exit(acExcluir);

  if SameText(AAcao, 'DP') then
    Exit(acDuplicar);

  if SameText(AAcao, 'V') then
    Exit(acVisualizar);

  raise Exception.CreateFmt('Ação de cadastro inválida: %s', [AAcao]);
end;

function AcaoCadastroPermiteEdicao(const AAcao: TAcaoCadastro): Boolean;
begin
  Result := AAcao in [acIncluir, acAlterar, acDuplicar];
end;

function AcaoCadastroDescricao(const AAcao: TAcaoCadastro): string;
begin
  case AAcao of
    acIncluir: Result := 'Inclusão';
    acAlterar: Result := 'Alteração';
    acExcluir: Result := 'Exclusão';
    acDuplicar: Result := 'Duplicar';
    acVisualizar: Result := 'Visualização';
  else
    Result := 'Cadastro';
  end;
end;

end.
