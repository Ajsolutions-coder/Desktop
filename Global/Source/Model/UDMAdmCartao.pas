unit UDMAdmCartao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMAdmCartao = class(TDataModule)
    fdtrnsAdmCartao: TFDTransaction;
    fdqryLISTA_ADM_CARTAO: TFDQuery;
    fdqryTB_ADM_CARTAO: TFDQuery;
    dsLISTA_ADM_CARTAO: TDataSource;
    dsTB_ADM_CARTAO: TDataSource;
    fdqryLISTA_ADM_CARTAOADMC_CNPJ: TStringField;
    fdqryLISTA_ADM_CARTAOADMC_RAZAO_SOCIAL: TStringField;
    fdqryLISTA_ADM_CARTAOADMC_NOME_FANTASIA: TStringField;
    fdqryLISTA_ADM_CARTAOADMC_STATUS: TStringField;
    fdqryTB_ADM_CARTAOADMC_CNPJ: TStringField;
    fdqryTB_ADM_CARTAOADMC_RAZAO_SOCIAL: TStringField;
    fdqryTB_ADM_CARTAOADMC_NOME_FANTASIA: TStringField;
    fdqryTB_ADM_CARTAOADMC_STATUS: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMAdmCartao: TDMAdmCartao;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
