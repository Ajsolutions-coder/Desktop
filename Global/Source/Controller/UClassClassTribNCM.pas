unit UClassClassTribNCM;

interface

uses UClassGlobal, UDMClassTrib, DB, FireDAC.Comp.Client, UDMBase, SysUtils,
  UClassAuditoria, Classes, Controls, Forms, UClassCST;
Type

  TClassTribNCMController = Class
  private

    QryAnterior, QryNovo: TFDQuery;

  Published
    class procedure AbrirQueryListaNCM(pAnexo: Integer);
    class procedure FecharQueryListaNCM();
    class procedure IncluirNCM(pClassTrib, pNCM: String);
    class procedure ExcluirNCMs(pClassTrib: String);
  End;

implementation

{ TClassTribNCMController }

class procedure TClassTribNCMController.AbrirQueryListaNCM(pAnexo: Integer);
begin
  DMClassTrib.fdqryANEXO_NCM.Close;
  DMClassTrib.fdqryANEXO_NCM.ParamByName('anx_codigo').AsInteger := pAnexo;
  DMClassTrib.fdqryANEXO_NCM.Open();
end;

class procedure TClassTribNCMController.ExcluirNCMs(pClassTrib: String);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMClassTrib.fdtransClassTrib;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' delete from TB_CLASS_TRIB_NCM              ');
    Query.SQL.Add(' where (cncm_class_trib = :cncm_class_trib) ');
    Query.ParamByName('cncm_class_trib').AsString := pClassTrib;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TClassTribNCMController.FecharQueryListaNCM;
begin
  DMClassTrib.fdqryANEXO_NCM.Close;
end;

class procedure TClassTribNCMController.IncluirNCM(pClassTrib, pNCM: String);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMClassTrib.fdtransClassTrib;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add('  update or insert into TB_CLASS_TRIB_NCM (CNCM_CLASS_TRIB, CNCM_NCM)  ');
    Query.SQL.Add('  values (:CNCM_CLASS_TRIB, :CNCM_NCM)                                 ');
    Query.SQL.Add('  matching (CNCM_CLASS_TRIB, CNCM_NCM)                                 ');
    Query.ParamByName('CNCM_CLASS_TRIB').AsString := pClassTrib;
    Query.ParamByName('CNCM_NCM').AsString := pNCM;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;


end.
