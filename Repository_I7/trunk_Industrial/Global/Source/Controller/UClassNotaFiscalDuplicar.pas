unit UClassNotaFiscalDuplicar;

interface

uses Vcl.Forms, IniFiles, UClassGlobal, DateUtils,
  System.SysUtils, FireDAC.Comp.Client, UDMBase, DB, UClassAuditoria,
  Vcl.Controls, Vcl.Dialogs, Variants, UntPesquisar, System.Math, USplash,
  ACBrDFeUtil, HTTPApp, Classes, ShellApi, Winapi.Windows, SHDocVw,
  Datasnap.DSClientRest, cxGridDBTableView, ACBrUtil, ACBrDelphiZXingQRCode,
  ACBrTEFD, ACBrPosPrinter, ACBrTEFDClass, ACBrTEFDCliSiTef, ACBrTEFPayGoComum,
  ACBrTEFPayGoWebComum, ACBrTEFComum, ACBrTEFDPayGoWeb, ImgList, ACBrBase;

Type
  TNotaFiscalDuplicar = Class
  Protected

    Published

    class procedure AbrirQuery(pAbertura: TParametro);

    class procedure AbrirQueryItem(pAbertura: TParametro);
    class procedure AbrirQueryListaItens(pAberturaItem: TParametro);

    class procedure AbrirQueryNFE(pAbertura: TParametro);

    class procedure AbrirQueryItemDI(pAbertura: TParametro);
    class procedure AbrirQueryListaItemDI(pAbertura: TParametro);

    class procedure FecharQuery;

    class procedure AtualizarDadosNotaFiscal(pNF: Integer; pTipo: string);
    class procedure AtualizarDadosNotaFiscalNF(pNF: Integer);
    class function DuplicarNotaFiscal(pIdNF, pEmpresa: Integer; pTipo: string): Integer;

    destructor Destroy; override;
  End;


implementation

{ TNotaFiscalDuplicar }

uses UDMNotaFiscalDuplicar;

class procedure TNotaFiscalDuplicar.AbrirQuery(pAbertura: TParametro);
begin
  // Abrir Query Lista Itens
  TNotaFiscalDuplicar.AbrirQueryListaItens(pAbertura);
  TNotaFiscalDuplicar.AbrirQueryListaItemDI(pAbertura);

  TNotaFiscalDuplicar.AbrirQueryNFe(pAbertura);

  // Abrir Query para manutenção da Nota Fiscal
  DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL.Close;
  DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL.ParamByName('nf_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL.ParamByName('nf_id').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL.Open;
end;

class procedure TNotaFiscalDuplicar.AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item Nf
  DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL_ITEM.Close;
  DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL_ITEM.ParamByName('nfi_sequencia').AsInteger := pAbertura.pInteger02;
  DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL_ITEM.Open;
end;

class procedure TNotaFiscalDuplicar.AbrirQueryListaItens(pAberturaItem: TParametro);
begin
  DMNotaFiscalDuplicar.fdqryLISTA_NOTA_FISCAL_ITEM.Close;
  DMNotaFiscalDuplicar.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalDuplicar.fdqryLISTA_NOTA_FISCAL_ITEM.ParamByName('nfi_nota_fiscal').AsInteger := pAberturaItem.pInteger01;
  DMNotaFiscalDuplicar.fdqryLISTA_NOTA_FISCAL_ITEM.Open();
end;

class procedure TNotaFiscalDuplicar.AbrirQueryNFE(pAbertura: TParametro);
begin
  // Abrir Query para manutenção da Nota Fiscal
  DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL_NFE.Close;
  DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL_NFE.ParamByName('nfe_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL_NFE.ParamByName('nfe_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL_NFE.Open;
end;

class procedure TNotaFiscalDuplicar.AbrirQueryItemDI(
  pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item Nf
  DMNotaFiscalDuplicar.fdqryTB_NF_ITEM_DI.Close;
  DMNotaFiscalDuplicar.fdqryTB_NF_ITEM_DI.ParamByName('nfdi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalDuplicar.fdqryTB_NF_ITEM_DI.ParamByName('nfdi_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalDuplicar.fdqryTB_NF_ITEM_DI.ParamByName('nfdi_item').AsInteger := pAbertura.pInteger02;
  DMNotaFiscalDuplicar.fdqryTB_NF_ITEM_DI.Open;
end;

class procedure TNotaFiscalDuplicar.AbrirQueryListaItemDI(pAbertura: TParametro);
begin
  // Abrir Query para manutenção do Item Nf
  DMNotaFiscalDuplicar.fdqryLISTA_NF_ITEM_DI.Close;
  DMNotaFiscalDuplicar.fdqryLISTA_NF_ITEM_DI.ParamByName('nfdi_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaFiscalDuplicar.fdqryLISTA_NF_ITEM_DI.ParamByName('nfdi_nota_fiscal').AsInteger := pAbertura.pInteger01;
  DMNotaFiscalDuplicar.fdqryLISTA_NF_ITEM_DI.Open;
end;

class procedure TNotaFiscalDuplicar.FecharQuery;
begin
  DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL.Close;
  DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL_NFE.Close;
end;

class procedure TNotaFiscalDuplicar.AtualizarDadosNotaFiscal(pNF: Integer; pTipo: string);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalDuplicar.fdtrnsNotaFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_NOTA_FISCAL                                            ');
    Query.SQL.Add(' set                                                              ');
    Query.SQL.Add('     NF_NUMERO = NULL,                                            ');
    Query.SQL.Add('     NF_DT_LANCAMENTO = :NF_DT_LANCAMENTO,                        ');
    Query.SQL.Add('     NF_DT_EMISSAO = NULL,                                        ');
    Query.SQL.Add('     NF_DATA_SAIDA = NULL,                                        ');
    Query.SQL.Add('     NF_HORA_SAIDA = NULL,                                        ');

    if (pTipo = 'R') then
      Query.SQL.Add('     NF_STATUS = ''N'',                                         ')
    else
      Query.SQL.Add('     NF_STATUS = ''A'',                                         ');

    Query.SQL.Add('     NF_USUARIO = :NF_USUARIO                                     ');
    Query.SQL.Add(' where (NF_EMPRESA = :NF_EMPRESA) and                             ');
    Query.SQL.Add('       (NF_ID = :NF_ID)                                           ');
    Query.ParamByName('NF_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NF_ID').AsInteger := pNF;
    Query.ParamByName('NF_USUARIO').AsInteger := TGlobal.GetInstance.UsuId;
    Query.ParamByName('NF_DT_LANCAMENTO').AsDateTime := getNow;
    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

class procedure TNotaFiscalDuplicar.AtualizarDadosNotaFiscalNF(pNF: Integer);
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaFiscalDuplicar.fdtrnsNotaFiscal;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' update TB_NOTA_FISCAL_NFE                                 ');
    Query.SQL.Add(' set NFE_STATUS = NULL,                                    ');
    Query.SQL.Add('     NFE_CHAVE_ACESSO = NULL,                              ');
    Query.SQL.Add('     NFE_PROTOCOLO_AUT = NULL,                             ');
    Query.SQL.Add('     NFE_RECIBO = NULL,                                    ');
    Query.SQL.Add('     NFE_DATA_HORA_TRANS = NULL,                           ');
    Query.SQL.Add('     NFE_COD_RETORNO = NULL,                               ');
    Query.SQL.Add('     NFE_MSG_RETORNO = NULL,                               ');
    Query.SQL.Add('     NFE_CAMINHO_PDF = NULL,                               ');
    Query.SQL.Add('     NFE_CAMINHO_XML = NULL,                               ');
    Query.SQL.Add('     NFE_CAMINHO_XML_CANC = NULL,                          ');
    Query.SQL.Add('     NFE_CAMINHO_XML_AUT = NULL,                           ');
    Query.SQL.Add('     NFE_DATA_HORA_CANC = NULL,                            ');
    Query.SQL.Add('     NFE_PROTOCOLO_CANC = NULL,                            ');
    Query.SQL.Add('     NFE_MOTIVO_CANCELAMENTO = NULL,                       ');
    Query.SQL.Add('     NFE_USUARIO = :NFE_USUARIO,                           ');
    Query.SQL.Add('     NFE_USUARIO_CANCEL = NULL,                            ');
    Query.SQL.Add('     NFE_CAMINHO_XML_CCE = NULL,                           ');
    Query.SQL.Add('     NFE_DATA_HORA_CCE = NULL,                             ');
    Query.SQL.Add('     NFE_PROTOCOLO_CCE = NULL,                             ');
    Query.SQL.Add('     NFE_CORRECAO_CCE = NULL,                              ');
    Query.SQL.Add('     NFE_SEQUENCIA_CCE = NULL,                             ');
    Query.SQL.Add('     NFE_XML_CCE = NULL,                                   ');
    Query.SQL.Add('     NFE_XML = NULL,                                       ');
    Query.SQL.Add('     NFE_LOTE = NULL,                                      ');
    Query.SQL.Add('     NFE_XML_CANC = NULL,                                  ');
    Query.SQL.Add('     NFE_TIPO_CANCELAMENTO = NULL,                         ');
    Query.SQL.Add('     NFE_CHAVE_ACESSO_SUBSTITUTA = NULL,                   ');
    Query.SQL.Add('     NFE_CNF = NULL,                                       ');
    Query.SQL.Add('     NFE_XML_ENVIADO = NULL                                ');
    Query.SQL.Add(' where (NFE_EMPRESA = :NFE_EMPRESA) and                    ');
    Query.SQL.Add('       (NFE_NOTAFISCAL = :NFE_NOTAFISCAL)                  ');
    Query.ParamByName('NFE_EMPRESA').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('NFE_NOTAFISCAL').AsInteger := pNF;
    Query.ParamByName('NFE_USUARIO').AsInteger := TGlobal.GetInstance.UsuId;

    Query.ExecSQL;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

destructor TNotaFiscalDuplicar.Destroy;
begin
//  if (Assigned(QryAnterior)) then
//    FreeAndNil(QryAnterior);
  inherited;
end;

class function TNotaFiscalDuplicar.DuplicarNotaFiscal(pIdNF, pEmpresa: Integer; pTipo: string): Integer;
var
  vParametro: TParametro;
  vIDNotaFiscal: Integer;
  Query: TFDQuery;
  procedure DuplicarQueryNFe(pQuery: TFDQuery; pCampoID: String; pID, pEmpresaNova: Integer; pTransacao: TFDTransaction);
  var
    NovaQuery: TFDQuery;
    i, j: integer;
  begin
    NovaQuery := TFDQuery.Create(nil);
    try
      NovaQuery.Connection := DMBase.fdconBase;
      NovaQuery.Transaction := pTransacao;
      NovaQuery.Close;
      NovaQuery.SQL.Clear;
      NovaQuery.SQL.Text := pQuery.SQL.Text;
      NovaQuery.Open;

      NovaQuery.Insert;

      NovaQuery.FieldByName(pCampoID).AsInteger := pID;
      for i := 0 to NovaQuery.Fields.Count - 1 do
      begin
        if NovaQuery.Fields[i].FieldName = 'NF_EMPRESA' then
        begin
          if not(NovaQuery.Fields[i].FieldName = pCampoID) and not(NovaQuery.Fields[i].ReadOnly) then
            NovaQuery.Fields[i].Value := pEmpresaNova;
        end
        else
        if NovaQuery.Fields[i].FieldName = 'NFE_EMPRESA' then
        begin
          if not(NovaQuery.Fields[i].FieldName = pCampoID) and not(NovaQuery.Fields[i].ReadOnly) then
            NovaQuery.Fields[i].Value := pEmpresaNova;
        end
        else
        if NovaQuery.Fields[i].FieldName = 'NFI_EMPRESA' then
        begin
          if not(NovaQuery.Fields[i].FieldName = pCampoID) and not(NovaQuery.Fields[i].ReadOnly) then
            NovaQuery.Fields[i].Value := pEmpresaNova;
        end
        else
        if not(NovaQuery.Fields[i].FieldName = pCampoID) and not(NovaQuery.Fields[i].ReadOnly) then
          NovaQuery.Fields[i].Value := pQuery.FieldByName(NovaQuery.Fields[i].FieldName).Value;
      end;
      NovaQuery.Post;
    finally
      FreeAndNil(NovaQuery);
    end;
  end;
begin
  DMNotaFiscalDuplicar.fdtrnsNotaFiscal.StartTransaction;
  try

    vParametro.pInteger01 := pIdNF;
    TNotaFiscalDuplicar.AbrirQuery(vParametro);
    vIDNotaFiscal := TGlobal.GetInstance.proximoID('TB_NOTA_FISCAL', True, pEmpresa);
//    ConstruiSplash('Duplicando Nota Fiscal: ' + IntToStr(pIdNF) , 'V');
    try
      // Duplicar nota
      DuplicarQueryNFe(DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL,
                    'NF_ID',
                    vIDNotaFiscal,
                    pEmpresa,
                    DMNotaFiscalDuplicar.fdtrnsNotaFiscal);


      // Duplicar nota
      DuplicarQueryNFe(DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL_NFE,
                                        'NFE_NOTAFISCAL',
                                        vIDNotaFiscal,
                                        pEmpresa,
                                        DMNotaFiscalDuplicar.fdtrnsNotaFiscal);

      // Duplicar Itens
      DMNotaFiscalDuplicar.fdqryLISTA_NOTA_FISCAL_ITEM.First;
      while not(DMNotaFiscalDuplicar.fdqryLISTA_NOTA_FISCAL_ITEM.Eof) do
      begin

        vParametro.pInteger01 := DMNotaFiscalDuplicar.fdqryLISTA_NOTA_FISCAL_ITEMNFI_NOTA_FISCAL.AsInteger;
        vParametro.pInteger02 := DMNotaFiscalDuplicar.fdqryLISTA_NOTA_FISCAL_ITEMNFI_SEQUENCIA.AsInteger;
        TNotaFiscalDuplicar.AbrirQueryItem(vParametro);

        try
          DuplicarQueryNFe(DMNotaFiscalDuplicar.fdqryLISTA_NOTA_FISCAL_ITEM,
                           'NFI_NOTA_FISCAL',
                           vIDNotaFiscal,
                           pEmpresa,
                           DMNotaFiscalDuplicar.fdtrnsNotaFiscal);
        finally
          DMNotaFiscalDuplicar.fdqryTB_NOTA_FISCAL_ITEM.Close;
        end;

        DMNotaFiscalDuplicar.fdqryLISTA_NOTA_FISCAL_ITEM.Next;
      end;


    finally
      //DestruirSplash();
      TNotaFiscalDuplicar.FecharQuery;
    end;

    UClassAuditoria.AuditarQuery('TB_NOTA_FISCAL',
                                 'NOTA FISCAL',
                                 IntToStr(vIDNotaFiscal),
                                 'INCLUSAO POR DUPLICACAO DA NOTA FISCAL : ' +
                                 IntToStr(pIdNF),
                                 'I',
                                 getNow,
                                 nil,
                                 nil,
                                 DMNotaFiscalDuplicar.fdtrnsNotaFiscal,
                                 TGlobal.GetInstance.UsuId);
    DMNotaFiscalDuplicar.fdtrnsNotaFiscal.Commit;
    Result := vIDNotaFiscal;
  except
    on E: Exception do
    begin
      DMNotaFiscalDuplicar.fdtrnsNotaFiscal.Rollback;
      raise Exception.Create(E.Message);
    end;
  end;
end;

end.
