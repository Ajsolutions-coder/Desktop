unit UDMEndereco;

interface

uses
  System.SysUtils, System.Classes, UDMBase, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMEndereco = class(TDataModule)
    fdtrnsEndereco: TFDTransaction;
    fdqryTB_ENDERECO: TFDQuery;
    fdqryTB_ENDERECOEND_ID: TIntegerField;
    fdqryTB_ENDERECOEND_EMPRESA: TIntegerField;
    fdqryTB_ENDERECOEND_CNPJ: TStringField;
    fdqryTB_ENDERECOEND_ENDERECO: TStringField;
    fdqryTB_ENDERECOEND_NUMERO: TStringField;
    fdqryTB_ENDERECOEND_COMPLEMENTO: TStringField;
    fdqryTB_ENDERECOEND_BAIRRO: TStringField;
    fdqryTB_ENDERECOEND_CIDADE: TIntegerField;
    fdqryTB_ENDERECOEND_CEP: TStringField;
    dsTB_ENDERECO: TDataSource;
    fdqryPESQUISA_ENDERECO: TFDQuery;
    dsPESQUISA_ENDERECO: TDataSource;
    fdqryPESQUISA_ENDERECOEND_ID: TIntegerField;
    fdqryPESQUISA_ENDERECOEND_EMPRESA: TIntegerField;
    fdqryPESQUISA_ENDERECOEND_CNPJ: TStringField;
    fdqryPESQUISA_ENDERECOEND_ENDERECO: TStringField;
    fdqryPESQUISA_ENDERECOEND_NUMERO: TStringField;
    fdqryPESQUISA_ENDERECOEND_COMPLEMENTO: TStringField;
    fdqryPESQUISA_ENDERECOEND_BAIRRO: TStringField;
    fdqryPESQUISA_ENDERECOEND_CIDADE: TIntegerField;
    fdqryPESQUISA_ENDERECOEND_CEP: TStringField;
    fdqryPESQUISA_ENDERECOCID_NOME: TStringField;
    fdqryPESQUISA_ENDERECOEST_SIGLA: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMEndereco: TDMEndereco;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
