unit UDMProcedimento;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMProcedimento = class(TDataModule)
    fdqryLISTA_PROCEDIMENTO: TFDQuery;
    fdqryTB_PROCEDIMENTO: TFDQuery;
    dsLISTA_PROCEDIMENTO: TDataSource;
    dsTB_PROCEDIMENTO: TDataSource;
    fdqryLISTA_PROCEDIMENTOPRO_CO_PROCEDIMENTO: TStringField;
    fdqryLISTA_PROCEDIMENTOPRO_NO_PROCEDIMENTO: TStringField;
    fdqryLISTA_PROCEDIMENTOPRO_STATUS: TStringField;
    fdqryLISTA_PROCEDIMENTOPRO_DT_COMPETENCIA: TStringField;
    fdqryPESQUISA_PROCEDIMENTO: TFDQuery;
    dsPESQUISA_PROCEDIMENTO: TDataSource;
    fdqryPESQUISA_PROCEDIMENTOPRO_CO_PROCEDIMENTO: TStringField;
    fdqryPESQUISA_PROCEDIMENTOPRO_NO_PROCEDIMENTO: TStringField;
    fdqryPESQUISA_PROCEDIMENTOPRO_DT_COMPETENCIA: TStringField;
    fdqryPESQUISA_PROCEDIMENTOPRO_VL_SH: TCurrencyField;
    fdtrnsProcedimento: TFDTransaction;
    fdqryTB_PROCEDIMENTOPRO_EMPRESA: TIntegerField;
    fdqryTB_PROCEDIMENTOPRO_CO_PROCEDIMENTO: TStringField;
    fdqryTB_PROCEDIMENTOPRO_NO_PROCEDIMENTO: TStringField;
    fdqryTB_PROCEDIMENTOPRO_TP_COMPLEXIBILIDADE: TStringField;
    fdqryTB_PROCEDIMENTOPRO_TP_SEXO: TStringField;
    fdqryTB_PROCEDIMENTOPRO_QT_MAXIMA_EXECUCAO: TIntegerField;
    fdqryTB_PROCEDIMENTOPRO_QT_DIAS_PERMANENCIA: TIntegerField;
    fdqryTB_PROCEDIMENTOPRO_QT_PONTOS: TIntegerField;
    fdqryTB_PROCEDIMENTOPRO_VL_IDADE_MINIMA: TIntegerField;
    fdqryTB_PROCEDIMENTOPRO_VL_IDADE_MAXIMA: TIntegerField;
    fdqryTB_PROCEDIMENTOPRO_VL_SH: TCurrencyField;
    fdqryTB_PROCEDIMENTOPRO_VL_SA: TCurrencyField;
    fdqryTB_PROCEDIMENTOPRO_VL_SP: TCurrencyField;
    fdqryTB_PROCEDIMENTOPRO_CO_FINANCIAMENTO: TStringField;
    fdqryTB_PROCEDIMENTOPRO_CO_RUBRICA: TStringField;
    fdqryTB_PROCEDIMENTOPRO_DT_COMPETENCIA: TStringField;
    fdqryTB_PROCEDIMENTOPRO_STATUS: TStringField;
    fdqryLISTA_PROCEDIMENTOPRO_VL_SH: TCurrencyField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMProcedimento: TDMProcedimento;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
