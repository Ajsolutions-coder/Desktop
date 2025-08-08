unit UClassNotaSerieD;

interface

uses UClassGlobal, DB, FireDAC.Comp.Client, UDMBase, SysUtils, Vcl.Forms,
     Vcl.Controls, Vcl.Dialogs;

  procedure AbrirQuery(pAbertura: TParametro);
  procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
  procedure AbrirQueryItem(pAbertura: TParametro);
  procedure MudarStatusSerieD(pStatus: String);
  procedure AbrirQueryPesquisaSerieD(pID, pItem: Integer);
  procedure FecharQueryPesquisaSerieD();
  procedure CancelarSerieDItem(pID, pItem: integer);
  procedure CalcularSerieD();
  function VerificaSeExisteNotaSerieD(pId: Integer): Boolean;

implementation

uses UDMNotaSerieD;

procedure AbrirQuery(pAbertura: TParametro);
begin
  // AbrirQuery Itens
  UClassNotaSerieD.AbrirQueryItem(pAbertura);

  DMNotaSerieD.fdqryTB_NOTA_SERIE_D.Close;
  DMNotaSerieD.fdqryTB_NOTA_SERIE_D.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaSerieD.fdqryTB_NOTA_SERIE_D.ParamByName('nfc_id').AsInteger := pAbertura.pInteger01;
  DMNotaSerieD.fdqryTB_NOTA_SERIE_D.Open;
end;

procedure IniciarCadastro(Acao: string; pAbertura: TParametro);
begin
  DMNotaSerieD.fdtrnsNotaSerieD.StartTransaction;
  DMNotaSerieD.fdqryTB_NOTA_SERIE_D.Close;
  if (Acao = 'I') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);

    // 2 - Incluir o novo registro
    DMNotaSerieD.fdqryTB_NOTA_SERIE_D.Insert;

    // 3 - Buscar o ultimo sequencial
    DMNotaSerieD.fdqryTB_NOTA_SERIE_DNFC_EMPRESA.AsInteger   := TGlobal.GetInstance.EmpId;
    DMNotaSerieD.fdqryTB_NOTA_SERIE_DNFC_ID.AsInteger        := pAbertura.pInteger01;
    DMNotaSerieD.fdqryTB_NOTA_SERIE_DNFC_NUMERO.AsInteger    := pAbertura.pInteger01;
    DMNotaSerieD.fdqryTB_NOTA_SERIE_DNFC_DT_VENDA.AsDateTime := pAbertura.pData01;

    // 4 - Preecher os campos chave
    DMNotaSerieD.fdqryTB_NOTA_SERIE_DNFC_SITUACAO.AsString         := 'A';
    DMNotaSerieD.fdqryTB_NOTA_SERIE_DNFC_VALOR_TOTAL.AsCurrency    := 0;
    DMNotaSerieD.fdqryTB_NOTA_SERIE_DNFC_SUB_TOTAL.AsCurrency      := 0;
    DMNotaSerieD.fdqryTB_NOTA_SERIE_DNFC_VALOR_DESCONTO.AsCurrency := 0;

    // 5 - Aplicar um commit não cíclico
    if (DMNotaSerieD.fdqryTB_NOTA_SERIE_D.State in [dsEdit, dsInsert]) then
      DMNotaSerieD.fdqryTB_NOTA_SERIE_D.Post;

    if (DMNotaSerieD.fdtrnsNotaSerieD.Active) then
      DMNotaSerieD.fdtrnsNotaSerieD.CommitRetaining;

    // 6 - Colocar o dataset em modo de edição
    DMNotaSerieD.fdqryTB_NOTA_SERIE_D.Edit;
  end;
  if (Acao = 'A') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
    // 2 - Colocar o dataset em modo de edição
    DMNotaSerieD.fdqryTB_NOTA_SERIE_D.Edit;
  end;
  if (Acao = 'E') or (Acao = 'V') then
  begin
    // 1 - Abrir o dataset
    AbrirQuery(pAbertura);
  end;
end;

// Item
procedure AbrirQueryItem(pAbertura: TParametro);
begin
  // Abrir Query para manutenção de Nota Série D
  DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.Close;
  DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.ParamByName('nfci_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.ParamByName('nfci_id').AsInteger := pAbertura.pInteger02;
  DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.Open;
end;

procedure MudarStatusSerieD(pStatus: String);
begin
  if not(DMNotaSerieD.fdqryTB_NOTA_SERIE_D.State in [dsInsert, dsEdit]) then
    DMNotaSerieD.fdqryTB_NOTA_SERIE_D.Edit;

  DMNotaSerieD.fdqryTB_NOTA_SERIE_DNFC_SITUACAO.AsString := pStatus;
  DMNotaSerieD.fdqryTB_NOTA_SERIE_D.Post;

  // 5 - Aplicar um commit não cíclico
  if (DMNotaSerieD.fdtrnsNotaSerieD.Active) then
    DMNotaSerieD.fdtrnsNotaSerieD.CommitRetaining;

  // Voltar query para Edição
  DMNotaSerieD.fdqryTB_NOTA_SERIE_D.Edit;
end;

procedure CancelarSerieDItem(pID, pItem: integer);
begin
  // 1 - Abrir o dataset
  UClassNotaSerieD.AbrirQueryPesquisaSerieD(pID, pItem);

  DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.Locate('NFCI_SEQUENCIA', pItem);
  DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.Edit;
    DMNotaSerieD.fdqryTB_NOTA_SERIE_DNFC_SITUACAO.AsString := 'C';
  DMNotaSerieD.fdqryTB_NOTA_SERIE_D_ITEM.Post;

  // 5 - Aplicar um commit não cíclico
  if (DMNotaSerieD.fdtrnsNotaSerieD.Active) then
    DMNotaSerieD.fdtrnsNotaSerieD.CommitRetaining;

  UClassNotaSerieD.CalcularSerieD();

  // Fechar Query
  FecharQueryPesquisaSerieD();
end;

procedure AbrirQueryPesquisaSerieD(pID, pItem: Integer);
begin
  DMNotaSerieD.fdqryPESQUISA_SERIE_D_ITEM.Close;
  DMNotaSerieD.fdqryPESQUISA_SERIE_D_ITEM.ParamByName('cfii_empresa').AsInteger := TGlobal.GetInstance.EmpId;
  DMNotaSerieD.fdqryPESQUISA_SERIE_D_ITEM.ParamByName('cfii_cupom_fiscal').AsInteger := pID;
  DMNotaSerieD.fdqryPESQUISA_SERIE_D_ITEM.ParamByName('cfii_produto').AsInteger := pItem;
  DMNotaSerieD.fdqryPESQUISA_SERIE_D_ITEM.Open;
end;

procedure FecharQueryPesquisaSerieD();
begin
  DMNotaSerieD.fdqryPESQUISA_SERIE_D_ITEM.Close;
end;

procedure CalcularSerieD();
begin
  DMNotaSerieD.fdqryTB_NOTA_SERIE_DCalcFields(DMNotaSerieD.fdqryTB_NOTA_SERIE_D);
  if (DMNotaSerieD.fdqryTB_NOTA_SERIE_D.State in [dsInsert, dsEdit]) then
  begin
    DMNotaSerieD.fdqryTB_NOTA_SERIE_DNFC_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaSerieD.fdqryTB_NOTA_SERIE_DFC_SUB_TOTAL.AsCurrency, 2);
    DMNotaSerieD.fdqryTB_NOTA_SERIE_DNFC_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaSerieD.fdqryTB_NOTA_SERIE_DFC_VALOR_TOTAL.AsCurrency, 2);
    DMNotaSerieD.fdqryTB_NOTA_SERIE_DNFC_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaSerieD.fdqryTB_NOTA_SERIE_DFC_VALOR_DESCONTO.AsCurrency, 2);
    DMNotaSerieD.fdqryTB_NOTA_SERIE_DNFC_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar(DMNotaSerieD.fdqryTB_NOTA_SERIE_DFC_VALOR_ACRESCIMO.AsCurrency, 2);
  end;
  // 5 - Aplicar um commit não cíclico
  if (DMNotaSerieD.fdqryTB_NOTA_SERIE_D.State in [dsEdit, dsInsert]) then
    DMNotaSerieD.fdqryTB_NOTA_SERIE_D.Post;

  if (DMNotaSerieD.fdtrnsNotaSerieD.Active) then
    DMNotaSerieD.fdtrnsNotaSerieD.CommitRetaining;

  // 6 - Colocar o dataset em modo de edição
  DMNotaSerieD.fdqryTB_NOTA_SERIE_D.Edit;

end;

function VerificaSeExisteNotaSerieD(pId: Integer): Boolean;
var
  Query: TFDQuery;
begin
  Query := TFDQuery.Create(nil);
  try
    Query.Connection := DMBase.fdconBase;
    Query.Transaction := DMNotaSerieD.fdtrnsNotaSerieD;
    Query.Close;
    Query.SQL.Clear;
    Query.SQL.Add(' select                                                    ');
    Query.SQL.Add('     tb_nota_fiscal_consumidor.nfc_id                      ');
    Query.SQL.Add(' from tb_nota_fiscal_consumidor                            ');
    Query.SQL.Add(' where                                                     ');
    Query.SQL.Add('  (tb_nota_fiscal_consumidor.nfc_empresa = :nfc_empresa)   ');
    Query.SQL.Add(' and                                                       ');
    Query.SQL.Add('  (tb_nota_fiscal_consumidor.nfc_id = :nfc_id)             ');
    Query.ParamByName('nfc_empresa').AsInteger := TGlobal.GetInstance.EmpId;
    Query.ParamByName('nfc_id').AsInteger := pId;
    Query.Open;
    if (Query.RecordCount > 0) then
      Result := True
    else
      Result := False;
    Query.Close;
  finally
    FreeAndNil(Query);
  end;
end;

end.
