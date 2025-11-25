unit UDMProdutoComb;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMProdutoComb = class(TDataModule)
    fdqryTB_PRODUTO_COMB: TFDQuery;
    fdqryTB_PRODUTO_COMBPRDC_PRODUTO: TIntegerField;
    fdqryTB_PRODUTO_COMBPRDC_EMPRESA: TIntegerField;
    fdqryTB_PRODUTO_COMBPRDC_CFOP: TStringField;
    fdqryTB_PRODUTO_COMBPRDC_PESO_LIQ: TBCDField;
    fdqryTB_PRODUTO_COMBPRDC_ANP: TIntegerField;
    fdqryTB_PRODUTO_COMBPRDC_PGLP: TBCDField;
    fdqryTB_PRODUTO_COMBPRDC_PGNN: TBCDField;
    fdqryTB_PRODUTO_COMBPRDC_PGNI: TBCDField;
    fdqryTB_PRODUTO_COMBPRDC_DESC_ANP: TStringField;
    fdqryTB_PRODUTO_COMBPRDC_CFOP_INTER: TStringField;
    fdqryTB_PRODUTO_COMBPRDC_QTDE_TRIB: TFMTBCDField;
    fdqryTB_PRODUTO_COMBPRDC_UN_TRIB: TStringField;
    fdqryTB_PRODUTO_COMBPRDC_CFOP_ENT: TStringField;
    fdqryTB_PRODUTO_COMBPRDC_CFOP_INTER_ENT: TStringField;
    dsTB_PRODUTO_COMB: TDataSource;
    fdqryLISTA_PRODUTO_COMB_ORIGEM: TFDQuery;
    dsLISTA_PRODUTO_COMB_ORIGEM: TDataSource;
    fdqryLISTA_PRODUTO_COMB_ORIGEMPCBO_PRODUTO: TIntegerField;
    fdqryLISTA_PRODUTO_COMB_ORIGEMPCBO_COD_UF: TIntegerField;
    fdqryLISTA_PRODUTO_COMB_ORIGEMPCBO_ORIGEM: TIntegerField;
    fdqryLISTA_PRODUTO_COMB_ORIGEMPCBO_PERC_ORIGEM: TFMTBCDField;
    fdqryLISTA_PRODUTO_COMB_ORIGEMEST_SIGLA: TStringField;
    fdqryTB_PRODUTO_COMBPRDC_PERC_BIODISEL: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMProdutoComb: TDMProdutoComb;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMProduto, UDMBase;

{$R *.dfm}

end.
