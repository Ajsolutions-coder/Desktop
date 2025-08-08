unit UDMContato;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet;

type
  TDMContato = class(TDataModule)
    fdtrnsContato: TFDTransaction;
    fdqryLISTA_CONTATO: TFDQuery;
    fdqryTB_CONTATO: TFDQuery;
    dsLISTA_CONTATO: TDataSource;
    dsTB_CONTATO: TDataSource;
    fdqryLISTA_CONTATOCON_EMPRESA: TIntegerField;
    fdqryLISTA_CONTATOCON_ID: TIntegerField;
    fdqryLISTA_CONTATOCON_NOME: TStringField;
    fdqryLISTA_CONTATOCON_APELIDO: TStringField;
    fdqryLISTA_CONTATOCON_CPF: TStringField;
    fdqryLISTA_CONTATOCON_RG: TStringField;
    fdqryLISTA_CONTATOCON_ENDERECO: TStringField;
    fdqryLISTA_CONTATOCON_COMPLEMENTO: TStringField;
    fdqryLISTA_CONTATOCON_NUMERO: TStringField;
    fdqryLISTA_CONTATOCON_BAIRRO: TStringField;
    fdqryLISTA_CONTATOCON_CIDADE: TIntegerField;
    fdqryLISTA_CONTATOCON_CEP: TStringField;
    fdqryLISTA_CONTATOCON_TELEFONE: TStringField;
    fdqryLISTA_CONTATOCON_CELULAR: TStringField;
    fdqryLISTA_CONTATOCON_EMAIL: TStringField;
    fdqryLISTA_CONTATOCON_OBSERVACAO: TBlobField;
    fdqryLISTA_CONTATOCON_DT_CADASTRO: TDateField;
    fdqryLISTA_CONTATOCON_DT_NASCIMENTO: TDateField;
    fdqryLISTA_CONTATOCON_STATUS: TStringField;
    fdqryLISTA_CONTATOCON_CARGO: TStringField;
    fdqryTB_CONTATOCON_EMPRESA: TIntegerField;
    fdqryTB_CONTATOCON_ID: TIntegerField;
    fdqryTB_CONTATOCON_NOME: TStringField;
    fdqryTB_CONTATOCON_APELIDO: TStringField;
    fdqryTB_CONTATOCON_CPF: TStringField;
    fdqryTB_CONTATOCON_RG: TStringField;
    fdqryTB_CONTATOCON_ENDERECO: TStringField;
    fdqryTB_CONTATOCON_COMPLEMENTO: TStringField;
    fdqryTB_CONTATOCON_NUMERO: TStringField;
    fdqryTB_CONTATOCON_BAIRRO: TStringField;
    fdqryTB_CONTATOCON_CIDADE: TIntegerField;
    fdqryTB_CONTATOCON_CEP: TStringField;
    fdqryTB_CONTATOCON_TELEFONE: TStringField;
    fdqryTB_CONTATOCON_CELULAR: TStringField;
    fdqryTB_CONTATOCON_EMAIL: TStringField;
    fdqryTB_CONTATOCON_OBSERVACAO: TBlobField;
    fdqryTB_CONTATOCON_DT_CADASTRO: TDateField;
    fdqryTB_CONTATOCON_DT_NASCIMENTO: TDateField;
    fdqryTB_CONTATOCON_STATUS: TStringField;
    fdqryTB_CONTATOCON_CARGO: TStringField;
    fdqryTB_CONTATOCON_CLIENTE: TIntegerField;
    fdqryTB_CONTATOCON_FORNECEDOR: TIntegerField;
    fdqryLISTA_CONTATOCON_CLIENTE: TIntegerField;
    fdqryLISTA_CONTATOCON_FORNECEDOR: TIntegerField;
    fdqryPESQUISAR_CONTATO: TFDQuery;
    fdqryPESQUISAR_CONTATOCON_EMPRESA: TIntegerField;
    fdqryPESQUISAR_CONTATOCON_ID: TIntegerField;
    fdqryPESQUISAR_CONTATOCON_NOME: TStringField;
    fdqryPESQUISAR_CONTATOCON_APELIDO: TStringField;
    fdqryPESQUISAR_CONTATOCON_CEP: TStringField;
    fdqryPESQUISAR_CONTATOCON_TELEFONE: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMContato: TDMContato;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
