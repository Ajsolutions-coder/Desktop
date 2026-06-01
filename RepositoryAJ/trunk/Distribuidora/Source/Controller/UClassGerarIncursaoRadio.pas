unit UClassGerarIncursaoRadio;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils;


  procedure AbrirQueryLista(pId: Integer);
  procedure FecharQueryLista();


  var
    // Querys para Lançar a Auditoria
    QryAnterior, QryNovo: TFDQuery;

implementation

uses UClassAuditoria, UDMGerarIncursaoRadio, UDMProgramasRadio;

procedure AbrirQueryLista(pId: Integer);
begin
  DMGerarIncursaoRadio.fdqryLISTA_INCURSAO_RADIO.Close();
  DMGerarIncursaoRadio.fdqryLISTA_INCURSAO_RADIO.ParamByName('grm_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMGerarIncursaoRadio.fdqryLISTA_INCURSAO_RADIO.ParamByName('grm_id').AsInteger := pId;
  DMGerarIncursaoRadio.fdqryLISTA_INCURSAO_RADIO.Open();
end;

procedure FecharQueryLista;
begin
  DMGerarIncursaoRadio.fdqryLISTA_INCURSAO_RADIO.Close;
  if (DMProgramasRadio.fdtrnsProgamasRadio.Active) then
    DMProgramasRadio.fdtrnsProgamasRadio.Commit;
end;


end.
