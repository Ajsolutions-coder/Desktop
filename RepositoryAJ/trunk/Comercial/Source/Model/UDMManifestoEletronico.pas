unit UDMManifestoEletronico;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, ACBrBase, ACBrDFe, ACBrMDFe,
  ACBrMDFeDAMDFeClass, ACBrMDFeDAMDFEFR, frxClass, ACBrDFeReport;

type
  TDMManifestoEletronico = class(TDataModule)
    fdtrnsManifesto: TFDTransaction;
    fdqryLISTA_MANIFESTO: TFDQuery;
    dsLISTA_MANIFESTO: TDataSource;
    fdqryTB_MANIFESTO: TFDQuery;
    dsTB_MANIFESTO: TDataSource;
    fdqryLISTA_PERCURSO: TFDQuery;
    dsLISTA_PERCURSO: TDataSource;
    fdqryLISTA_PERCURSOMEP_EMPRESA: TIntegerField;
    fdqryLISTA_PERCURSOMEP_NUMERO: TIntegerField;
    fdqryLISTA_DOCUMENTOS: TFDQuery;
    dsLISTA_DOCUMENTOS: TDataSource;
    fdqryLISTA_DOCUMENTOSMED_EMPRESA: TIntegerField;
    fdqryLISTA_DOCUMENTOSMED_NUMERO: TIntegerField;
    fdqryLISTA_DOCUMENTOSMED_TIPO_DOC: TStringField;
    fdqryLISTA_DOCUMENTOSMED_CHAVE_ACESSO: TStringField;
    fdqryLISTA_DOCUMENTOSMED_VALOR_NOTA: TBCDField;
    fdqryLISTA_DOCUMENTOSMED_PESO_BRUTO: TBCDField;
    fdqryLISTA_DOCUMENTOSMED_ORDEM: TIntegerField;
    fdqryTB_PERCURSO: TFDQuery;
    dsTB_PERCURSO: TDataSource;
    fdqryTB_PERCURSOMEP_EMPRESA: TIntegerField;
    fdqryTB_PERCURSOMEP_NUMERO: TIntegerField;
    fdqryTB_DOCUMENTOS: TFDQuery;
    dsTB_DOCUMENTOS: TDataSource;
    fdqryTB_DOCUMENTOSMED_EMPRESA: TIntegerField;
    fdqryTB_DOCUMENTOSMED_NUMERO: TIntegerField;
    fdqryTB_DOCUMENTOSMED_TIPO_DOC: TStringField;
    fdqryTB_DOCUMENTOSMED_CHAVE_ACESSO: TStringField;
    fdqryTB_DOCUMENTOSMED_VALOR_NOTA: TBCDField;
    fdqryTB_DOCUMENTOSMED_PESO_BRUTO: TBCDField;
    fdqryTB_DOCUMENTOSMED_ORDEM: TIntegerField;
    fdqryTB_PERCURSOMEP_UF: TStringField;
    fdqryLISTA_PERCURSOMEP_UF: TStringField;
    fdqryTB_MANIFESTO_MDF: TFDQuery;
    dsTB_MANIFESTO_MDF: TDataSource;
    fdqryTB_MANIFESTO_MDFMEM_EMPRESA: TIntegerField;
    fdqryTB_MANIFESTO_MDFMEM_MANIFESTO: TIntegerField;
    fdqryTB_MANIFESTO_MDFMEM_STATUS: TStringField;
    fdqryTB_MANIFESTO_MDFMEM_CHAVE_ACESSO: TStringField;
    fdqryTB_MANIFESTO_MDFMEM_PROTOCOLO_AUT: TStringField;
    fdqryTB_MANIFESTO_MDFMEM_RECIBO: TStringField;
    fdqryTB_MANIFESTO_MDFMEM_COD_RETORNO: TIntegerField;
    fdqryTB_MANIFESTO_MDFMEM_MSG_RETORNO: TStringField;
    fdqryTB_MANIFESTO_MDFMEM_CAMINHO_PDF: TStringField;
    fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML: TStringField;
    fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_AUT: TStringField;
    fdqryTB_MANIFESTO_MDFMEM_DATA_HORA_TRANS: TSQLTimeStampField;
    fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_CANC: TStringField;
    fdqryTB_MANIFESTO_MDFMEM_DATA_HORA_CANC: TSQLTimeStampField;
    fdqryTB_MANIFESTO_MDFMEM_PROTOCOLO_CANC: TStringField;
    fdqryTB_MANIFESTO_MDFMEM_MOTIVO_CANCELAMENTO: TStringField;
    fdqryTB_MANIFESTO_MDFMEM_USUARIO: TIntegerField;
    fdqryTB_MANIFESTO_MDFMEM_USUARIO_CANCEL: TIntegerField;
    fdqryTB_MANIFESTO_MDFMEM_AMBIENTE: TIntegerField;
    fdqryTB_MANIFESTO_MDFMEM_FORMA_EMISSAO: TIntegerField;
    fdqryTB_MANIFESTOMAN_EMPRESA: TIntegerField;
    fdqryTB_MANIFESTOMAN_ID: TIntegerField;
    fdqryTB_MANIFESTOMAN_STATUS: TStringField;
    fdqryTB_MANIFESTOMAN_NUMERO: TIntegerField;
    fdqryTB_MANIFESTOMAN_MODELO: TIntegerField;
    fdqryTB_MANIFESTOMAN_SERIE: TStringField;
    fdqryTB_MANIFESTOMAN_DT_EMISSAO: TDateField;
    fdqryTB_MANIFESTOMAN_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_MANIFESTOMAN_DATA_SAIDA: TDateField;
    fdqryTB_MANIFESTOMAN_HORA_SAIDA: TTimeField;
    fdqryTB_MANIFESTOMAN_UF_INICIO: TStringField;
    fdqryTB_MANIFESTOMAN_UF_TERMINO: TStringField;
    fdqryTB_MANIFESTOMAN_FINALIDADE: TIntegerField;
    fdqryTB_MANIFESTOMAN_MODALIDADE: TIntegerField;
    fdqryTB_MANIFESTOMAN_VEICULO: TIntegerField;
    fdqryTB_MANIFESTOMAN_PESO_BRUTO: TBCDField;
    fdqryTB_MANIFESTOMAN_VALOR_CARGA: TBCDField;
    fdqryTB_MANIFESTOMAN_QTDE_NFE: TIntegerField;
    fdqryTB_MANIFESTOMAN_QTDE_NF: TIntegerField;
    fdqryTB_MANIFESTOMAN_QTDE_CTE: TIntegerField;
    fdqryTB_MANIFESTOMAN_QTDE_CT: TIntegerField;
    fdqryTB_MANIFESTOMAN_UNIDADE: TStringField;
    fdqryTB_MANIFESTOMAN_TRANSPORTADOR: TIntegerField;
    fdqryTB_MANIFESTOMAN_RNTRC: TIntegerField;
    fdqryTB_MANIFESTOMAN_CIOT: TIntegerField;
    fdqryLISTA_MANIFESTOMAN_EMPRESA: TIntegerField;
    fdqryLISTA_MANIFESTOMAN_STATUS: TStringField;
    fdqryLISTA_MANIFESTOMAN_ID: TIntegerField;
    fdqryLISTA_MANIFESTOMAN_NUMERO: TIntegerField;
    fdqryLISTA_MANIFESTOMAN_MODELO: TIntegerField;
    fdqryLISTA_MANIFESTOMAN_SERIE: TStringField;
    fdqryLISTA_MANIFESTOMAN_DT_EMISSAO: TDateField;
    fdqryLISTA_MANIFESTOMAN_UF_INICIO: TStringField;
    fdqryLISTA_MANIFESTOMAN_UF_TERMINO: TStringField;
    fdqryLISTA_MANIFESTOMAN_PESO_BRUTO: TBCDField;
    fdqryLISTA_MANIFESTOMAN_VALOR_CARGA: TBCDField;
    fdqryLISTA_MANIFESTOVEI_PLACA: TStringField;
    fdqryTB_MANIFESTOFC_QTDE_NFE: TIntegerField;
    fdqryTB_MANIFESTOFC_QTDE_NF: TIntegerField;
    fdqryTB_MANIFESTOFC_QTDE_CTE: TIntegerField;
    fdqryTB_MANIFESTOFC_QTDE_CT: TIntegerField;
    fdqryTB_MANIFESTOFC_TOTAL_MDF: TCurrencyField;
    fdqryTB_MANIFESTOFC_TOTAL_PESO: TCurrencyField;
    fdqryTB_MANIFESTOMAN_TIPO_EMITENTE: TIntegerField;
    fdqryLISTA_CIDADE: TFDQuery;
    fdqryLISTA_CIDADECID_ID: TIntegerField;
    fdqryLISTA_CIDADECID_NOME: TStringField;
    fdqryLISTA_CIDADECID_CODIGO_MUNICIPIO: TStringField;
    fdqryLISTA_CIDADECID_CEP: TStringField;
    fdqryLISTA_CIDADECID_ESTADO: TIntegerField;
    fdqryLISTA_CIDADEEST_ID: TIntegerField;
    fdqryLISTA_CIDADEEST_SIGLA: TStringField;
    dsLISTA_CIDADE: TDataSource;
    fdqryLISTA_DOCUMENTOSCID_NOME: TStringField;
    fdqryLISTA_DOCUMENTOSCID_CODIGO_MUNICIPIO: TStringField;
    fdqryLISTA_DOCUMENTOSEST_SIGLA: TStringField;
    fdqryLISTA_ENCERRAMENTO: TFDQuery;
    fdqry2: TIntegerField;
    fdqry3: TStringField;
    fdqry4: TStringField;
    fdqry5: TStringField;
    fdqry6: TIntegerField;
    fdqry7: TIntegerField;
    fdqry8: TStringField;
    dsLISTA_ENCERRAMENTO: TDataSource;
    fdqryTB_MANIFESTOMAN_CIDADE_ENCERRAMENTO: TIntegerField;
    fdqryTB_MANIFESTO_MDFMEM_CAMINHO_XML_ENC: TStringField;
    fdqryTB_MANIFESTO_MDFMEM_DATA_HORA_ENC: TSQLTimeStampField;
    fdqryTB_MANIFESTO_MDFMEM_PROTOCOLO_ENC: TStringField;
    fdqryTB_DOCUMENTOSMED_CIDADE: TIntegerField;
    fdqryLISTA_MANIFESTOMEM_CHAVE_ACESSO: TStringField;
    fdqryLISTA_MANIFESTOMEM_RECIBO: TStringField;
    fdqryLISTA_MANIFESTOMEM_DATA_HORA_TRANS: TSQLTimeStampField;
    fdqryLISTA_MANIFESTOMEM_PROTOCOLO_AUT: TStringField;
    fdqryLISTA_MANIFESTOMEM_CAMINHO_PDF: TStringField;
    fdqryPESQUISA_TRANSPORTADOR: TFDQuery;
    fdqryPESQUISA_TRANSPORTADORTRANSP_ID: TIntegerField;
    fdqryPESQUISA_TRANSPORTADORTRANSP_RSOCIAL_NOME: TStringField;
    fdqryPESQUISA_TRANSPORTADORTRANSP_FANTASIA: TStringField;
    fdqryPESQUISA_TRANSPORTADORTRANSP_CPF_CNPJ: TStringField;
    fdqryPESQUISA_TRANSPORTADORTRANSP_PLACA: TStringField;
    dsPESQUISA_TRANSPORTADOR: TDataSource;
    ACBrMDFe: TACBrMDFe;
    fdqryLISTA_MANIFESTOMEM_FORMA_EMISSAO: TIntegerField;
    ACBrMDFeDAMDFEFast: TACBrMDFeDAMDFEFR;
    procedure fdqryTB_MANIFESTOCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMManifestoEletronico: TDMManifestoEletronico;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase, UClassGlobal;

{$R *.dfm}

procedure TDMManifestoEletronico.fdqryTB_MANIFESTOCalcFields(DataSet: TDataSet);
var
  registro, RegistroCheque: TBookmark;
begin
  fdqryTB_MANIFESTOFC_QTDE_NFE.AsInteger := 0;
  fdqryTB_MANIFESTOFC_QTDE_NF.AsInteger := 0;
  fdqryTB_MANIFESTOFC_QTDE_CTE.AsInteger := 0;
  fdqryTB_MANIFESTOFC_QTDE_CT.AsInteger := 0;
  fdqryTB_MANIFESTOFC_TOTAL_MDF.AsCurrency := 0;
  fdqryTB_MANIFESTOFC_TOTAL_PESO.AsFloat := 0;

  registro := fdqryLISTA_DOCUMENTOS.GetBookmark;
  fdqryLISTA_DOCUMENTOS.DisableControls;
  fdqryLISTA_DOCUMENTOS.First;
  while not(fdqryLISTA_DOCUMENTOS.Eof) do
  begin
    if (fdqryLISTA_DOCUMENTOSMED_TIPO_DOC.AsString = 'NF-E') then
      fdqryTB_MANIFESTOFC_QTDE_NFE.AsInteger := fdqryTB_MANIFESTOFC_QTDE_NFE.AsInteger + 1;

    if (fdqryLISTA_DOCUMENTOSMED_TIPO_DOC.AsString = 'NF') then
      fdqryTB_MANIFESTOFC_QTDE_NF.AsInteger := fdqryTB_MANIFESTOFC_QTDE_NF.AsInteger + 1;

    if (fdqryLISTA_DOCUMENTOSMED_TIPO_DOC.AsString = 'CT-E') then
      fdqryTB_MANIFESTOFC_QTDE_CTE.AsInteger := fdqryTB_MANIFESTOFC_QTDE_CTE.AsInteger + 1;

    if (fdqryLISTA_DOCUMENTOSMED_TIPO_DOC.AsString = 'CT') then
      fdqryTB_MANIFESTOFC_QTDE_CT.AsInteger := fdqryTB_MANIFESTOFC_QTDE_CT.AsInteger + 1;

    fdqryTB_MANIFESTOFC_TOTAL_MDF.AsCurrency := TGlobal.GetInstance.Arredondar(fdqryTB_MANIFESTOFC_TOTAL_MDF.AsCurrency +
                                              fdqryLISTA_DOCUMENTOSMED_VALOR_NOTA.AsCurrency, 2);

    fdqryTB_MANIFESTOFC_TOTAL_PESO.AsFloat := TGlobal.GetInstance.Arredondar(fdqryTB_MANIFESTOFC_TOTAL_PESO.AsCurrency +
                                              fdqryLISTA_DOCUMENTOSMED_PESO_BRUTO.AsCurrency, 4);

    fdqryLISTA_DOCUMENTOS.Next;
  end;
  fdqryLISTA_DOCUMENTOS.EnableControls;

end;

end.
