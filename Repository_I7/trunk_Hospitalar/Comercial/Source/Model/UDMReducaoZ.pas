unit UDMReducaoZ;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMReducaoZ = class(TDataModule)
    fdtrnsReducaoZ: TFDTransaction;
    fdqryLISTA_REDUCAO_Z: TFDQuery;
    dsLISTA_REDUCAO_Z: TDataSource;
    fdqryTB_REDUCAO_Z: TFDQuery;
    dsTB_REDUCAO_Z: TDataSource;
    fdqryLISTA_REDUCAO_Z_ITEM: TFDQuery;
    dsLISTA_REDUCAO_Z_ITEM: TDataSource;
    fdqryTB_REDUCAO_Z_ITEM: TFDQuery;
    dsTB_REDUCAO_Z_ITEM: TDataSource;
    fdqryLISTA_REDUCAO_ZRDZ_EMPRESA: TIntegerField;
    fdqryLISTA_REDUCAO_ZRDZ_ID: TIntegerField;
    fdqryLISTA_REDUCAO_ZRDZ_ECF: TIntegerField;
    fdqryLISTA_REDUCAO_ZRDZ_CRZ: TStringField;
    fdqryLISTA_REDUCAO_ZRDZ_DATA_MOVIMENTO: TDateField;
    fdqryLISTA_REDUCAO_ZRDZ_GRANDE_TOTAL: TBCDField;
    fdqryLISTA_REDUCAO_ZRDZ_VENDA_BRUTA: TBCDField;
    fdqryLISTA_REDUCAO_ZRDZ_ICMS_TOTAL: TBCDField;
    fdqryLISTA_REDUCAO_ZRDZ_ICMS_CANCELAMENTO: TBCDField;
    fdqryLISTA_REDUCAO_ZRDZ_ICMS_DESCONTO: TBCDField;
    fdqryLISTA_REDUCAO_ZRDZ_ICMS_ACRESCIMO: TBCDField;
    fdqryLISTA_REDUCAO_ZRDZ_VENDA_LIQUIDA: TBCDField;
    fdqryLISTA_REDUCAO_ZECF_DESCRICAO: TStringField;
    fdqryLISTA_REDUCAO_ZECF_NUMERO_SERIE: TStringField;
    fdqryLISTA_REDUCAO_ZECF_MODELO: TIntegerField;
    fdqryLISTA_REDUCAO_ZECF_STATUS: TStringField;
    fdqryLISTA_REDUCAO_Z_ITEMRDZI_EMPRESA: TIntegerField;
    fdqryLISTA_REDUCAO_Z_ITEMRDZI_RED: TIntegerField;
    fdqryLISTA_REDUCAO_Z_ITEMRDZI_ID: TIntegerField;
    fdqryLISTA_REDUCAO_Z_ITEMRDZI_INDICE: TStringField;
    fdqryLISTA_REDUCAO_Z_ITEMRDZI_TIPO: TStringField;
    fdqryLISTA_REDUCAO_Z_ITEMRDZI_DESCRICAO: TStringField;
    fdqryLISTA_REDUCAO_Z_ITEMRDZI_ALIQUOTA: TBCDField;
    fdqryLISTA_REDUCAO_Z_ITEMRDZI_TOTAL: TBCDField;
    fdqryTB_REDUCAO_Z_ITEMRDZI_EMPRESA: TIntegerField;
    fdqryTB_REDUCAO_Z_ITEMRDZI_RED: TIntegerField;
    fdqryTB_REDUCAO_Z_ITEMRDZI_ID: TIntegerField;
    fdqryTB_REDUCAO_Z_ITEMRDZI_INDICE: TStringField;
    fdqryTB_REDUCAO_Z_ITEMRDZI_TIPO: TStringField;
    fdqryTB_REDUCAO_Z_ITEMRDZI_DESCRICAO: TStringField;
    fdqryTB_REDUCAO_Z_ITEMRDZI_ALIQUOTA: TBCDField;
    fdqryTB_REDUCAO_Z_ITEMRDZI_TOTAL: TBCDField;
    fdqryTB_REDUCAO_ZFC_ICMS_TOTAL: TCurrencyField;
    fdqryTB_REDUCAO_ZRDZ_EMPRESA: TIntegerField;
    fdqryTB_REDUCAO_ZRDZ_ID: TIntegerField;
    fdqryTB_REDUCAO_ZRDZ_ECF: TIntegerField;
    fdqryTB_REDUCAO_ZRDZ_DATA_EMISSAO: TDateField;
    fdqryTB_REDUCAO_ZRDZ_HORA_EMISSAO: TTimeField;
    fdqryTB_REDUCAO_ZRDZ_COO: TStringField;
    fdqryTB_REDUCAO_ZRDZ_CRZ: TStringField;
    fdqryTB_REDUCAO_ZRDZ_GNF: TStringField;
    fdqryTB_REDUCAO_ZRDZ_CRO: TStringField;
    fdqryTB_REDUCAO_ZRDZ_CCF: TStringField;
    fdqryTB_REDUCAO_ZRDZ_CFD: TStringField;
    fdqryTB_REDUCAO_ZRDZ_CDC: TStringField;
    fdqryTB_REDUCAO_ZRDZ_GRG: TStringField;
    fdqryTB_REDUCAO_ZRDZ_GNFC: TStringField;
    fdqryTB_REDUCAO_ZRDZ_CFC: TStringField;
    fdqryTB_REDUCAO_ZRDZ_NCN: TStringField;
    fdqryTB_REDUCAO_ZRDZ_CCDC: TStringField;
    fdqryTB_REDUCAO_ZRDZ_DATA_MOVIMENTO: TDateField;
    fdqryTB_REDUCAO_ZRDZ_GRANDE_TOTAL: TBCDField;
    fdqryTB_REDUCAO_ZRDZ_VENDA_BRUTA: TBCDField;
    fdqryTB_REDUCAO_ZRDZ_ICMS_TOTAL: TBCDField;
    fdqryTB_REDUCAO_ZRDZ_ICMS_CANCELAMENTO: TBCDField;
    fdqryTB_REDUCAO_ZRDZ_ICMS_DESCONTO: TBCDField;
    fdqryTB_REDUCAO_ZRDZ_ICMS_ACRESCIMO: TBCDField;
    fdqryTB_REDUCAO_ZRDZ_ISSQN_TOTAL: TBCDField;
    fdqryTB_REDUCAO_ZRDZ_ISSQN_CANCELAMENTO: TBCDField;
    fdqryTB_REDUCAO_ZRDZ_ISSQN_DESCONTO: TBCDField;
    fdqryTB_REDUCAO_ZRDZ_ISSQN_ACRESCIMO: TBCDField;
    fdqryTB_REDUCAO_ZRDZ_OPFN_TOTAL: TBCDField;
    fdqryTB_REDUCAO_ZRDZ_OPFN_CANCELAMENTO: TBCDField;
    fdqryTB_REDUCAO_ZRDZ_OPFN_DESCONTO: TBCDField;
    fdqryTB_REDUCAO_ZRDZ_OPFN_ACRESCIMO: TBCDField;
    fdqryTB_REDUCAO_ZRDZ_TROCO_TOTAL: TBCDField;
    fdqryTB_REDUCAO_ZRDZ_VENDA_LIQUIDA: TBCDField;
    fdqryTB_REDUCAO_ZRDZ_CCFC: TStringField;
    fdqryTB_REDUCAO_ZRDZ_COO_INICIAL: TStringField;
    fdqryTB_REDUCAO_ZRDZ_COO_FINAL: TStringField;
    fdqryTB_REDUCAO_ZRDZ_STATUS_IMPORTACAO: TStringField;
    fdqryPESQUISA_ECF: TFDQuery;
    fdqryPESQUISA_ECFECF_ID: TIntegerField;
    fdqryPESQUISA_ECFECF_DESCRICAO: TStringField;
    fdqryPESQUISA_ECFECF_NUMERO_CX: TStringField;
    fdqryPESQUISA_ECFECF_MODELO: TStringField;
    fdqryPESQUISA_ECFECF_NUMERO_SERIE: TStringField;
    fdqryLISTA_REDUCAO_ZRDZ_COO_INICIAL: TStringField;
    fdqryLISTA_REDUCAO_ZRDZ_COO_FINAL: TStringField;
    fdqryLISTA_REDUCAO_ZRDZ_COO: TStringField;
    procedure fdqryTB_REDUCAO_ZCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMReducaoZ: TDMReducaoZ;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

procedure TDMReducaoZ.fdqryTB_REDUCAO_ZCalcFields(DataSet: TDataSet);
var
  registro: TBookmark;
begin
  fdqryTB_REDUCAO_ZFC_ICMS_TOTAL.AsCurrency    := 0;
  registro := fdqryLISTA_REDUCAO_Z_ITEM.GetBookmark;
  fdqryLISTA_REDUCAO_Z_ITEM.DisableControls;
  fdqryLISTA_REDUCAO_Z_ITEM.First;
  while not(fdqryLISTA_REDUCAO_Z_ITEM.Eof) do
  begin
    if (fdqryLISTA_REDUCAO_Z_ITEMRDZI_TIPO.AsString = 'T') then
      fdqryTB_REDUCAO_ZFC_ICMS_TOTAL.AsCurrency := (fdqryTB_REDUCAO_ZFC_ICMS_TOTAL.AsCurrency
                                                    + fdqryLISTA_REDUCAO_Z_ITEMRDZI_TOTAL.AsCurrency);

    fdqryLISTA_REDUCAO_Z_ITEM.Next;
  end;
  fdqryLISTA_REDUCAO_Z_ITEM.EnableControls;
  if (Registro <> nil) and (fdqryLISTA_REDUCAO_Z_ITEM.RecordCount > 0) then
  begin
    fdqryLISTA_REDUCAO_Z_ITEM.GotoBookmark(Registro);
    fdqryLISTA_REDUCAO_Z_ITEM.FreeBookmark(Registro);
  end;

end;

end.
