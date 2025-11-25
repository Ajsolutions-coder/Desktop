unit UClassECF;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, System.Classes,
     UClassAuditoria, UClassEmpresa, UDMEmpresa, UDMECF;

Type
  TECF = Class
  Protected
    FECFId                   : Integer;
    FECFDescricao            : string;
    FECFNumeroSerie          : string;
    FECFStatus               : string;
    FECFModelo               : Integer;

  Published
    property ECFId               : Integer  read FECFId                 write FECFId;
    property ECFDescricao        : string   read FECFDescricao          write FECFDescricao;
    property ECFNumeroSerie      : string   read FECFNumeroSerie        write FECFNumeroSerie;
    property ECFStatus           : string   read FECFStatus             write FECFStatus;
    property ECFModelo           : integer  read FECFModelo             write FECFModelo;

  End;

  function RetornarDadosECF(pECF: integer): TECF;
  function RetornaQueryPesquisa : TFDQuery;


implementation

function RetornarDadosECF(pECF: integer): TECF;
var
  Query: TFDQuery;
  vECF: TECF;
begin
  vECF := TECF.Create;
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMECF.fdtrnsEcf;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                    ');
    Query.SQL.Add('     tb_ecf.ecf_empresa,                                   ');
    Query.SQL.Add('     tb_ecf.ecf_id,                                        ');
    Query.SQL.Add('     tb_ecf.ecf_soft_house,                                ');
    Query.SQL.Add('     tb_ecf.ecf_descricao,                                 ');
    Query.SQL.Add('     tb_ecf.ecf_numero_serie,                              ');
    Query.SQL.Add('     tb_ecf.ecf_modelo,                                    ');
    Query.SQL.Add('     tb_ecf.ecf_porta,                                     ');
    Query.SQL.Add('     tb_ecf.ecf_velocidade,                                ');
    Query.SQL.Add('     tb_ecf.ecf_time_out,                                  ');
    Query.SQL.Add('     tb_ecf.ecf_md5,                                       ');
    Query.SQL.Add('     tb_ecf.ecf_modelo_comercial,                          ');
    Query.SQL.Add('     tb_ecf.ecf_marca,                                     ');
    Query.SQL.Add('     tb_ecf.ecf_numero_cx,                                 ');
    Query.SQL.Add('     tb_ecf.ecf_status,                                    ');
    Query.SQL.Add('     tb_ecf.ecf_data_cadastro,                             ');
    Query.SQL.Add('     tb_ecf.ecf_intervalo,                                 ');
    Query.SQL.Add('     tb_ecf.ecf_mensagem_cupom,                            ');
    Query.SQL.Add('     tb_ecf.ecf_codigo_consumidor,                         ');
    Query.SQL.Add('     tb_ecf.ecf_qtde_max_inteiro,                          ');
    Query.SQL.Add('     tb_ecf.ecf_qtde_max_fracionado,                       ');
    Query.SQL.Add('     tb_ecf.ecf_imprimir_vendedor,                         ');
    Query.SQL.Add('     tb_ecf.ecf_vender_estoque_negativo,                   ');
    Query.SQL.Add('     tb_ecf.ecf_imprimir_debito,                           ');
    Query.SQL.Add('     tb_ecf.ecf_pedir_liberacao,                           ');
    Query.SQL.Add('     tb_ecf.ecf_bal_monitorar,                             ');
    Query.SQL.Add('     tb_ecf.ecf_bal_modelo,                                ');
    Query.SQL.Add('     tb_ecf.ecf_bal_porta,                                 ');
    Query.SQL.Add('     tb_ecf.ecf_bal_velocidade,                            ');
    Query.SQL.Add('     tb_ecf.ecf_bal_parity,                                ');
    Query.SQL.Add('     tb_ecf.ecf_bal_stop,                                  ');
    Query.SQL.Add('     tb_ecf.ecf_bal_handshake,                             ');
    Query.SQL.Add('     tb_ecf.ecf_bal_time_out,                              ');
    Query.SQL.Add('     tb_ecf.ecf_bal_codigo,                                ');
    Query.SQL.Add('     tb_ecf.ecf_bal_inicio,                                ');
    Query.SQL.Add('     tb_ecf.ecf_bal_tamanho,                               ');
    Query.SQL.Add('     tb_ecf.ecf_bal_data                                   ');
    Query.SQL.Add(' from tb_ecf                                               ');
    Query.SQL.Add(' where                                                     ');
    Query.SQL.Add('  (tb_ecf.ecf_empresa = :ecf_empresa)                      ');
    Query.SQL.Add(' and                                                       ');
    Query.SQL.Add('   (tb_ecf.ecf_id = :ecf_id)                               ');

    Query.ParamByName('ecf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('ecf_id').AsInteger := pECF;
    Query.Open;
    if (Query.RecordCount > 0) then
    begin
      vECF.ECFId          := Query.FieldByName('ecf_id').AsInteger;
      vECF.ECFDescricao   := Trim(Query.FieldByName('ecf_descricao').AsString);
      vECF.ECFNumeroSerie := Trim(Query.FieldByName('ecf_numero_serie').AsString);
      vECF.ECFStatus      := Trim(Query.FieldByName('ecf_status').AsString);
      vECF.ECFModelo      := Query.FieldByName('ecf_modelo').AsInteger;
    end
    else
      vECF.ECFId := 0;

    Query.Close;
  finally
    FreeAndNil(Query);
  end;
  Result := vECF;
end;

function RetornaQueryPesquisa : TFDQuery;
begin
  DMECF.fdqryPESQUISA_ECF.Close;
  DMECF.fdqryPESQUISA_ECF.ParamByName('ecf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  Result := DMECF.fdqryPESQUISA_ECF;
end;

end.
