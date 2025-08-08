unit UDMSetorMov;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMSetorMov = class(TDataModule)
    fdtrnsSetorMov: TFDTransaction;
    fdqryLISTA_SETOR_MOV: TFDQuery;
    fdqryTB_SETOR_MOV: TFDQuery;
    dsLISTA_SETOR_MOV: TDataSource;
    dsTB_SETOR_MOV: TDataSource;
    fdqryTB_SETOR_MOVTIPM_EMPRESA: TIntegerField;
    fdqryTB_SETOR_MOVTIPM_ID: TIntegerField;
    fdqryTB_SETOR_MOVTIPM_STATUS: TStringField;
    fdqryTB_SETOR_MOVTIPM_DESCRICAO: TStringField;
    fdqryLISTA_SETOR_MOVTIPM_ID: TIntegerField;
    fdqryLISTA_SETOR_MOVTIPM_STATUS: TStringField;
    fdqryLISTA_SETOR_MOVTIPM_DESCRICAO: TStringField;
    fdqryPESQUISA_SETOR: TFDQuery;
    fdqryPESQUISA_SETORNCM_CODIGO: TStringField;
    fdqryPESQUISA_SETORNCM_DESCRICAO: TStringField;
    dsPESQUISA_SETOR: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMSetorMov: TDMSetorMov;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
