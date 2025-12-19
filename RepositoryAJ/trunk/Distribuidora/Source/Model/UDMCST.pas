unit UDMCST;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMCST = class(TDataModule)
    fdtransCST: TFDTransaction;
    fdqryTB_CST: TFDQuery;
    fdqryTB_CSTCST_CODIGO: TStringField;
    fdqryTB_CSTCST_DESCRICAO: TStringField;
    fdqryTB_CSTCST_EXIGE_TRIBUTACAO: TStringField;
    fdqryTB_CSTCST_REDUCAO_BC: TStringField;
    fdqryTB_CSTCST_REDUCAO_ALIQUOTA: TStringField;
    fdqryTB_CSTCST_TRANSFERENCIA_CREDITO: TStringField;
    fdqryTB_CSTCST_DIFERIMENTO: TStringField;
    fdqryTB_CSTCST_MONOFASICA: TStringField;
    fdqryPESQUISA_CST: TFDQuery;
    fdqryPESQUISA_CSTCST_CODIGO: TStringField;
    fdqryPESQUISA_CSTCST_DESCRICAO: TStringField;
    fdqryPESQUISA_CSTCST_EXIGE_TRIBUTACAO: TStringField;
    fdqryPESQUISA_CSTCST_REDUCAO_BC: TStringField;
    fdqryPESQUISA_CSTCST_REDUCAO_ALIQUOTA: TStringField;
    fdqryPESQUISA_CSTCST_TRANSFERENCIA_CREDITO: TStringField;
    fdqryPESQUISA_CSTCST_DIFERIMENTO: TStringField;
    fdqryPESQUISA_CSTCST_MONOFASICA: TStringField;
    dsPESQUISA_CST: TDataSource;
    dsTB_CST: TDataSource;
    fdqryLISTA_CST: TFDQuery;
    fdqryLISTA_CSTCST_CODIGO: TStringField;
    fdqryLISTA_CSTCST_DESCRICAO: TStringField;
    fdqryLISTA_CSTCST_EXIGE_TRIBUTACAO: TStringField;
    fdqryLISTA_CSTCST_REDUCAO_BC: TStringField;
    fdqryLISTA_CSTCST_REDUCAO_ALIQUOTA: TStringField;
    fdqryLISTA_CSTCST_TRANSFERENCIA_CREDITO: TStringField;
    fdqryLISTA_CSTCST_DIFERIMENTO: TStringField;
    fdqryLISTA_CSTCST_MONOFASICA: TStringField;
    dsLISTA_CST: TDataSource;
    fdqryTB_CSTCST_STATUS: TStringField;
    fdqryTB_CSTCST_CPRES_IBS_ZFM: TStringField;
    fdqryTB_CSTCST_AJUSTE_CREDITO: TStringField;
    fdqryLISTA_CSTCST_STATUS: TStringField;
    fdqryLISTA_CSTCST_CPRES_IBS_ZFM: TStringField;
    fdqryLISTA_CSTCST_AJUSTE_CREDITO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCST: TDMCST;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
