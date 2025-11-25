unit UDMPromocao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMPromocao = class(TDataModule)
    fdqryLISTA_PRODUTO_PROMOCAO: TFDQuery;
    fdqryLISTA_PRODUTO_PROMOCAOPRDM_EMPRESA: TIntegerField;
    fdqryLISTA_PRODUTO_PROMOCAOPRDM_PRODUTO: TIntegerField;
    fdqryLISTA_PRODUTO_PROMOCAOPRDM_SEQUENCIA: TSmallintField;
    fdqryLISTA_PRODUTO_PROMOCAOPRDM_QTDE_INI: TBCDField;
    fdqryLISTA_PRODUTO_PROMOCAOPRDM_QTDE_FIM: TBCDField;
    fdqryLISTA_PRODUTO_PROMOCAOPRDM_VALOR_PROM: TBCDField;
    dsLISTA_PRODUTO_PROMOCAO: TDataSource;
    dsTB_PRODUTO_PROMOCAO: TDataSource;
    fdqryTB_PRODUTO_PROMOCAO: TFDQuery;
    fdqryTB_PRODUTO_PROMOCAOPRDM_EMPRESA: TIntegerField;
    fdqryTB_PRODUTO_PROMOCAOPRDM_PRODUTO: TIntegerField;
    fdqryTB_PRODUTO_PROMOCAOPRDM_SEQUENCIA: TSmallintField;
    fdqryTB_PRODUTO_PROMOCAOPRDM_QTDE_INI: TBCDField;
    fdqryTB_PRODUTO_PROMOCAOPRDM_QTDE_FIM: TBCDField;
    fdqryTB_PRODUTO_PROMOCAOPRDM_VALOR_PROM: TBCDField;
    fdqryLISTA_PROMO_DIA_SEMANA: TFDQuery;
    dsLISTA_PROMO_DIA_SEMANA: TDataSource;
    fdqryTB_PROMO_DIA_SEMANA: TFDQuery;
    dsTB_PROMO_DIA_SEMANA: TDataSource;
    fdqryLISTA_PROMO_DIA_SEMANAPROS_EMPRESA: TIntegerField;
    fdqryLISTA_PROMO_DIA_SEMANAPROS_PRODUTO: TIntegerField;
    fdqryLISTA_PROMO_DIA_SEMANAPROS_SEQUENCIA: TSmallintField;
    fdqryLISTA_PROMO_DIA_SEMANAPROS_HR_INICIAL: TTimeField;
    fdqryLISTA_PROMO_DIA_SEMANAPROS_HR_FINAL: TTimeField;
    fdqryLISTA_PROMO_DIA_SEMANAPROS_DIA_SEMANA: TIntegerField;
    fdqryLISTA_PROMO_DIA_SEMANAPROS_PRECO_VENDA: TBCDField;
    fdqryLISTA_PROMO_DIA_SEMANAPROS_TIPO_PRECO: TStringField;
    fdqryTB_PROMO_DIA_SEMANAPROS_EMPRESA: TIntegerField;
    fdqryTB_PROMO_DIA_SEMANAPROS_PRODUTO: TIntegerField;
    fdqryTB_PROMO_DIA_SEMANAPROS_SEQUENCIA: TSmallintField;
    fdqryTB_PROMO_DIA_SEMANAPROS_HR_INICIAL: TTimeField;
    fdqryTB_PROMO_DIA_SEMANAPROS_HR_FINAL: TTimeField;
    fdqryTB_PROMO_DIA_SEMANAPROS_DIA_SEMANA: TIntegerField;
    fdqryTB_PROMO_DIA_SEMANAPROS_PRECO_VENDA: TBCDField;
    fdqryTB_PROMO_DIA_SEMANAPROS_TIPO_PRECO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMPromocao: TDMPromocao;

implementation

uses
  UClassGlobal, UDMBase, UDMProduto;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
