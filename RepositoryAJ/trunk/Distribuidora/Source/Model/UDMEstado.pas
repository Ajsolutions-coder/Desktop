unit UDMEstado;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMEstado = class(TDataModule)
    fdtrnsEstado: TFDTransaction;
    fdqryLISTA_ESTADO: TFDQuery;
    dsLISTA_ESTADO: TDataSource;
    fdqryTB_ESTADO: TFDQuery;
    dsTB_ESTADO: TDataSource;
    fdqryLISTA_ESTADOEST_ID: TIntegerField;
    fdqryLISTA_ESTADOEST_NOME: TStringField;
    fdqryLISTA_ESTADOEST_PAIS: TIntegerField;
    fdqryLISTA_ESTADOEST_SIGLA: TStringField;
    fdqryLISTA_ESTADOEST_REGIAO: TStringField;
    fdqryLISTA_ESTADOEST_ICMS_ALIQ: TBCDField;
    fdqryLISTA_ESTADOEST_ICMS_ALIQ_CONS_FINAL: TBCDField;
    fdqryLISTA_ESTADOEST_FCP_ALIQ: TBCDField;
    fdqryTB_ESTADOEST_ID: TIntegerField;
    fdqryTB_ESTADOEST_NOME: TStringField;
    fdqryTB_ESTADOEST_PAIS: TIntegerField;
    fdqryTB_ESTADOEST_SIGLA: TStringField;
    fdqryTB_ESTADOEST_REGIAO: TStringField;
    fdqryTB_ESTADOEST_ICMS_ALIQ: TBCDField;
    fdqryTB_ESTADOEST_ICMS_ALIQ_CONS_FINAL: TBCDField;
    fdqryTB_ESTADOEST_FCP_ALIQ: TBCDField;
    fdqryLISTA_PAIS: TFDQuery;
    dsLISTA_PAIS: TDataSource;
    fdqryLISTA_PAISPAI_ID: TIntegerField;
    fdqryLISTA_PAISPAI_SIGLA: TStringField;
    fdqryLISTA_PAISPAI_NOME: TStringField;
    fdqryLISTA_PAISPAI_CODIGO: TStringField;
    fdqryPESQUISA_ESTADO: TFDQuery;
    fdqryPESQUISA_ESTADOEST_ID: TIntegerField;
    fdqryPESQUISA_ESTADOEST_NOME: TStringField;
    fdqryPESQUISA_ESTADOEST_PAIS: TIntegerField;
    fdqryPESQUISA_ESTADOEST_SIGLA: TStringField;
    fdqryPESQUISA_ESTADOEST_REGIAO: TStringField;
    fdqryPESQUISA_ESTADOEST_ICMS_ALIQ: TBCDField;
    fdqryPESQUISA_ESTADOEST_ICMS_ALIQ_CONS_FINAL: TBCDField;
    fdqryPESQUISA_ESTADOEST_FCP_ALIQ: TBCDField;
    dsPESQUISA_ESTADO: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMEstado: TDMEstado;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase, UClassGlobal;

{$R *.dfm}

end.
