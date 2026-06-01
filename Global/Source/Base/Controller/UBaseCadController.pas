unit UBaseCadController;

interface

uses
  FireDAC.Comp.Client, UBaseCadastroTypes, Controls, Forms, UClassGlobal, SysUtils, Classes;

type
  TBaseCadController = class
  protected
    class procedure GarantirPermissao(const AActionName: string; const AAcao: TAcaoCadastro);
  end;

implementation


{ TBaseCadController }

class procedure TBaseCadController.GarantirPermissao(const AActionName: string;
  const AAcao: TAcaoCadastro);
var
  Permissao: TPermissao;
begin
  Permissao := TGlobal.GetInstance.HabilitarFuncoesForm(AActionName);

  case AAcao of
    acIncluir:
      if Permissao.pIncluir <> 'S' then
        raise Exception.Create('Usuário não tem permissão para incluir');
    acAlterar:
      if Permissao.pAlterar <> 'S' then
        raise Exception.Create('Usuário não tem permissão para alterar');
    acExcluir:
      if Permissao.pExcluir <> 'S' then
        raise Exception.Create('Usuário não tem permissão para excluir');
  end;
end;


end.
