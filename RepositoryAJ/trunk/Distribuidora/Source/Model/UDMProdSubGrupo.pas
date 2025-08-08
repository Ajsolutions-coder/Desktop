unit UDMProdSubGrupo;

interface

uses
  System.Classes,

  Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMProdSubGrupo = class(TDataModule)
    fdtrnsProdSubGrupo: TFDTransaction;
    fdqryLISTA_SUB_GRUPO: TFDQuery;
    fdqryTB_SUB_GRUPO: TFDQuery;
    dsLISTA_SUB_GRUPO: TDataSource;
    dsTB_SUB_GRUPO: TDataSource;
    fdqryLISTA_SUB_GRUPOPSGR_EMPRESA: TIntegerField;
    fdqryLISTA_SUB_GRUPOPSGR_ID: TIntegerField;
    fdqryLISTA_SUB_GRUPOPSGR_DESCRICAO: TStringField;
    fdqryLISTA_SUB_GRUPOPSGR_GRUPO: TIntegerField;
    fdqryLISTA_SUB_GRUPOPGRU_DESCRICAO: TStringField;
    fdqryTB_SUB_GRUPOPSGR_EMPRESA: TIntegerField;
    fdqryTB_SUB_GRUPOPSGR_ID: TIntegerField;
    fdqryTB_SUB_GRUPOPSGR_DESCRICAO: TStringField;
    fdqryTB_SUB_GRUPOPSGR_GRUPO: TIntegerField;
    fdqryPESQUISA_SUB_GRUPO: TFDQuery;
    dsPESQUISA_SUB_GRUPO: TDataSource;
    fdqryPESQUISA_SUB_GRUPOPSGR_ID: TIntegerField;
    fdqryPESQUISA_SUB_GRUPOPSGR_DESCRICAO: TStringField;
    fdqryPESQUISA_SUB_GRUPOPSGR_GRUPO: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMProdSubGrupo: TDMProdSubGrupo;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
