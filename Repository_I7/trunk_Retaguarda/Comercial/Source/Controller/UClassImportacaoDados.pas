unit UClassImportacaoDados;

interface

  uses System.SysUtils, Vcl.Dialogs, Vcl.Forms, firedac.comp.client, Data.DB, System.StrUtils;

  procedure AtualizaSequencial(Empresa, Sequencial : Integer; Tabela : string);

implementation

uses UDMBase, UClassGlobal;

procedure AtualizaSequencial(Empresa, Sequencial : Integer; Tabela : string);
var
  qry : TFDQuery;
begin
  qry := TFDQuery.Create(nil);
  qry.Connection := DMBase.fdconBase;
  qry.Transaction := DMBase.fdtrnsBase;
  try
    with qry do
    begin
      Close;
      SQL.Clear;
      SQL.Add('update or insert into TB_SEQUENCIAL');
      SQL.Add('    (SEQ_EMPRESA, SEQ_TABELA, SEQ_SEQUENCIAL)');
      SQL.Add('     values');
      SQL.Add('(:SEQ_EMPRESA, :SEQ_TABELA, :SEQ_SEQUENCIAL)');
      SQL.Add('matching');
      SQL.Add('(SEQ_EMPRESA, SEQ_TABELA)');
      ParamByName('SEQ_EMPRESA').AsInteger := Empresa;
      ParamByName('SEQ_TABELA').AsString := Tabela;
      ParamByName('SEQ_SEQUENCIAL').AsInteger := Sequencial;
      ExecSQL;
    end;
  finally
    qry.Destroy;
  end;
end;

end.
