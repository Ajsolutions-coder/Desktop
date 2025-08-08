unit UDMNcm;

interface

uses
  System.Classes, FireDAC.Comp.Client,
  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, ACBrBase, ACBrSocket,
  ACBrIBPTax, FireDAC.Phys.Intf, FireDAC.DApt.Intf;

type
  TDMNCM = class(TDataModule)
    dsLISTA_NCM: TDataSource;
    dsTB_NCM: TDataSource;
    dsPESQUISA_NCM: TDataSource;
    fdtrnsNCM: TFDTransaction;
    fdqryLISTA_NCM: TFDQuery;
    fdqryTB_NCM: TFDQuery;
    fdqryPESQUISA_NCM: TFDQuery;
    fdqryLISTA_NCMNCM_CODIGO: TStringField;
    fdqryLISTA_NCMNCM_DESCRICAO: TStringField;
    fdqryLISTA_NCMNCM_TIPO: TStringField;
    fdqryLISTA_NCMNCM_ALIQ_NAC: TBCDField;
    fdqryLISTA_NCMNCM_ALIQ_IMP: TBCDField;
    fdqryTB_NCMNCM_CODIGO: TStringField;
    fdqryTB_NCMNCM_DESCRICAO: TStringField;
    fdqryTB_NCMNCM_TIPO: TStringField;
    fdqryTB_NCMNCM_ALIQ_NAC: TBCDField;
    fdqryTB_NCMNCM_ALIQ_IMP: TBCDField;
    fdqryPESQUISA_NCMNCM_CODIGO: TStringField;
    fdqryPESQUISA_NCMNCM_DESCRICAO: TStringField;
    fdqryTB_NCMNCM_GENERO: TStringField;
    AcBrIBPT: TACBrIBPTax;
    fdqryTB_NCMNCM_ALIQ_EST: TBCDField;
    fdqryTB_NCMNCM_ALIQ_MUN: TBCDField;
    fdqryLISTA_NCMNCM_ALIQ_EST: TBCDField;
    fdqryLISTA_NCMNCM_ALIQ_MUN: TBCDField;
    fdqryLISTA_NCMNCM_STATUS: TStringField;
    fdqryTB_NCMNCM_STATUS: TStringField;
    fdqryLISTA_NCM_USADOS: TFDQuery;
    dsLISTA_NCM_USADOS: TDataSource;
    fdqryLISTA_NCM_USADOSPRD_QTDE: TIntegerField;
    fdqryLISTA_NCM_USADOSPRD_NCM: TStringField;
    fdqryLISTA_NCM_USADOSNCM_STATUS: TStringField;
    fdqryLISTA_NCM_USADOSNCM_DESCRICAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMNCM: TDMNCM;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;



{$R *.dfm}

end.
