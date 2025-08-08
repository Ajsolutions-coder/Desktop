unit UDMCotacao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMCotacao = class(TDataModule)
    fdtrnsCotacao: TFDTransaction;
    fdqryLISTA_COTACAO: TFDQuery;
    dsLISTA_COTACAO: TDataSource;
    fdqryLISTA_COTACAOCTC_ID: TIntegerField;
    fdqryLISTA_COTACAOCTC_DATA: TDateField;
    fdqryLISTA_COTACAOCTC_VALOR: TBCDField;
    fdqryTB_COTACAO: TFDQuery;
    fdqryTB_COTACAOCTC_ID: TIntegerField;
    fdqryTB_COTACAOCTC_DATA: TDateField;
    fdqryTB_COTACAOCTC_VALOR: TBCDField;
    dsTB_COTACAO: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCotacao: TDMCotacao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
