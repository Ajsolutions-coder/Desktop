unit UDMNotaFiscalImportarXML;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  ACBrBase, ACBrDFe, ACBrNFe;

type
  TDMNotaFiscalImportarXML = class(TDataModule)
    fdmtbLISTAR_XMLS: TFDMemTable;
    fdmtbLISTAR_XMLSXML_SELECIONADO: TStringField;
    fdmtbLISTAR_XMLSXML_MODELO: TIntegerField;
    fdmtbLISTAR_XMLSXML_SERIE: TIntegerField;
    fdmtbLISTAR_XMLSXML_VALOR_TOTAL: TCurrencyField;
    fdmtbLISTAR_XMLSXML_CHAVE_ACESSO: TStringField;
    fdmtbLISTAR_XMLSXML_CAMINHO_XML: TStringField;
    fdmtbLISTAR_XMLSXML_DT_SAIDA: TDateField;
    fdmtbLISTAR_XMLSXML_NUMERO: TIntegerField;
    fdmtbLISTAR_XMLSXML_PESO_BRUTO: TCurrencyField;
    fdmtbLISTAR_XMLSXML_VOLUME: TIntegerField;
    fdmtbLISTAR_XMLSXML_XML: TBlobField;
    fdmtbLISTAR_XMLSXML_TIPO_FRETE: TStringField;
    fdmtbLISTAR_XMLSEMI_NOME: TStringField;
    fdmtbLISTAR_XMLSEMI_UF: TStringField;
    fdmtbLISTAR_XMLSEMI_CNPJ_CPF: TStringField;
    fdmtbLISTAR_XMLSEMI_FANTASIA: TStringField;
    fdmtbLISTAR_XMLSEMI_IE: TStringField;
    fdmtbLISTAR_XMLSEMI_ENDERECO: TStringField;
    fdmtbLISTAR_XMLSEMI_NUMERO: TStringField;
    fdmtbLISTAR_XMLSEMI_COMPLEMENTO: TStringField;
    fdmtbLISTAR_XMLSEMI_BAIRRO: TStringField;
    fdmtbLISTAR_XMLSEMI_CID_COD_MUNICIPIO: TStringField;
    fdmtbLISTAR_XMLSEMI_CEP: TStringField;
    fdmtbLISTAR_XMLSEMI_EMAIL: TStringField;
    fdmtbLISTAR_XMLSEMI_TELEFONE: TStringField;
    fdmtbLISTAR_XMLSEMI_CID_NOME: TStringField;
    fdmtbLISTAR_XMLSEMI_CIDADE: TIntegerField;
    fdmtbLISTAR_XMLSDEST_CNPJ_CPF: TStringField;
    fdmtbLISTAR_XMLSDEST_NOME: TStringField;
    fdmtbLISTAR_XMLSDEST_FANTASIA: TStringField;
    fdmtbLISTAR_XMLSDEST_IE_RG: TStringField;
    fdmtbLISTAR_XMLSDEST_ENDERECO: TStringField;
    fdmtbLISTAR_XMLSDEST_NUMERO: TStringField;
    fdmtbLISTAR_XMLSDEST_COMPLEMENTO: TStringField;
    fdmtbLISTAR_XMLSDEST_BAIRRO: TStringField;
    fdmtbLISTAR_XMLSDEST_CID_COD_MUNICIPIO: TStringField;
    fdmtbLISTAR_XMLSDEST_CEP: TStringField;
    fdmtbLISTAR_XMLSDEST_UF: TStringField;
    fdmtbLISTAR_XMLSDEST_EMAIL: TStringField;
    fdmtbLISTAR_XMLSDEST_TELEFONE: TStringField;
    fdmtbLISTAR_XMLSDEST_CIDADE: TIntegerField;
    fdmtbLISTAR_XMLSDEST_CID_NOME: TStringField;
    fdmtbLISTAR_XMLSPROD_PREDOMINANTE: TStringField;
    dsLISTAR_XMLS: TDataSource;
    ACBrNFeNota: TACBrNFe;
    fdmtbLISTAR_XMLSXML_NAT_OP: TStringField;
    fdmtbLISTAR_XMLSNAT_OP: TIntegerField;
    fdmtbLISTAR_XMLSXML_AMBIENTE: TIntegerField;
    fdmtbLISTAR_XMLSXML_PESO_LIQUIDO: TCurrencyField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMNotaFiscalImportarXML: TDMNotaFiscalImportarXML;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
