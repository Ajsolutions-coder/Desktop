unit UDMNotaSerieD;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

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
    fdqryTB_SERIE_D_ITEMNFCI_DESCONTO_RATEADO: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMNotaSerieD: TDMNotaSerieD;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
