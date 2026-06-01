unit UBaseValidator;

interface

uses
  Data.DB;

type
  TBaseValidator = class
  protected
    class procedure ExigirTexto(const AValor, ANomeCampo: string; var AMensagem: string);
  end;

implementation

uses
  SysUtils;

class procedure TBaseValidator.ExigirTexto(const AValor, ANomeCampo: string;
  var AMensagem: string);
begin
  if Trim(AValor) = '' then
    raise Exception.CreateFmt('Campo %s é obrigatório.', [ANomeCampo]);
end;

end.
