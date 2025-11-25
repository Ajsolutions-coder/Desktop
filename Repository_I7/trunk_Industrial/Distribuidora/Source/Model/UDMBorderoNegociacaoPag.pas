unit UDMBorderoNegociacaoPag;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMBorderoNegociacaoPag = class(TDataModule)
    fdtrnsBorderoNegociacaoPag: TFDTransaction;
    fdqryLISTA_BORDERO_NEG: TFDQuery;
    dsLISTA_BORDERO_NEG: TDataSource;
    fdqryLISTA_BORDERO_NEGBDN_EMPRESA: TIntegerField;
    fdqryLISTA_BORDERO_NEGBDN_ID: TIntegerField;
    fdqryLISTA_BORDERO_NEGBDN_CLIENTE: TIntegerField;
    fdqryLISTA_BORDERO_NEGBDN_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_BORDERO_NEGBDN_DT_EMISSAO: TDateField;
    fdqryLISTA_BORDERO_NEGBDN_VALOR: TBCDField;
    fdqryLISTA_BORDERO_NEGBDN_STATUS: TStringField;
    fdqryLISTA_BORDERO_NEGCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_BORDERO_NEGUSU_LOGIN: TStringField;
    fdqryTB_BORDERO_NEG: TFDQuery;
    dsTB_BORDERO_NEG: TDataSource;
    fdqryTB_BORDERO_NEGBDN_EMPRESA: TIntegerField;
    fdqryTB_BORDERO_NEGBDN_ID: TIntegerField;
    fdqryTB_BORDERO_NEGBDN_CLIENTE: TIntegerField;
    fdqryTB_BORDERO_NEGBDN_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_BORDERO_NEGBDN_DT_EMISSAO: TDateField;
    fdqryTB_BORDERO_NEGBDN_USUARIO: TIntegerField;
    fdqryTB_BORDERO_NEGBDN_STATUS: TStringField;
    fdqryTB_BORDERO_NEGBDN_VALOR: TBCDField;
    fdqryLISTA_BORDERO_NEG_ITEM: TFDQuery;
    fdqryLISTA_BORDERO_NEG_ITEMFC_VALOR_TOTAL: TCurrencyField;
    dsLISTA_BORDERO_NEG_ITEM: TDataSource;
    fdqryTB_BORDERO_NEGFC_VALOR_CREDITO: TCurrencyField;
    fdqryTB_BORDERO_NEGFC_VALOR_JUROS: TCurrencyField;
    fdqryTB_BORDERO_NEGBDN_VALOR_JUROS: TBCDField;
    fdqryTB_BORDERO_NEGBDN_VALOR_CREDITO: TBCDField;
    fdqryLISTA_BORDERO_NEG_ITEMBNI_EMPRESA: TIntegerField;
    fdqryLISTA_BORDERO_NEG_ITEMBNI_BORDERO_NEGOCIACAO: TIntegerField;
    fdqryLISTA_BORDERO_NEG_ITEMBNI_SEQUENCIAL: TIntegerField;
    fdqryLISTA_BORDERO_NEG_ITEMBNI_RECEBIMENTO: TIntegerField;
    fdqryLISTA_BORDERO_NEG_ITEMBNI_VALOR_ABERTO: TBCDField;
    fdqryLISTA_BORDERO_NEG_ITEMBNI_VALOR_RECEBIDO: TBCDField;
    fdqryLISTA_BORDERO_NEG_ITEMBNI_VALOR_JUROS: TBCDField;
    fdqryLISTA_BORDERO_NEG_ITEMBNI_VALOR_CREDITO: TBCDField;
    fdqryLISTA_BORDERO_NEG_ITEMREC_DOCUMENTO: TStringField;
    fdqryLISTA_BORDERO_NEG_ITEMREC_TIPO: TStringField;
    fdqryLISTA_BORDERO_NEG_ITEMREC_STATUS: TStringField;
    fdqryLISTA_BORDERO_NEG_ITEMREC_DT_EMISSAO: TDateField;
    fdqryLISTA_BORDERO_NEG_ITEMREC_DT_VENCIMENTO: TDateField;
    fdqryLISTA_BORDERO_NEG_ITEMREC_ORIGEM: TStringField;
    fdqryLISTA_BORDERO_NEG_ITEMREC_ID_ORIGEM: TIntegerField;
    fdqryLISTA_BORDERO_NEG_ITEMREC_COBRAR_JUROS: TStringField;
    fdqryLISTA_BORDERO_NEG_ITEMVALOR_DOCUMENTO: TBCDField;
    fdqryTB_BORDERO_NEGFC_TOTAL_RECEBIDO: TCurrencyField;
    fdqryTB_BORDERO_NEGFC_VALOR_RECEBIMENTO: TCurrencyField;
    fdqryTB_BORDERO_NEGFC_TOTAL_RECEBER: TCurrencyField;
    fdqryTB_BORDERO_NEGBDN_PARCELAS: TIntegerField;
    fdqryTB_BORDERO_NEGBDN_INTERVALO: TIntegerField;
    fdqryTB_BORDERO_NEGBDN_VALOR_RECEBER: TBCDField;
    fdqryTB_BORDERO_NEGFC_TOTAL_DIFERENCA: TCurrencyField;
    fdqryLISTA_BORDERO_NEG_ITEMREC_ID: TIntegerField;
    fdqryTB_BORDERO_NEGFC_NOVO_VALOR_REC: TCurrencyField;
    fdqryTB_BORDERO_NEGFC_NOVA_DIFERENCA: TCurrencyField;
    fdqryLISTA_BORDERO_NEG_ITEMREC_VENDEDOR: TIntegerField;
    fdqryLISTA_BORDERO_NEG_ITEMVDR_FANTASIA_APELIDO: TStringField;
    fdqrySEL_PAGAMENTOS: TFDQuery;
    fdqrySEL_PAGAMENTOSPAG_SELECIONADO: TStringField;
    fdqrySEL_PAGAMENTOSPAG_TIPO: TStringField;
    fdqrySEL_PAGAMENTOSPAG_STATUS: TStringField;
    fdqrySEL_PAGAMENTOSPAG_ID: TIntegerField;
    fdqrySEL_PAGAMENTOSPAG_DOCUMENTO: TStringField;
    fdqrySEL_PAGAMENTOSPAG_DT_EMISSAO: TDateField;
    fdqrySEL_PAGAMENTOSPAG_DT_VENCIMENTO: TDateField;
    fdqrySEL_PAGAMENTOSPAG_VALOR: TBCDField;
    fdqrySEL_PAGAMENTOSVALOR_DOCUMENTO: TBCDField;
    fdqrySEL_PAGAMENTOSVALOR_ABERTO: TBCDField;
    fdqrySEL_PAGAMENTOSPAG_VALOR_DESCONTO: TBCDField;
    fdqrySEL_PAGAMENTOSPAG_VALOR_ACRESCIMO: TBCDField;
    fdqrySEL_PAGAMENTOSPAG_PARCELA: TStringField;
    fdqrySEL_PAGAMENTOSPAG_EMPRESA: TIntegerField;
    fdqrySEL_PAGAMENTOSPAG_FORNECEDOR: TIntegerField;
    fdqrySEL_PAGAMENTOSFOR_RSOCIAL_NOME: TStringField;
    dsSEL_PAGAMENTOS: TDataSource;
    fdqryLISTA_PAGAMENTO: TFDQuery;
    fdqryLISTA_PAGAMENTOPAG_STATUS: TStringField;
    fdqryLISTA_PAGAMENTOPAG_ID: TIntegerField;
    fdqryLISTA_PAGAMENTOPAG_DT_EMISSAO: TDateField;
    fdqryLISTA_PAGAMENTOPAG_DOCUMENTO: TStringField;
    fdqryLISTA_PAGAMENTOPARCELA: TStringField;
    fdqryLISTA_PAGAMENTOPAG_DT_VENCIMENTO: TDateField;
    fdqryLISTA_PAGAMENTOVALOR_DOCUMENTO: TBCDField;
    fdqryLISTA_PAGAMENTOVALOR_ABERTO: TBCDField;
    fdqryLISTA_PAGAMENTOPAG_FORNECEDOR: TIntegerField;
    fdqryLISTA_PAGAMENTOPAG_VALOR: TBCDField;
    fdqryLISTA_PAGAMENTOPAG_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_PAGAMENTOPAG_VALOR_ACRESCIMO: TBCDField;
    fdqryLISTA_PAGAMENTOPAG_USUARIO: TIntegerField;
    fdqryLISTA_PAGAMENTOPAG_ABERTO: TStringField;
    fdqryLISTA_PAGAMENTOPAG_ORIGEM: TStringField;
    fdqryLISTA_PAGAMENTOPAG_ID_ORIGEM: TIntegerField;
    fdqryLISTA_PAGAMENTODATA_ULT_PAG: TDateField;
    fdqryLISTA_PAGAMENTOVALOR_PAGO: TBCDField;
    dsLISTA_PAGAMENTO: TDataSource;
    fdqrySEL_PAGAMENTOSFC_VALOR_TOTAL: TCurrencyField;
    fdqrySEL_PAGAMENTOSFC_DIAS_ATRASO: TIntegerField;
    fdqrySEL_PAGAMENTOSFC_VALOR_RECEBER: TCurrencyField;
    fdqrySEL_PAGAMENTOSJUROS_ABERTO: TBCDField;
    procedure fdqrySEL_RECEBIMENTOSCalcFields(DataSet: TDataSet);
    procedure fdqryTB_BORDERO_NEGCalcFields(DataSet: TDataSet);
    procedure fdqryLISTA_BORDERO_NEG_ITEMCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMBorderoNegociacaoPag: TDMBorderoNegociacaoPag;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UClassGlobal;

{$R *.dfm}

procedure TDMBorderoNegociacaoPag.fdqryLISTA_BORDERO_NEG_ITEMCalcFields(
  DataSet: TDataSet);
begin
  if (fdqryLISTA_BORDERO_NEG_ITEMREC_COBRAR_JUROS.AsString = 'S') then
  begin
    fdqryLISTA_BORDERO_NEG_ITEMFC_VALOR_TOTAL.AsFloat := (fdqryLISTA_BORDERO_NEG_ITEMVALOR_DOCUMENTO.AsFloat + fdqryLISTA_BORDERO_NEG_ITEMBNI_VALOR_JUROS.AsFloat);
  end
  else
  begin
    fdqryLISTA_BORDERO_NEG_ITEMFC_VALOR_TOTAL.AsFloat   := fdqryLISTA_BORDERO_NEG_ITEMVALOR_DOCUMENTO.AsFloat;
  end;
end;

procedure TDMBorderoNegociacaoPag.fdqrySEL_RECEBIMENTOSCalcFields(
  DataSet: TDataSet);
begin
  fdqrySEL_PAGAMENTOSFC_DIAS_ATRASO.AsCurrency := getDate - fdqrySEL_PAGAMENTOSPAG_DT_VENCIMENTO.AsDateTime;

//  if (fdqrySEL_PAGAMENTOSPAG_COBRAR_JUROS.AsString = 'S') then
//  begin
//    fdqrySEL_PAGAMENTOSFC_VALOR_TOTAL.AsFloat := (fdqrySEL_PAGAMENTOSVALOR_DOCUMENTO.AsFloat + fdqrySEL_PAGAMENTOSJUROS_ABERTO.AsFloat);
//    fdqrySEL_PAGAMENTOSFC_VALOR_RECEBER.AsFloat := (fdqrySEL_PAGAMENTOSVALOR_ABERTO.AsFloat);
//  end
//  else
//  begin
    fdqrySEL_PAGAMENTOSFC_VALOR_TOTAL.AsFloat   := fdqrySEL_PAGAMENTOSVALOR_DOCUMENTO.AsFloat;
    fdqrySEL_PAGAMENTOSFC_VALOR_RECEBER.AsFloat := fdqrySEL_PAGAMENTOSVALOR_ABERTO.AsFloat;
//  end;

end;

procedure TDMBorderoNegociacaoPag.fdqryTB_BORDERO_NEGCalcFields(DataSet: TDataSet);
var
  registro: TBookmark;
begin
  fdqryTB_BORDERO_NEGFC_TOTAL_RECEBIDO.AsFloat := 0;
  fdqryTB_BORDERO_NEGFC_VALOR_RECEBIMENTO.AsFloat := 0;
  fdqryTB_BORDERO_NEGFC_VALOR_CREDITO.AsFloat := 0;
  fdqryTB_BORDERO_NEGFC_VALOR_JUROS.AsFloat := 0;

  fdqryTB_BORDERO_NEGFC_NOVO_VALOR_REC.AsFloat := 0;
  fdqryTB_BORDERO_NEGFC_NOVA_DIFERENCA.AsFloat := 0;

  registro := fdqryLISTA_BORDERO_NEG_ITEM.GetBookmark;
  fdqryLISTA_BORDERO_NEG_ITEM.DisableControls;
  try
    fdqryLISTA_BORDERO_NEG_ITEM.First;
    while not(fdqryLISTA_BORDERO_NEG_ITEM.Eof) do
    begin
      { separar os totais de crédito }
      if (fdqryLISTA_BORDERO_NEG_ITEMREC_TIPO.AsString = 'CR') then
      begin
        fdqryTB_BORDERO_NEGFC_VALOR_CREDITO.AsFloat := fdqryTB_BORDERO_NEGFC_VALOR_CREDITO.AsFloat + fdqryLISTA_BORDERO_NEG_ITEMBNI_VALOR_ABERTO.AsFloat;
      end
      else
      if (fdqryLISTA_BORDERO_NEG_ITEMREC_TIPO.AsString = 'JR') then
      begin
        fdqryTB_BORDERO_NEGFC_VALOR_JUROS.AsFloat := fdqryTB_BORDERO_NEGFC_VALOR_JUROS.AsFloat + fdqryLISTA_BORDERO_NEG_ITEMBNI_VALOR_ABERTO.AsFloat;
      end
      else
      if (fdqryLISTA_BORDERO_NEG_ITEMREC_TIPO.AsString = 'DP') then
      begin
        fdqryTB_BORDERO_NEGFC_VALOR_RECEBIMENTO.AsFloat := fdqryTB_BORDERO_NEGFC_VALOR_RECEBIMENTO.AsFloat + fdqryLISTA_BORDERO_NEG_ITEMBNI_VALOR_ABERTO.AsFloat;
      end;
      fdqryLISTA_BORDERO_NEG_ITEM.Next;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_BORDERO_NEG_ITEM.RecordCount > 0) then
    begin
      fdqryLISTA_BORDERO_NEG_ITEM.GotoBookmark(Registro);
      fdqryLISTA_BORDERO_NEG_ITEM.FreeBookmark(Registro);
    end;
    fdqryLISTA_BORDERO_NEG_ITEM.EnableControls;
  end;

  fdqryTB_BORDERO_NEGFC_TOTAL_RECEBIDO.AsFloat := fdqryTB_BORDERO_NEGFC_VALOR_CREDITO.AsFloat;

  fdqryTB_BORDERO_NEGFC_TOTAL_RECEBER.AsFloat   := fdqryTB_BORDERO_NEGFC_VALOR_RECEBIMENTO.AsFloat + fdqryTB_BORDERO_NEGFC_VALOR_JUROS.AsFloat;
  fdqryTB_BORDERO_NEGFC_TOTAL_DIFERENCA.AsFloat := fdqryTB_BORDERO_NEGFC_TOTAL_RECEBER.AsFloat - fdqryTB_BORDERO_NEGFC_TOTAL_RECEBIDO.AsFloat;

  registro := fdqryLISTA_PAGAMENTO.GetBookmark;
  fdqryLISTA_PAGAMENTO.DisableControls;
  try
    fdqryLISTA_PAGAMENTO.First;
    if (fdqryLISTA_PAGAMENTO.RecordCount > 0) then
    begin
      while not(fdqryLISTA_PAGAMENTO.Eof) do
      begin
        fdqryTB_BORDERO_NEGFC_NOVO_VALOR_REC.AsFloat := fdqryTB_BORDERO_NEGFC_NOVO_VALOR_REC.AsFloat + fdqryLISTA_PAGAMENTOPAG_VALOR.AsFloat;
        fdqryTB_BORDERO_NEGFC_NOVA_DIFERENCA.AsFloat := (fdqryTB_BORDERO_NEGFC_TOTAL_RECEBER.AsFloat -
                                                        fdqryTB_BORDERO_NEGFC_NOVO_VALOR_REC.AsFloat) -
                                                        fdqryTB_BORDERO_NEGFC_VALOR_CREDITO.AsFloat;
        fdqryLISTA_PAGAMENTO.Next;
      end;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_PAGAMENTO.RecordCount > 0) then
    begin
      fdqryLISTA_PAGAMENTO.GotoBookmark(Registro);
      fdqryLISTA_PAGAMENTO.FreeBookmark(Registro);
    end;
    fdqryLISTA_PAGAMENTO.EnableControls;
  end;
end;

end.
