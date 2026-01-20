unit UDMProgramasRadio;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMProgramasRadio = class(TDataModule)
    fdtrnsProgamasRadio: TFDTransaction;
    fdqryLISTA_PROGRAMAS_RADIO: TFDQuery;
    fdqryTB_PROGRAMAS_RADIO: TFDQuery;
    dsLISTA_PROGRAMAS_RADIO: TDataSource;
    dsTB_PROGRAMAS_GRADE: TDataSource;
    fdqryTB_PROGRAMAS_RADIOGRR_EMPRESA: TIntegerField;
    fdqryTB_PROGRAMAS_RADIOGRR_ID: TIntegerField;
    fdqryTB_PROGRAMAS_RADIOGRR_DESCRICAO: TStringField;
    fdqryTB_PROGRAMAS_RADIOGRR_HOR_INI: TTimeField;
    fdqryTB_PROGRAMAS_RADIOGRR_HOR_FIN: TTimeField;
    fdqryTB_PROGRAMAS_RADIOGRR_RESPONSAVEL: TIntegerField;
    fdqryTB_PROGRAMAS_RADIOGRR_LOGOMARCA: TBlobField;
    fdqryLISTA_PROGRAMAS_RADIOGRR_EMPRESA: TIntegerField;
    fdqryLISTA_PROGRAMAS_RADIOGRR_ID: TIntegerField;
    fdqryLISTA_PROGRAMAS_RADIOGRR_DESCRICAO: TStringField;
    fdqryLISTA_PROGRAMAS_RADIOGRR_HOR_INI: TTimeField;
    fdqryLISTA_PROGRAMAS_RADIOGRR_HOR_FIN: TTimeField;
    fdqryLISTA_PROGRAMAS_RADIOGRR_RESPONSAVEL: TIntegerField;
    fdqryTB_PROGRAMAS_RADIOGRR_STATUS: TStringField;
    fdqryLISTA_PROGRAMAS_RADIOGRR_STATUS: TStringField;
    fdqryTB_PROGRAMAS_RADIOGRR_SEGUNDA_FEIRA: TIntegerField;
    fdqryTB_PROGRAMAS_RADIOGRR_TERCA_FEIRA: TIntegerField;
    fdqryTB_PROGRAMAS_RADIOGRR_QUARTA_FEIRA: TIntegerField;
    fdqryTB_PROGRAMAS_RADIOGRR_QUINTA_FEIRA: TIntegerField;
    fdqryTB_PROGRAMAS_RADIOGRR_SEXTA_FEIRA: TIntegerField;
    fdqryTB_PROGRAMAS_RADIOGRR_SABADO: TIntegerField;
    fdqryTB_PROGRAMAS_RADIOGRR_DOMINGO: TIntegerField;
    fdqryLISTA_PROGRAMAS_RADIOGRR_SEGUNDA_FEIRA: TIntegerField;
    fdqryLISTA_PROGRAMAS_RADIOGRR_TERCA_FEIRA: TIntegerField;
    fdqryLISTA_PROGRAMAS_RADIOGRR_QUARTA_FEIRA: TIntegerField;
    fdqryLISTA_PROGRAMAS_RADIOGRR_QUINTA_FEIRA: TIntegerField;
    fdqryLISTA_PROGRAMAS_RADIOGRR_SEXTA_FEIRA: TIntegerField;
    fdqryLISTA_PROGRAMAS_RADIOGRR_SABADO: TIntegerField;
    fdqryLISTA_PROGRAMAS_RADIOGRR_DOMINGO: TIntegerField;
    fdqryLISTA_PROGRAMAS_RADIOCOL_NOME: TStringField;
    fdqryPESQUISA_PROGRAMAS: TFDQuery;
    dsPESQUISA_PROGRAMAS: TDataSource;
    fdqryPESQUISA_PROGRAMASGRR_ID: TIntegerField;
    fdqryPESQUISA_PROGRAMASGRR_DESCRICAO: TStringField;
    fdqryPESQUISA_PROGRAMASGRR_HOR_INI: TTimeField;
    fdqryPESQUISA_PROGRAMASGRR_HOR_FIN: TTimeField;
    fdqryPESQUISA_PROGRAMASGRR_RESPONSAVEL: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMProgramasRadio: TDMProgramasRadio;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
