unit UDMECFFormaPgto;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMECFFormaPgto = class(TDataModule)
    fdtrnsEcfFormaPgto: TFDTransaction;
    fdqryLISTA_ECF_FORMA_PGTO: TFDQuery;
    dsLISTA_ECF_FORMA_PGTO: TDataSource;
    fdqryTB_ECF_FORMA_PGTO: TFDQuery;
    dsTB_ECF_FORMA_PGTO: TDataSource;
    fdqryLISTA_ECF_FORMA_PGTOECFF_EMPRESA: TIntegerField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_ECF: TIntegerField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_ID: TIntegerField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_INDICE: TIntegerField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_DESCRICAO: TStringField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_TEF: TStringField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_STATUS: TStringField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_PADRAO: TStringField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_PRAZO: TStringField;
    fdqryTB_ECF_FORMA_PGTOECFF_EMPRESA: TIntegerField;
    fdqryTB_ECF_FORMA_PGTOECFF_ECF: TIntegerField;
    fdqryTB_ECF_FORMA_PGTOECFF_ID: TIntegerField;
    fdqryTB_ECF_FORMA_PGTOECFF_INDICE: TIntegerField;
    fdqryTB_ECF_FORMA_PGTOECFF_DESCRICAO: TStringField;
    fdqryTB_ECF_FORMA_PGTOECFF_TEF: TStringField;
    fdqryTB_ECF_FORMA_PGTOECFF_STATUS: TStringField;
    fdqryTB_ECF_FORMA_PGTOECFF_PADRAO: TStringField;
    fdqryTB_ECF_FORMA_PGTOECFF_PRAZO: TStringField;
    fdqryLISTA_ECF_FORMA_PGTOECFF_VINCULADO: TStringField;
    fdqryTB_ECF_FORMA_PGTOECFF_VINCULADO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMECFFormaPgto: TDMECFFormaPgto;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
