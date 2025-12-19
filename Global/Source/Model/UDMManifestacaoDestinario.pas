unit UDMManifestacaoDestinario;

interface

uses
  System.Classes, FireDAC.Comp.Client,

  Data.DB,
  ACBrNFeDANFEFR, ACBrNFe, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  ACBrNFeDANFEClass, ACBrNFeDANFEFRDM, ACBrBase, ACBrDFe, ACBrDFeReport,
  ACBrDFeDANFeReport;

type
  TDMManifestacaoDestinatario = class(TDataModule)
    fdtrnsManifestacaoDestinatario: TFDTransaction;
    fdqryLISTA_NOTA_DESTINADA: TFDQuery;
    fdqryLISTA_NOTA_DESTINADANFD_EMPRESA: TIntegerField;
    fdqryLISTA_NOTA_DESTINADANFD_ID: TIntegerField;
    fdqryLISTA_NOTA_DESTINADANFD_CHAVE_ACESSO: TStringField;
    fdqryLISTA_NOTA_DESTINADANFD_CNPJ_CPF: TStringField;
    fdqryLISTA_NOTA_DESTINADANFD_IE: TStringField;
    fdqryLISTA_NOTA_DESTINADANFD_RSOCIAL_NOME: TStringField;
    fdqryLISTA_NOTA_DESTINADANFD_DT_EMISSAO: TDateField;
    fdqryLISTA_NOTA_DESTINADANFD_TIPO_NF: TStringField;
    fdqryLISTA_NOTA_DESTINADANFD_VALOR: TBCDField;
    fdqryLISTA_NOTA_DESTINADANFD_DIG_VAL: TStringField;
    fdqryLISTA_NOTA_DESTINADANFD_DH_RECEBIMENTO: TSQLTimeStampField;
    fdqryLISTA_NOTA_DESTINADANFD_SITUACAO_NF: TStringField;
    fdqryLISTA_NOTA_DESTINADANFD_CONFIRMACAO: TStringField;
    fdqryLISTA_NOTA_DESTINADANFD_ULTIMO_NSU: TStringField;
    fdqryLISTA_NOTA_DESTINADANFD_DH_RESPOSTA: TSQLTimeStampField;
    fdqryLISTA_NOTA_DESTINADANFD_PROTOCOLO_CONFIRMACAO: TStringField;
    fdqryLISTA_NOTA_DESTINADANFD_COD_RETORNO: TIntegerField;
    fdqryLISTA_NOTA_DESTINADANFD_MSG_RETORNO: TStringField;
    fdqryLISTA_NOTA_DESTINADANFD_DH_CONFIRMACAO: TSQLTimeStampField;
    fdqryLISTA_NOTA_DESTINADANFD_NSU: TStringField;
    fdqryLISTA_NOTA_DESTINADANFD_JUSTIFICATIVA: TStringField;
    fdqryLISTA_NOTA_DESTINADANFD_XML: TBlobField;
    fdqryLISTA_NOTA_DESTINADANFD_NOTA_FISCAL: TIntegerField;
    fdqryLISTA_NOTA_DESTINADANUMERO: TIntegerField;
    fdqryLISTA_NOTA_DESTINADAMODELO: TIntegerField;
    fdqryLISTA_NOTA_DESTINADASERIE: TIntegerField;
    fdqryLISTA_NOTA_DESTINADANFD_XML_COMPLETO: TStringField;
    fdqryLISTA_NOTA_DESTINADAID_NF_SQL: TIntegerField;
    dsLISTA_NOTA_DESTINADA: TDataSource;
    ACBrNFeNota: TACBrNFe;
    fdqryLISTA_NOTA_DESTINADANFD_SELECIONADO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMManifestacaoDestinatario: TDMManifestacaoDestinatario;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
