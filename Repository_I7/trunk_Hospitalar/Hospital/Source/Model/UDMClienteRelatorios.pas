unit UDMClienteRelatorios;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, frxClass, frxDBSet,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMClienteRelatorios = class(TDataModule)
    fdqryRelatorioNovosClientes: TFDQuery;
    fdqryRelatorioNovosClientesCLI_ID: TIntegerField;
    fdqryRelatorioNovosClientesCLI_RSOCIAL_NOME: TStringField;
    fdqryRelatorioNovosClientesCLI_FANTASIA_APELIDO: TStringField;
    fdqryRelatorioNovosClientesCLI_LIMITE_CREDITO: TBCDField;
    fdqryRelatorioNovosClientesCLI_VCTO_BOLETO: TIntegerField;
    fdqryRelatorioNovosClientesCLI_ESPECIAL: TStringField;
    fdqryRelatorioNovosClientesCLI_ESP_PERCENTUAL_DESCONTO: TBCDField;
    fdqryRelatorioNovosClientesCLI_STATUS: TStringField;
    fdqryRelatorioNovosClientesCLI_ENDERECO: TStringField;
    fdqryRelatorioNovosClientesCLI_NUMERO: TStringField;
    fdqryRelatorioNovosClientesCLI_BAIRRO: TStringField;
    fdqryRelatorioNovosClientesCID_NOME: TStringField;
    fdqryRelatorioNovosClientesEST_SIGLA: TStringField;
    fdqryRelatorioNovosClientesCLI_GRUPO: TIntegerField;
    fdqryRelatorioNovosClientesEMP_RAZAO_SOCIAL: TStringField;
    fdqryRelatorioNovosClientesCLI_CNPJ_CPF: TStringField;
    fdqryRelatorioNovosClientesCLI_DT_CADASTRO: TDateField;
    fdqryRelatorioNovosClientesCLI_TELEFONE: TStringField;
    frxDBRelatorioNovosClientes: TfrxDBDataset;
    frxRelatorioNovosClientes: TfrxReport;
    fdqryRelatorioNovosClientesCLIG_DESCRICAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMClienteRelatorios: TDMClienteRelatorios;

implementation

uses
  UDMCliente, UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
