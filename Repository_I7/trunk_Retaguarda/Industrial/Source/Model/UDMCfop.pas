unit UDMCfop;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMCFOP = class(TDataModule)
    fdtrnsCFOP: TFDTransaction;
    fdqryLISTA_CFOP: TFDQuery;
    fdqryTB_CFOP: TFDQuery;
    fdqryPESQUISA_CFOP: TFDQuery;
    dsLISTA_CFOP: TDataSource;
    dsTB_CFOP: TDataSource;
    dsPESQUISA_CFOP: TDataSource;
    fdqryLISTA_CFOPCFOP_CODIGO: TStringField;
    fdqryLISTA_CFOPCFOP_DESCRICAO: TStringField;
    fdqryLISTA_CFOPCFOP_ENTRADA_SAIDA: TStringField;
    fdqryTB_CFOPCFOP_CODIGO: TStringField;
    fdqryTB_CFOPCFOP_DESCRICAO: TStringField;
    fdqryTB_CFOPCFOP_ENTRADA_SAIDA: TStringField;
    fdqryPESQUISA_CFOPCFOP_CODIGO: TStringField;
    fdqryPESQUISA_CFOPCFOP_DESCRICAO: TStringField;
    fdqryPESQUISA_CFOPCFOP_ENTRADA_SAIDA: TStringField;
    fdqryTB_CFOPCFOP_GRUPO: TIntegerField;
    fdqryLISTA_CFOPCFOP_GRUPO: TIntegerField;
    fdqryLISTA_CFOPCFOPG_DESCRICAO: TStringField;
    dsLISTA_PESQUISA_CFOP: TDataSource;
    fdqryLISTA_PESQUISA_CFOP: TFDQuery;
    fdqryLISTA_PESQUISA_CFOPCFOP_CODIGO: TStringField;
    fdqryLISTA_PESQUISA_CFOPCFOP_DESCRICAO: TStringField;
    fdqryLISTA_PESQUISA_CFOPCFOP_ENTRADA_SAIDA: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCFOP: TDMCFOP;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
