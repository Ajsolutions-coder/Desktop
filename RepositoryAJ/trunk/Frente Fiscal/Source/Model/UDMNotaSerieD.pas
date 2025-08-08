unit UDMNotaSerieD;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf;

type
  TDMNotaSerieD = class(TDataModule)
    fdtrnsNotaSerieD: TFDTransaction;
    fdqryTB_NOTA_SERIE_D: TFDQuery;
    dsTB_NOTA_SERIE_D: TDataSource;
    fdqryTB_NOTA_SERIE_D_ITEM: TFDQuery;
    dsTB_NOTA_SERIE_D_ITEM: TDataSource;
    fdqryTB_NOTA_SERIE_DNFC_EMPRESA: TIntegerField;
    fdqryTB_NOTA_SERIE_DNFC_ID: TIntegerField;
    fdqryTB_NOTA_SERIE_DNFC_DT_VENDA: TDateField;
    fdqryTB_NOTA_SERIE_DNFC_SUB_TOTAL: TBCDField;
    fdqryTB_NOTA_SERIE_DNFC_VALOR_TOTAL: TBCDField;
    fdqryTB_NOTA_SERIE_DNFC_VALOR_DESCONTO: TBCDField;
    fdqryTB_NOTA_SERIE_DNFC_SITUACAO: TStringField;
    fdqryTB_NOTA_SERIE_DFC_VALOR_TOTAL: TCurrencyField;
    fdqryTB_NOTA_SERIE_DFC_SUB_TOTAL: TCurrencyField;
    fdqryTB_NOTA_SERIE_DFC_VALOR_DESCONTO: TCurrencyField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_EMPRESA: TIntegerField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_NUMERO_NOTA: TIntegerField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_SEQUENCIA: TIntegerField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_PRODUTO: TIntegerField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_UNIDADE: TStringField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_QUANTIDADE: TBCDField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_UNITARIO: TBCDField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_TOTAL: TBCDField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_DESCONTO: TBCDField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_SITUACAO: TStringField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_SUB_TOTAL: TBCDField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_TRIBUTACAO: TStringField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_ALIQUOTA: TBCDField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_ICMS_VALOR: TBCDField;
    fdqryPESQUISA_SERIE_D_ITEM: TFDQuery;
    fdqryPESQUISA_SERIE_D_ITEMNFCI_EMPRESA: TIntegerField;
    fdqryPESQUISA_SERIE_D_ITEMNFCI_NUMERO_NOTA: TIntegerField;
    fdqryPESQUISA_SERIE_D_ITEMNFCI_SEQUENCIA: TIntegerField;
    fdqryTB_NOTA_SERIE_DNFC_NUMERO: TIntegerField;
    fdqryTB_NOTA_SERIE_DNFC_VALOR_ACRESCIMO: TBCDField;
    fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_ACRESCIMO: TBCDField;
    fdqryTB_NOTA_SERIE_DFC_VALOR_ACRESCIMO: TCurrencyField;
    procedure fdqryTB_NOTA_SERIE_DCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMNotaSerieD: TDMNotaSerieD;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UClassGlobal;

{$R *.dfm}

procedure TDMNotaSerieD.fdqryTB_NOTA_SERIE_DCalcFields(DataSet: TDataSet);
var
  registro: TBookmark;
  vValorFalta, vValorTroco, vAcreDesc: Currency;
begin
  fdqryTB_NOTA_SERIE_DFC_VALOR_TOTAL.AsCurrency := 0;
  fdqryTB_NOTA_SERIE_DFC_SUB_TOTAL.AsCurrency   := 0;
  fdqryTB_NOTA_SERIE_DFC_VALOR_DESCONTO.AsCurrency   := 0;
  fdqryTB_NOTA_SERIE_DFC_VALOR_ACRESCIMO.AsCurrency   := 0;

   // Totalizar Cupom
  registro := fdqryTB_NOTA_SERIE_D_ITEM.GetBookmark;
  fdqryTB_NOTA_SERIE_D_ITEM.DisableControls;
  fdqryTB_NOTA_SERIE_D_ITEM.First;

  while not(fdqryTB_NOTA_SERIE_D_ITEM.Eof) do
  begin
    if (fdqryTB_NOTA_SERIE_D_ITEMNFCI_SITUACAO.AsString = 'A') then
    begin
      fdqryTB_NOTA_SERIE_DFC_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(fdqryTB_NOTA_SERIE_DFC_SUB_TOTAL.AsCurrency +
                                                                                    fdqryTB_NOTA_SERIE_D_ITEMNFCI_SUB_TOTAL.AsCurrency, 2);

      fdqryTB_NOTA_SERIE_DFC_VALOR_DESCONTO.AsCurrency := TGlobal.GetInstance.Arredondar(fdqryTB_NOTA_SERIE_DFC_VALOR_DESCONTO.AsCurrency +
                                                                                         fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_DESCONTO.AsCurrency, 2);

      fdqryTB_NOTA_SERIE_DFC_VALOR_ACRESCIMO.AsCurrency := TGlobal.GetInstance.Arredondar(fdqryTB_NOTA_SERIE_DFC_VALOR_ACRESCIMO.AsCurrency +
                                                                                         fdqryTB_NOTA_SERIE_D_ITEMNFCI_VALOR_ACRESCIMO.AsCurrency, 2);

      fdqryTB_NOTA_SERIE_DFC_VALOR_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar((fdqryTB_NOTA_SERIE_DFC_SUB_TOTAL.AsCurrency +
                                                                                       fdqryTB_NOTA_SERIE_DFC_VALOR_ACRESCIMO.AsCurrency) -
                                                                                       fdqryTB_NOTA_SERIE_DFC_VALOR_DESCONTO.AsCurrency, 2);
    end;
    fdqryTB_NOTA_SERIE_D_ITEM.Next;
  end;

  fdqryTB_NOTA_SERIE_D_ITEM.EnableControls;

  if (Registro <> nil) and (fdqryTB_NOTA_SERIE_D_ITEM.RecordCount > 0) then
  begin
    fdqryTB_NOTA_SERIE_D_ITEM.GotoBookmark(Registro);
    fdqryTB_NOTA_SERIE_D_ITEM.FreeBookmark(Registro);
  end;
end;

end.
