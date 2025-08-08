unit UDMECFAliquota;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMECFAliquota = class(TDataModule)
    fdtrnsEcfAliquota: TFDTransaction;
    fdqryLISTA_ECF_ALIQUOTA: TFDQuery;
    dsLISTA_ECF_ALIQUOTA: TDataSource;
    fdqryTB_ECF_ALIQUOTA: TFDQuery;
    dsTB_ECF_ALIQUOTA: TDataSource;
    fdqryLISTA_ECF_ALIQUOTAECFA_ECF: TIntegerField;
    fdqryLISTA_ECF_ALIQUOTAECFA_ID: TIntegerField;
    fdqryLISTA_ECF_ALIQUOTAECFA_INDICE: TIntegerField;
    fdqryLISTA_ECF_ALIQUOTAECFA_DESCRICAO: TStringField;
    fdqryLISTA_ECF_ALIQUOTAECFA_STATUS: TStringField;
    fdqryLISTA_ECF_ALIQUOTAECFA_ICMS_ISS: TCurrencyField;
    fdqryTB_ECF_ALIQUOTAECFA_ECF: TIntegerField;
    fdqryTB_ECF_ALIQUOTAECFA_ID: TIntegerField;
    fdqryTB_ECF_ALIQUOTAECFA_INDICE: TIntegerField;
    fdqryTB_ECF_ALIQUOTAECFA_DESCRICAO: TStringField;
    fdqryTB_ECF_ALIQUOTAECFA_STATUS: TStringField;
    fdqryTB_ECF_ALIQUOTAECFA_ICMS_ISS: TCurrencyField;
    fdqryLISTA_ECF_ALIQUOTAECFA_TIPO_ALIQUOTA: TStringField;
    fdqryTB_ECF_ALIQUOTAECFA_TIPO_ALIQUOTA: TStringField;
    fdqryTB_ECF_ALIQUOTAECFA_ICMS_CST: TStringField;
    fdqryLISTA_ECF_ALIQUOTAECFA_EMPRESA: TIntegerField;
    fdqryTB_ECF_ALIQUOTAECFA_EMPRESA: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMECFAliquota: TDMECFAliquota;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
