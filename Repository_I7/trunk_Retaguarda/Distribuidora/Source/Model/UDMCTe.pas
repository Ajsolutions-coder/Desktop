unit UDMCTe;

interface

uses
  System.SysUtils, System.Classes, ACBrCTeDACTEClass, ACBrCTeDACTEFR, ACBrBase,
  ACBrDFe, ACBrCTe, FireDAC.Stan.Intf, FireDAC.Comp.Client, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, ACBrMail, frxClass, ACBrDFeReport;

type
  TDMCTe = class(TDataModule)
    ACBrCTe: TACBrCTe;
    ACBrCTeDACTEFR: TACBrCTeDACTEFR;
    fdqryTB_CTE: TFDQuery;
    fdqryTB_CTECTE_EMPRESA: TIntegerField;
    fdqryTB_CTECTE_ID: TIntegerField;
    fdqryTB_CTECTE_STATUS: TStringField;
    fdqryTB_CTECTE_MODELO: TStringField;
    fdqryTB_CTECTE_SERIE: TIntegerField;
    fdqryTB_CTECTE_NUMERO: TIntegerField;
    fdqryTB_CTECTE_DT_EMISSAO: TDateField;
    fdqryTB_CTECTE_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_CTECTE_TIPO: TIntegerField;
    fdqryTB_CTECTE_MODALIDADE: TIntegerField;
    fdqryTB_CTECTE_REMETENTE: TIntegerField;
    fdqryTB_CTECTE_DESTINATARIO: TIntegerField;
    fdqryTB_CTECTE_IND_TOMADOR: TIntegerField;
    fdqryTB_CTECTE_TOMARDOR: TIntegerField;
    fdqryTB_CTECTE_IND_LOTACAO: TIntegerField;
    fdqryTB_CTECTE_TIPO_SERV: TIntegerField;
    fdqryTB_CTECTE_CIDADE_EMIT: TIntegerField;
    fdqryTB_CTECTE_COD_MUN_EMIT: TStringField;
    fdqryTB_CTECTE_DESC_CIDADE_EMIT: TStringField;
    fdqryTB_CTECTE_UF_EMIT: TStringField;
    fdqryTB_CTECTE_CIDADE_ORIG: TIntegerField;
    fdqryTB_CTECTE_COD_MUN_ORIG: TStringField;
    fdqryTB_CTECTE_DESC_CIDADE_ORIG: TStringField;
    fdqryTB_CTECTE_UF_ORIG: TStringField;
    fdqryTB_CTECTE_CIDADE_DEST: TIntegerField;
    fdqryTB_CTECTE_COD_MUN_DEST: TStringField;
    fdqryTB_CTECTE_DESC_CIDADE_DEST: TStringField;
    fdqryTB_CTECTE_UF_DEST: TStringField;
    fdqryTB_CTECTE_RETIRA: TIntegerField;
    fdqryTB_CTECTE_NATUREZA_OPERACAO: TIntegerField;
    fdqryTB_CTECTE_CFOP: TStringField;
    fdqryTB_CTECTE_DESC_NAT_OP: TStringField;
    fdqryTB_CTEEMP_ID: TIntegerField;
    fdqryTB_CTEEMP_FANTASIA: TStringField;
    fdqryTB_CTEEMP_RAZAO_SOCIAL: TStringField;
    fdqryTB_CTEEMP_CNPJ: TStringField;
    fdqryTB_CTEEMP_IE: TStringField;
    fdqryTB_CTEEMP_ENDERECO: TStringField;
    fdqryTB_CTEEMP_COMPLEMENTO: TStringField;
    fdqryTB_CTEEMP_NUMERO: TStringField;
    fdqryTB_CTEEMP_BAIRRO: TStringField;
    fdqryTB_CTEEMP_CIDADE: TIntegerField;
    fdqryTB_CTEEMP_CEP: TStringField;
    fdqryTB_CTEEMP_TELEFONE: TStringField;
    fdqryTB_CTEEMP_CRT: TIntegerField;
    fdqryTB_CTEEMP_TIPO: TStringField;
    fdqryTB_CTEEMP_VERSAO_IBPT: TStringField;
    fdqryTB_CTEEMP_TIPO_EMPRESA: TStringField;
    fdqryTB_CTECID_NOME: TStringField;
    fdqryTB_CTECID_CODIGO_MUNICIPIO: TStringField;
    fdqryTB_CTEEST_SIGLA: TStringField;
    fdqryTB_CTE_PESSOA: TFDQuery;
    fdqryTB_CTE_PESSOACTP_ID: TIntegerField;
    fdqryTB_CTE_PESSOACTP_CNPJ_CPF: TStringField;
    fdqryTB_CTE_PESSOACTP_NOME: TStringField;
    fdqryTB_CTE_PESSOACTP_IE: TStringField;
    fdqryTB_CTE_PESSOACTP_TELEFONE: TStringField;
    fdqryTB_CTE_PESSOACTP_ISUF: TStringField;
    fdqryTB_CTE_PESSOACTP_ENDERECO: TStringField;
    fdqryTB_CTE_PESSOACTP_NUMERO: TStringField;
    fdqryTB_CTE_PESSOACTP_COMPLEMENTO: TStringField;
    fdqryTB_CTE_PESSOACTP_BAIRRO: TStringField;
    fdqryTB_CTE_PESSOACTP_COD_MUNICIPIO: TIntegerField;
    fdqryTB_CTE_PESSOACTP_CEP: TStringField;
    fdqryTB_CTE_PESSOACTP_UF: TStringField;
    fdqryTB_CTE_PESSOACTP_COD_PAIS: TIntegerField;
    fdqryTB_CTE_PESSOACTP_NOME_PAIS: TStringField;
    fdqryTB_CTE_PESSOACTP_EMAIL: TStringField;
    fdqryTB_CTECTE_EXPEDIDOR: TIntegerField;
    fdqryTB_CTECTE_RECEBEDOR: TIntegerField;
    fdqryTB_CTE_PESSOACTP_CIDADE: TIntegerField;
    fdqryTB_CTE_PESSOACTP_CIDADE_NOME: TStringField;
    fdqryTB_CTE_PESSOACTP_FANTASIA: TStringField;
    fdqryLISTA_CONHECIMENTO_TRANSP_DOCS: TFDQuery;
    fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_EMPRESA: TIntegerField;
    fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_CONHEC_TRANSP: TIntegerField;
    fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_SEQUENCIA: TIntegerField;
    fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_TIPO: TStringField;
    fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_NOTA_FISCAL: TIntegerField;
    fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_CHAVE_ACESSO: TStringField;
    fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_VALOR_TOTAL: TBCDField;
    fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_PESO: TBCDField;
    fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_PIN: TStringField;
    fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_NUMERO: TIntegerField;
    fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_MODELO: TIntegerField;
    fdqryLISTA_CONHECIMENTO_TRANSP_DOCSCTD_SERIE: TIntegerField;
    fdqryTB_CTECTE_CONHEC_TRANSP: TIntegerField;
    fdqryTB_CTECTE_CHAVE_ACESSO: TStringField;
    fdqryTB_CTECTE_PROTOCOLO_AUT: TStringField;
    fdqryTB_CTECTE_RECIBO: TStringField;
    fdqryTB_CTECTE_DATA_HORA_TRANS: TSQLTimeStampField;
    fdqryTB_CTECTE_COD_RETORNO: TIntegerField;
    fdqryTB_CTECTE_MSG_RETORNO: TStringField;
    fdqryTB_CTECTE_CAMINHO_PDF: TStringField;
    fdqryTB_CTECTE_CAMINHO_XML: TStringField;
    fdqryTB_CTECTE_CAMINHO_XML_CANC: TStringField;
    fdqryTB_CTECTE_CAMINHO_XML_AUT: TStringField;
    fdqryTB_CTECTE_DATA_HORA_CANC: TSQLTimeStampField;
    fdqryTB_CTECTE_PROTOCOLO_CANC: TStringField;
    fdqryTB_CTECTE_MOTIVO_CANCELAMENTO: TStringField;
    fdqryTB_CTECTE_USUARIO: TIntegerField;
    fdqryTB_CTECTE_USUARIO_CANCEL: TIntegerField;
    fdqryTB_CTECTE_AMBIENTE: TIntegerField;
    fdqryTB_CTECTE_FORMA_EMISSAO: TIntegerField;
    fdqryTB_CTECTE_CAMINHO_XML_CCE: TStringField;
    fdqryTB_CTECTE_DATA_HORA_CCE: TSQLTimeStampField;
    fdqryTB_CTECTE_PROTOCOLO_CCE: TStringField;
    fdqryTB_CTECTE_SEQUENCIA_CCE: TIntegerField;
    fdqryTB_CTECTE_XML: TBlobField;
    fdqryTB_CTECTE_LOTE: TIntegerField;
    fdqryTB_CTECLI_ID: TIntegerField;
    fdqryTB_CTECLI_TIPO_PESSOA: TStringField;
    fdqryTB_CTECLI_RSOCIAL_NOME: TStringField;
    fdqryTB_CTECLI_FANTASIA_APELIDO: TStringField;
    fdqryTB_CTECLI_CNPJ_CPF: TStringField;
    fdqryTB_CTECLI_IE_RG: TStringField;
    fdqryTB_CTECLI_ENDERECO: TStringField;
    fdqryTB_CTECLI_COMPLEMENTO: TStringField;
    fdqryTB_CTECLI_NUMERO: TStringField;
    fdqryTB_CTECLI_BAIRRO: TStringField;
    fdqryTB_CTECLI_TELEFONE: TStringField;
    fdqryTB_CTECLI_CEP: TStringField;
    fdqryTB_CTECLI_EMAIL: TStringField;
    fdqryTB_CTECLI_CIDADE_NOME: TStringField;
    fdqryTB_CTECLI_COD_MUNICIPIO: TStringField;
    fdqryTB_CTECLI_UF: TStringField;
    fdqryTB_CTECTE_EMITIR_RECEBER: TStringField;
    fdqryTB_CTECTE_OBSERVACAO: TBlobField;
    fdqryTB_CTECTE_VALOR_TOTAL: TBCDField;
    fdqryTB_CTECTE_VALOR_RECEBER: TBCDField;
    fdqryTB_CTECTE_ICMS_CST: TStringField;
    fdqryTB_CTECTE_ICMS_BC: TBCDField;
    fdqryTB_CTECTE_ICMS_ALIQ: TBCDField;
    fdqryTB_CTECTE_ICMS_VALOR: TBCDField;
    fdqryTB_CTECTE_ICMS_RED_ALIQ: TBCDField;
    fdqryTB_CTECTE_ICMS_CRED_VALOR: TBCDField;
    fdqryTB_CTECTE_ICMS_BC_DEST: TBCDField;
    fdqryTB_CTECTE_ICMS_ALIQ_DEST: TBCDField;
    fdqryTB_CTECTE_ICMS_ALIQ_INTER: TBCDField;
    fdqryTB_CTECTE_ICMS_PARTILHA: TBCDField;
    fdqryTB_CTECTE_ICMS_VALOR_DEST: TBCDField;
    fdqryTB_CTECTE_ICMS_VALOR_ORIGEM: TBCDField;
    fdqryTB_CTECTE_FCP_ALIQ: TBCDField;
    fdqryTB_CTECTE_FCP_VALOR: TBCDField;
    fdqryTB_CTECTE_ICMS_CRED_ALIQ: TBCDField;
    fdqryTB_CTECTE_ICMS_VALOR_DIFAL: TBCDField;
    fdqryLISTA_CONHECIMENTO_TRANSP_SERV: TFDQuery;
    fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_EMPRESA: TIntegerField;
    fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_CONHEC_TRANSP: TIntegerField;
    fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_SEQUENCIA: TIntegerField;
    fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_DESCRICAO: TStringField;
    fdqryLISTA_CONHECIMENTO_TRANSP_SERVCTS_VALOR: TBCDField;
    fdqryTB_CTECTE_RNTRC: TStringField;
    fdqryTB_CTECTE_VEICULO: TIntegerField;
    fdqryLISTA_CONHECIMENTO_TRANSP_QTDES: TFDQuery;
    fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_EMPRESA: TIntegerField;
    fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_CONHEC_TRANSP: TIntegerField;
    fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_SEQUENCIA: TIntegerField;
    fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_UNIDADE: TStringField;
    fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_DESC_MEDIDA: TStringField;
    fdqryLISTA_CONHECIMENTO_TRANSP_QTDESCTQ_QUANTIDADE: TBCDField;
    fdqryTB_CTECTE_PROD_PRED: TStringField;
    fdqryTB_CTECTE_OUT_CAT: TStringField;
    ACBrMailCTe: TACBrMail;
    fdqryTB_CTECTE_VALOR_CARGA: TBCDField;
    fdqryTB_CTECTE_SEGURADORA: TIntegerField;
    fdqryTB_CTECTE_SEG_NOME: TStringField;
    fdqryTB_CTECTE_SEG_CNPJ: TStringField;
    fdqryTB_CTECTE_SEG_APOLICE: TStringField;
    fdqryTB_CTECTE_SEG_AVERBACAO: TStringField;
    fdqryTB_CTECTE_SEG_RESP: TIntegerField;
    frxReport1: TfrxReport;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCTe: TDMCTe;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
