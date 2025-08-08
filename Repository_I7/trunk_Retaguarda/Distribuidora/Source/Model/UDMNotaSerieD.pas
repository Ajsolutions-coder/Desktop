unit UDMNotaSerieD;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, frxClass, frxDBSet;

type
  TDMNotaSerieD = class(TDataModule)
    fdtrnsNotaSerieD: TFDTransaction;
    fdqryLISTA_SERIE_D: TFDQuery;
    fdqryTB_SERIE_D: TFDQuery;
    dsLISTA_SERIE_D: TDataSource;
    dsTB_SERIE_D: TDataSource;
    fdqryLISTA_SERIE_DNFC_ID: TIntegerField;
    fdqryLISTA_SERIE_DNFC_DT_VENDA: TDateField;
    fdqryLISTA_SERIE_DNFC_SITUACAO: TStringField;
    fdqryLISTA_SERIE_DNFC_SUB_TOTAL: TBCDField;
    fdqryLISTA_SERIE_DNFC_VALOR_TOTAL: TBCDField;
    fdqryLISTA_SERIE_DNFC_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_SERIE_DUSU_NOME: TStringField;
    fdqryTB_SERIE_DNFC_EMPRESA: TIntegerField;
    fdqryTB_SERIE_DNFC_ID: TIntegerField;
    fdqryTB_SERIE_DNFC_DT_VENDA: TDateField;
    fdqryTB_SERIE_DNFC_SITUACAO: TStringField;
    fdqryTB_SERIE_DNFC_SUB_TOTAL: TBCDField;
    fdqryTB_SERIE_DNFC_VALOR_TOTAL: TBCDField;
    fdqryTB_SERIE_DNFC_VALOR_DESCONTO: TBCDField;
    fdqryTB_SERIE_DNFC_USUARIO: TIntegerField;
    fdqryTB_SERIE_DNFC_NUMERO: TIntegerField;
    fdqryLISTA_SERIE_D_ITENS: TFDQuery;
    dsLISTA_SERIE_D_ITENS: TDataSource;
    fdqryTB_SERIE_D_ITEM: TFDQuery;
    dsTB_SERIE_D_ITEM: TDataSource;
    fdqryLISTA_SERIE_D_ITENSNFCI_SEQUENCIA: TIntegerField;
    fdqryLISTA_SERIE_D_ITENSNFCI_PRODUTO: TIntegerField;
    fdqryLISTA_SERIE_D_ITENSNFCI_QUANTIDADE: TBCDField;
    fdqryLISTA_SERIE_D_ITENSNFCI_UNIDADE: TStringField;
    fdqryLISTA_SERIE_D_ITENSNFCI_VALOR_TOTAL: TBCDField;
    fdqryLISTA_SERIE_D_ITENSNFCI_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_SERIE_D_ITENSNFCI_SITUACAO: TStringField;
    fdqryLISTA_SERIE_D_ITENSNFCI_VALOR_UNITARIO: TBCDField;
    fdqryLISTA_SERIE_D_ITENSNFCI_SUB_TOTAL: TBCDField;
    fdqryLISTA_SERIE_D_ITENSNFCI_TRIBUTACAO: TStringField;
    fdqryLISTA_SERIE_D_ITENSNFCI_ALIQUOTA: TBCDField;
    fdqryLISTA_SERIE_D_ITENSNFCI_ICMS_VALOR: TBCDField;
    fdqryLISTA_SERIE_D_ITENSPRD_DESCRICAO: TStringField;
    fdqryTB_SERIE_D_ITEMNFCI_EMPRESA: TIntegerField;
    fdqryTB_SERIE_D_ITEMNFCI_NUMERO_NOTA: TIntegerField;
    fdqryTB_SERIE_D_ITEMNFCI_SEQUENCIA: TIntegerField;
    fdqryTB_SERIE_D_ITEMNFCI_PRODUTO: TIntegerField;
    fdqryTB_SERIE_D_ITEMNFCI_QUANTIDADE: TBCDField;
    fdqryTB_SERIE_D_ITEMNFCI_UNIDADE: TStringField;
    fdqryTB_SERIE_D_ITEMNFCI_VALOR_TOTAL: TBCDField;
    fdqryTB_SERIE_D_ITEMNFCI_VALOR_DESCONTO: TBCDField;
    fdqryTB_SERIE_D_ITEMNFCI_SITUACAO: TStringField;
    fdqryTB_SERIE_D_ITEMNFCI_VALOR_UNITARIO: TBCDField;
    fdqryTB_SERIE_D_ITEMNFCI_SUB_TOTAL: TBCDField;
    fdqryTB_SERIE_D_ITEMNFCI_TRIBUTACAO: TStringField;
    fdqryTB_SERIE_D_ITEMNFCI_ALIQUOTA: TBCDField;
    fdqryTB_SERIE_D_ITEMNFCI_ICMS_VALOR: TBCDField;
    fdqryPESQUISA_SERIE_D_ITEM: TFDQuery;
    fdqryPESQUISA_SERIE_D_ITEMNFCI_EMPRESA: TIntegerField;
    fdqryPESQUISA_SERIE_D_ITEMNFCI_NUMERO_NOTA: TIntegerField;
    fdqryPESQUISA_SERIE_D_ITEMNFCI_SEQUENCIA: TIntegerField;
    fdqryPESQUISA_SERIE_D_ITEMNFCI_SITUACAO: TStringField;
    fdqryTB_SERIE_DFC_VALOR_TOTAL: TCurrencyField;
    fdqryTB_SERIE_DFC_SUB_TOTAL: TCurrencyField;
    fdqryTB_SERIE_DFC_BC_ICMS: TCurrencyField;
    fdqryTB_SERIE_DFC_VALOR_ICMS: TCurrencyField;
    fdqryTB_SERIE_DFC_DESCONTO: TCurrencyField;
    fdqryTB_SERIE_D_ITEMNFCI_VALOR_ACRESCIMO: TBCDField;
    fdqryTB_SERIE_DNFC_VALOR_ACRESCIMO: TBCDField;
    fdqryLISTA_SERIE_DNFC_VALOR_ACRESCIMO: TBCDField;
    fdqryLISTA_SERIE_D_ITENSNFCI_NUMERO_NOTA: TIntegerField;
    fdqryLISTA_SERIE_D_ITENSNFCI_VALOR_ACRESCIMO: TBCDField;
    fdqryTB_SERIE_DFC_ACRESCIMO: TCurrencyField;
    fdqryLISTA_SERIE_DNFC_EMPRESA: TIntegerField;
    fdqryLISTA_SERIE_DNFC_USUARIO: TIntegerField;
    fdqryLISTA_SERIE_DNFC_NUMERO: TIntegerField;
    fdqryREL_ITENS_VENDIDOS: TFDQuery;
    frxdbREL_ITENS_VENDIDOS: TfrxDBDataset;
    frxREL_ITENS_VENDIDOS: TfrxReport;
    fdqryREL_ITENS_VENDIDOSNFCI_PRODUTO: TIntegerField;
    fdqryREL_ITENS_VENDIDOSNFCI_UNIDADE: TStringField;
    fdqryREL_ITENS_VENDIDOSNFCI_TRIBUTACAO: TStringField;
    fdqryREL_ITENS_VENDIDOSNFCI_ALIQUOTA: TBCDField;
    fdqryREL_ITENS_VENDIDOSNFCI_SITUACAO: TStringField;
    fdqryREL_ITENS_VENDIDOSPRD_DESCRICAO: TStringField;
    fdqryREL_ITENS_VENDIDOSNFCI_QUANTIDADE: TBCDField;
    fdqryREL_ITENS_VENDIDOSNFCI_VALOR_TOTAL: TBCDField;
    fdqryREL_ITENS_VENDIDOSNFCI_VALOR_DESCONTO: TBCDField;
    fdqryREL_ITENS_VENDIDOSNFCI_VALOR_ACRESCIMO: TBCDField;
    fdqryREL_ITENS_VENDIDOSNFCI_SUB_TOTAL: TBCDField;
    fdqryREL_ITENS_VENDIDOSNFCI_ICMS_VALOR: TBCDField;
    fdqryREL_ITENS_VENDIDOSNFC_NUMERO: TIntegerField;
    fdqryREL_ITENS_VENDIDOSNFC_DT_VENDA: TDateField;
    procedure fdqryTB_SERIE_DCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMNotaSerieD: TDMNotaSerieD;

implementation

uses
  UDMBase, UClassGlobal;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDMNotaSerieD.fdqryTB_SERIE_DCalcFields(DataSet: TDataSet);
var
  registro: TBookmark;
  vValorFalta, vValorTroco, vAcreDesc: Currency;
begin
  fdqryTB_SERIE_DFC_VALOR_TOTAL.AsCurrency := 0;
  fdqryTB_SERIE_DFC_SUB_TOTAL.AsCurrency   := 0;
  fdqryTB_SERIE_DFC_BC_ICMS.AsCurrency     := 0;
  fdqryTB_SERIE_DFC_VALOR_ICMS.AsCurrency  := 0;
  fdqryTB_SERIE_DFC_DESCONTO.AsCurrency    := 0;
  fdqryTB_SERIE_DFC_ACRESCIMO.AsCurrency    := 0;

  // Totalizar Cupom
  registro := fdqryLISTA_SERIE_D_ITENS.GetBookmark;
  fdqryLISTA_SERIE_D_ITENS.DisableControls;
  fdqryLISTA_SERIE_D_ITENS.First;

  while not(fdqryLISTA_SERIE_D_ITENS.Eof) do
  begin
    if (fdqryLISTA_SERIE_D_ITENSNFCI_SITUACAO.AsString = 'A') then
    begin
      fdqryTB_SERIE_DFC_SUB_TOTAL.AsCurrency   := TGlobal.GetInstance.Arredondar(fdqryTB_SERIE_DFC_SUB_TOTAL.AsCurrency +
                                                                                 fdqryLISTA_SERIE_D_ITENSNFCI_SUB_TOTAL.AsCurrency, 2);

      fdqryTB_SERIE_DFC_BC_ICMS.AsCurrency     := TGlobal.GetInstance.Arredondar(fdqryTB_SERIE_DFC_BC_ICMS.AsCurrency +
                                                                                 fdqryLISTA_SERIE_D_ITENSNFCI_SUB_TOTAL.AsCurrency, 2);

      fdqryTB_SERIE_DFC_VALOR_ICMS.AsCurrency  := TGlobal.GetInstance.Arredondar(fdqryTB_SERIE_DFC_VALOR_ICMS.AsCurrency +
                                                                                 (fdqryLISTA_SERIE_D_ITENSNFCI_ICMS_VALOR.AsCurrency), 2);

      fdqryTB_SERIE_DFC_DESCONTO.AsCurrency    := TGlobal.GetInstance.Arredondar(fdqryTB_SERIE_DFC_DESCONTO.AsCurrency +
                                                                                 fdqryLISTA_SERIE_D_ITENSNFCI_VALOR_DESCONTO.AsCurrency, 2);

      fdqryTB_SERIE_DFC_ACRESCIMO.AsCurrency   := TGlobal.GetInstance.Arredondar(fdqryTB_SERIE_DFC_ACRESCIMO.AsCurrency +
                                                                                 fdqryLISTA_SERIE_D_ITENSNFCI_VALOR_ACRESCIMO.AsCurrency, 2);

      fdqryTB_SERIE_DFC_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((fdqryTB_SERIE_DFC_SUB_TOTAL.AsCurrency +
                                                                                 fdqryTB_SERIE_DFC_ACRESCIMO.AsCurrency) -
                                                                                 fdqryTB_SERIE_DFC_DESCONTO.AsCurrency, 2);
    end;
    fdqryLISTA_SERIE_D_ITENS.Next;
  end;

  fdqryLISTA_SERIE_D_ITENS.EnableControls;

  if (Registro <> nil) and (fdqryLISTA_SERIE_D_ITENS.RecordCount > 0) then
  begin
    fdqryLISTA_SERIE_D_ITENS.GotoBookmark(Registro);
    fdqryLISTA_SERIE_D_ITENS.FreeBookmark(Registro);
  end;
end;

end.
