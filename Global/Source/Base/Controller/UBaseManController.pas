unit UBaseManController;

interface

uses
  FireDAC.Comp.Client, UBaseCadastroTypes;

type
  TBaseManController = class
  protected
    procedure IniciarTransacao(ATransaction: TFDTransaction);
    procedure ConfirmarTransacao(ATransaction: TFDTransaction);
    procedure CancelarTransacao(ATransaction: TFDTransaction);
  end;

implementation

uses
  SysUtils, UClassGlobal;

procedure TBaseManController.IniciarTransacao(ATransaction: TFDTransaction);
begin
  if not Assigned(ATransaction) then
    Exit;

  if not ATransaction.Active then
    ATransaction.StartTransaction;
end;

procedure TBaseManController.ConfirmarTransacao(ATransaction: TFDTransaction);
begin
  if Assigned(ATransaction) and ATransaction.Active then
    ATransaction.Commit;
end;

procedure TBaseManController.CancelarTransacao(ATransaction: TFDTransaction);
begin
  if Assigned(ATransaction) and ATransaction.Active then
    ATransaction.Rollback;
end;


end.
