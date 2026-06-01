unit UDMBlocoApto;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMBlocoApto = class(TDataModule)
    fdtrnsBlocoApto: TFDTransaction;
    fdqryLISTA_BLOCO_APTO: TFDQuery;
    dsLISTA_BLOCO_APTO: TDataSource;
    fdqryTB_BLOCO_APTO: TFDQuery;
    dsTB_BLOCO_APTO: TDataSource;
    fdqryLISTA_BLOCO_APTOBAP_EMPRESA: TIntegerField;
    fdqryLISTA_BLOCO_APTOBAP_BLOCO: TIntegerField;
    fdqryLISTA_BLOCO_APTOBAP_DESCRICAO: TStringField;
    fdqryTB_BLOCO_APTOBAP_EMPRESA: TIntegerField;
    fdqryTB_BLOCO_APTOBAP_BLOCO: TIntegerField;
    fdqryTB_BLOCO_APTOBAP_DESCRICAO: TStringField;
    dsPESQUISAR_BLOCO: TDataSource;
    fdqryPESQUISAR_BLOCO: TFDQuery;
    fdqryPESQUISAR_BLOCOBAP_BLOCO: TIntegerField;
    fdqryPESQUISAR_BLOCOBAP_DESCRICAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMBlocoApto: TDMBlocoApto;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
