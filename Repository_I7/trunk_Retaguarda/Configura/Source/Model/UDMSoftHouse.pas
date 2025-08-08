unit UDMSoftHouse;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMSoftHouse = class(TDataModule)
    fdtrnsSoftHouse: TFDTransaction;
    fdqryLISTA_SOFTHOUSE: TFDQuery;
    fdqryTB_SOFTHOUSE: TFDQuery;
    dsLISTA_SOFTHOUSE: TDataSource;
    dsTB_SOFTHOUSE: TDataSource;
    fdqryLISTA_SOFTHOUSESFT_ID: TIntegerField;
    fdqryLISTA_SOFTHOUSESFT_RAZAO_SOCIAL: TStringField;
    fdqryTB_SOFTHOUSESFT_EMPRESA: TIntegerField;
    fdqryTB_SOFTHOUSESFT_ID: TIntegerField;
    fdqryTB_SOFTHOUSESFT_RAZAO_SOCIAL: TStringField;
    fdqryTB_SOFTHOUSESFT_FANTASIA: TStringField;
    fdqryTB_SOFTHOUSESFT_ENDERECO: TStringField;
    fdqryTB_SOFTHOUSESFT_NUMERO: TStringField;
    fdqryTB_SOFTHOUSESFT_COMPLEMENTO: TStringField;
    fdqryTB_SOFTHOUSESFT_BAIRRO: TStringField;
    fdqryTB_SOFTHOUSESFT_CIDADE: TIntegerField;
    fdqryTB_SOFTHOUSESFT_CEP: TStringField;
    fdqryTB_SOFTHOUSESFT_CONTATO: TStringField;
    fdqryTB_SOFTHOUSESFT_CNPJ: TStringField;
    fdqryTB_SOFTHOUSESFT_IE: TStringField;
    fdqryTB_SOFTHOUSESFT_IM: TStringField;
    fdqryTB_SOFTHOUSESFT_TELEFONE: TStringField;
    fdqryTB_SOFTHOUSESFT_EMAIL: TStringField;
    fdqryTB_SOFTHOUSESFT_PAF_NOME: TStringField;
    fdqryTB_SOFTHOUSESFT_PAF_MD5: TStringField;
    fdqryTB_SOFTHOUSESFT_PAF_ER: TStringField;
    fdqryTB_SOFTHOUSESFT_PAF_NUMERO_LAUDO: TStringField;
    fdqryTB_SOFTHOUSESFT_PAF_VERSAO_ER: TStringField;
    fdqryTB_SOFTHOUSESFT_PAF_NOME_EXE: TStringField;
    fdqryTB_SOFTHOUSESFT_PAF_VERSAO_EXE: TStringField;
    fdqryTB_SOFTHOUSESFT_PAF_LINGUAGEM: TStringField;
    fdqryTB_SOFTHOUSESFT_PAF_BANCO_DADOS: TStringField;
    fdqryTB_SOFTHOUSESFT_PAF_SO: TStringField;
    fdqryPESQUISA_SOFT_HOUSE: TFDQuery;
    dsPESQUISA_SOFT_HOUSE: TDataSource;
    fdqryPESQUISA_SOFT_HOUSESFT_EMPRESA: TIntegerField;
    fdqryPESQUISA_SOFT_HOUSESFT_ID: TIntegerField;
    fdqryPESQUISA_SOFT_HOUSESFT_RAZAO_SOCIAL: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_FANTASIA: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_ENDERECO: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_NUMERO: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_COMPLEMENTO: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_BAIRRO: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_CIDADE: TIntegerField;
    fdqryPESQUISA_SOFT_HOUSESFT_CEP: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_CONTATO: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_CNPJ: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_IE: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_IM: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_TELEFONE: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_EMAIL: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_PAF_NOME: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_PAF_MD5: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_PAF_ER: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_PAF_NUMERO_LAUDO: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_PAF_VERSAO_ER: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_PAF_NOME_EXE: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_PAF_VERSAO_EXE: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_PAF_LINGUAGEM: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_PAF_BANCO_DADOS: TStringField;
    fdqryPESQUISA_SOFT_HOUSESFT_PAF_SO: TStringField;
    fdqryPESQUISA_SOFT_HOUSECID_NOME: TStringField;
    fdqryPESQUISA_SOFT_HOUSEEST_SIGLA: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMSoftHouse: TDMSoftHouse;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
