unit UDMRegiao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMRegiao = class(TDataModule)
    fdtrnsRegiao: TFDTransaction;
    fdqryLISTA_REGIAO: TFDQuery;
    fdqryTB_REGIAO: TFDQuery;
    dsLISTA_REGIAO: TDataSource;
    dsTB_REGIAO: TDataSource;
    fdqryLISTA_REGIAOREG_ID: TIntegerField;
    fdqryLISTA_REGIAOREG_DESCRICAO: TStringField;
    fdqryTB_REGIAOREG_ID: TIntegerField;
    fdqryTB_REGIAOREG_DESCRICAO: TStringField;
    fdqryPESQUISA_REGIAO: TFDQuery;
    fdqryPESQUISA_REGIAOREG_ID: TIntegerField;
    fdqryPESQUISA_REGIAOREG_DESCRICAO: TStringField;
    dsPESQUISA_REGIAO: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMRegiao: TDMRegiao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
