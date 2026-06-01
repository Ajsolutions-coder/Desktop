unit UDMCredPresumido;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMCredPresumido = class(TDataModule)
    fdtrnsCredPresumido: TFDTransaction;
    fdqryLISTA_CRED_PRESUMIDO: TFDQuery;
    dsLISTA_CRED_PRESUMIDO: TDataSource;
    fdqryLISTA_CRED_PRESUMIDOCRP_DESCRICAO: TStringField;
    fdqryLISTA_CRED_PRESUMIDOCRP_APROPRIA_DFE: TStringField;
    fdqryLISTA_CRED_PRESUMIDOCRP_APROPRIA_EVENTO: TStringField;
    fdqryLISTA_CRED_PRESUMIDOCRP_DT_INSC: TSQLTimeStampField;
    fdqryLISTA_CRED_PRESUMIDOCRP_COND_SUSP: TStringField;
    fdqryLISTA_CRED_PRESUMIDOCRP_IBS: TStringField;
    fdqryLISTA_CRED_PRESUMIDOCRP_CBS: TStringField;
    fdqryLISTA_CRED_PRESUMIDOCRP_DEDUZ_CRED_PRES: TStringField;
    fdqryLISTA_CRED_PRESUMIDOCRP_INICIO_IBS: TSQLTimeStampField;
    fdqryLISTA_CRED_PRESUMIDOCRP_FIM_IBS: TSQLTimeStampField;
    fdqryLISTA_CRED_PRESUMIDOCRP_INICIO_CBS: TSQLTimeStampField;
    fdqryLISTA_CRED_PRESUMIDOCRP_FIM_CBS: TSQLTimeStampField;
    fdqryTB_CRED_PRESUMIDO: TFDQuery;
    fdqryTB_CRED_PRESUMIDOCRP_DESCRICAO: TStringField;
    fdqryTB_CRED_PRESUMIDOCRP_APROPRIA_DFE: TStringField;
    fdqryTB_CRED_PRESUMIDOCRP_APROPRIA_EVENTO: TStringField;
    fdqryTB_CRED_PRESUMIDOCRP_DT_INSC: TSQLTimeStampField;
    fdqryTB_CRED_PRESUMIDOCRP_COND_SUSP: TStringField;
    fdqryTB_CRED_PRESUMIDOCRP_IBS: TStringField;
    fdqryTB_CRED_PRESUMIDOCRP_CBS: TStringField;
    fdqryTB_CRED_PRESUMIDOCRP_DEDUZ_CRED_PRES: TStringField;
    fdqryTB_CRED_PRESUMIDOCRP_INICIO_IBS: TSQLTimeStampField;
    fdqryTB_CRED_PRESUMIDOCRP_FIM_IBS: TSQLTimeStampField;
    fdqryTB_CRED_PRESUMIDOCRP_INICIO_CBS: TSQLTimeStampField;
    fdqryTB_CRED_PRESUMIDOCRP_FIM_CBS: TSQLTimeStampField;
    dsTB_CRED_PRESUMIDO: TDataSource;
    fdqryLISTA_CRED_PRESUMIDOCRP_STATUS: TStringField;
    fdqryTB_CRED_PRESUMIDOCRP_STATUS: TStringField;
    fdqryTB_CRED_PRESUMIDOCRP_CODIGO: TIntegerField;
    fdqryLISTA_CRED_PRESUMIDOCRP_CODIGO: TIntegerField;
    fdqryPESQUISAR_CRED_PRESUMIDO: TFDQuery;
    dsPESQUISAR_CRED_PRESUMIDO: TDataSource;
    fdqryPESQUISAR_CRED_PRESUMIDOCRP_CODIGO: TIntegerField;
    fdqryPESQUISAR_CRED_PRESUMIDOCRP_DESCRICAO: TStringField;
    fdqryPESQUISAR_CRED_PRESUMIDOCRP_APROPRIA_DFE: TStringField;
    fdqryPESQUISAR_CRED_PRESUMIDOCRP_APROPRIA_EVENTO: TStringField;
    fdqryPESQUISAR_CRED_PRESUMIDOCRP_DT_INSC: TSQLTimeStampField;
    fdqryPESQUISAR_CRED_PRESUMIDOCRP_COND_SUSP: TStringField;
    fdqryPESQUISAR_CRED_PRESUMIDOCRP_IBS: TStringField;
    fdqryPESQUISAR_CRED_PRESUMIDOCRP_CBS: TStringField;
    fdqryPESQUISAR_CRED_PRESUMIDOCRP_DEDUZ_CRED_PRES: TStringField;
    fdqryPESQUISAR_CRED_PRESUMIDOCRP_INICIO_IBS: TSQLTimeStampField;
    fdqryPESQUISAR_CRED_PRESUMIDOCRP_FIM_IBS: TSQLTimeStampField;
    fdqryPESQUISAR_CRED_PRESUMIDOCRP_INICIO_CBS: TSQLTimeStampField;
    fdqryPESQUISAR_CRED_PRESUMIDOCRP_FIM_CBS: TSQLTimeStampField;
    fdqryPESQUISAR_CRED_PRESUMIDOCRP_STATUS: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCredPresumido: TDMCredPresumido;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
