unit UDMBorderoNegociacao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMBorderoNegociacao = class(TDataModule)
    fdtrnsBorderoNegociacao: TFDTransaction;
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
    fdqrySEL_RECEBIMENTOS: TFDQuery;
    fdqrySEL_RECEBIMENTOSREC_SELECIONADO: TStringField;
    fdqrySEL_RECEBIMENTOSREC_TIPO: TStringField;
    fdqrySEL_RECEBIMENTOSREC_STATUS: TStringField;
    fdqrySEL_RECEBIMENTOSREC_ID: TIntegerField;
    fdqrySEL_RECEBIMENTOSREC_DOCUMENTO: TStringField;
    fdqrySEL_RECEBIMENTOSREC_DT_EMISSAO: TDateField;
    fdqrySEL_RECEBIMENTOSREC_DT_VENCIMENTO: TDateField;
    fdqrySEL_RECEBIMENTOSVALOR_DOCUMENTO: TBCDField;
    fdqrySEL_RECEBIMENTOSVALOR_ABERTO: TBCDField;
    fdqrySEL_RECEBIMENTOSREC_ORIGEM: TStringField;
    fdqrySEL_RECEBIMENTOSREC_ID_ORIGEM: TIntegerField;
    fdqrySEL_RECEBIMENTOSREC_EMPRESA: TIntegerField;
    fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS: TStringField;
    fdqrySEL_RECEBIMENTOSREC_JUROS: TBCDField;
    fdqrySEL_RECEBIMENTOSFC_VALOR_TOTAL: TCurrencyField;
    fdqrySEL_RECEBIMENTOSFC_DIAS_ATRASO: TIntegerField;
    fdqrySEL_RECEBIMENTOSFC_VALOR_RECEBER: TCurrencyField;
    fdqrySEL_RECEBIMENTOSREC_VALOR_JUROS: TBCDField;
    fdqrySEL_RECEBIMENTOSJUROS_ABERTO: TBCDField;
    fdqrySEL_RECEBIMENTOSREC_VALOR_DESCONTO: TBCDField;
    dsSEL_RECEBIMENTOS: TDataSource;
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
    fdqryLISTA_RECEBIMENTO: TFDQuery;
    dsLISTA_RECEBIMENTO: TDataSource;
    fdqryLISTA_RECEBIMENTOREC_ID: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_EMPRESA: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_STATUS: TStringField;
    fdqryLISTA_RECEBIMENTOREC_CLIENTE: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField;
    fdqryLISTA_RECEBIMENTOREC_DT_EMISSAO: TDateField;
    fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField;
    fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO: TBCDField;
    fdqryLISTA_RECEBIMENTOVALOR_ABERTO: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_VALOR: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_BOLETO: TStringField;
    fdqryLISTA_RECEBIMENTOREC_ORIGEM: TStringField;
    fdqryLISTA_RECEBIMENTOREC_ID_ORIGEM: TIntegerField;
    fdqryTB_BORDERO_NEGBDN_PARCELAS: TIntegerField;
    fdqryTB_BORDERO_NEGBDN_INTERVALO: TIntegerField;
    fdqryTB_BORDERO_NEGBDN_VALOR_RECEBER: TBCDField;
    fdqryTB_BORDERO_NEGFC_TOTAL_DIFERENCA: TCurrencyField;
    fdqryLISTA_BORDERO_NEG_ITEMREC_ID: TIntegerField;
    fdqryTB_BORDERO_NEGFC_NOVO_VALOR_REC: TCurrencyField;
    fdqryTB_BORDERO_NEGFC_NOVA_DIFERENCA: TCurrencyField;
    fdqryLISTA_BORDERO_NEG_ITEMREC_VENDEDOR: TIntegerField;
    fdqryLISTA_BORDERO_NEG_ITEMVDR_FANTASIA_APELIDO: TStringField;
    fdqrySEL_RECEBIMENTOSREC_VENDEDOR: TIntegerField;
    fdqrySEL_RECEBIMENTOSVDR_FANTASIA_APELIDO: TStringField;
    procedure fdqrySEL_RECEBIMENTOSCalcFields(DataSet: TDataSet);
    procedure fdqryTB_BORDERO_NEGCalcFields(DataSet: TDataSet);
    procedure fdqryLISTA_BORDERO_NEG_ITEMCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMBorderoNegociacao: TDMBorderoNegociacao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UClassGlobal;

{$R *.dfm}

procedure TDMBorderoNegociacao.fdqryLISTA_BORDERO_NEG_ITEMCalcFields(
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

procedure TDMBorderoNegociacao.fdqrySEL_RECEBIMENTOSCalcFields(
  DataSet: TDataSet);
begin
  fdqrySEL_RECEBIMENTOSFC_DIAS_ATRASO.AsCurrency := getDate - fdqrySEL_RECEBIMENTOSREC_DT_VENCIMENTO.AsDateTime;

  if (fdqrySEL_RECEBIMENTOSREC_COBRAR_JUROS.AsString = 'S') then
  begin
    fdqrySEL_RECEBIMENTOSFC_VALOR_TOTAL.AsFloat := (fdqrySEL_RECEBIMENTOSVALOR_DOCUMENTO.AsFloat + fdqrySEL_RECEBIMENTOSJUROS_ABERTO.AsFloat);
    fdqrySEL_RECEBIMENTOSFC_VALOR_RECEBER.AsFloat := (fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat);
  end
  else
  begin
    fdqrySEL_RECEBIMENTOSFC_VALOR_TOTAL.AsFloat   := fdqrySEL_RECEBIMENTOSVALOR_DOCUMENTO.AsFloat;
    fdqrySEL_RECEBIMENTOSFC_VALOR_RECEBER.AsFloat := fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;
  end;

end;

procedure TDMBorderoNegociacao.fdqryTB_BORDERO_NEGCalcFields(DataSet: TDataSet);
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

  registro := fdqryLISTA_RECEBIMENTO.GetBookmark;
  fdqryLISTA_RECEBIMENTO.DisableControls;
  try
    fdqryLISTA_RECEBIMENTO.First;
    if (fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    begin
      while not(fdqryLISTA_RECEBIMENTO.Eof) do
      begin
        fdqryTB_BORDERO_NEGFC_NOVO_VALOR_REC.AsFloat := fdqryTB_BORDERO_NEGFC_NOVO_VALOR_REC.AsFloat + fdqryLISTA_RECEBIMENTOREC_VALOR.AsFloat;
        fdqryTB_BORDERO_NEGFC_NOVA_DIFERENCA.AsFloat := (fdqryTB_BORDERO_NEGFC_TOTAL_RECEBER.AsFloat -
                                                        fdqryTB_BORDERO_NEGFC_NOVO_VALOR_REC.AsFloat) -
                                                        fdqryTB_BORDERO_NEGFC_VALOR_CREDITO.AsFloat;
        fdqryLISTA_RECEBIMENTO.Next;
      end;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    begin
      fdqryLISTA_RECEBIMENTO.GotoBookmark(Registro);
      fdqryLISTA_RECEBIMENTO.FreeBookmark(Registro);
    end;
    fdqryLISTA_RECEBIMENTO.EnableControls;
  end;
end;

end.
