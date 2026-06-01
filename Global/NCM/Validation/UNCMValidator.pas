unit UNCMValidator;

interface

uses DB, UBaseValidator;

type
  TNCMValidator = class(TBaseValidator)
  public
    class procedure ValidarParaConfirmar(ADataset: TDataSet);
  end;

implementation

uses SysUtils;

class procedure TNCMValidator.ValidarParaConfirmar(ADataset: TDataSet);
var
  Mensagem: string;
begin
  Mensagem := '';
  ExigirTexto(ADataset.FieldByName('ncm_codigo').AsString, 'CÓDIGO', Mensagem);
  ExigirTexto(ADataset.FieldByName('ncm_descricao').AsString, 'DESCRIÇÃO', Mensagem);
  if Mensagem <> '' then
    raise Exception.Create(Mensagem);
end;

end.
