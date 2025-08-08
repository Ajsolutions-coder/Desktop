unit UDMBorderoFolhaPagto;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMBorderoFolhaPagto = class(TDataModule)
    fdtrnsBorderoFolhaPagto: TFDTransaction;
    fdqryTB_BORDERO_FOLHA_PGTO: TFDQuery;
    dsTB_BORDERO_FOLHA_PGTO: TDataSource;
    fdqryTB_BORDERO_FOLHA_PGTOBFP_EMPRESA: TIntegerField;
    fdqryTB_BORDERO_FOLHA_PGTOBFP_ID: TIntegerField;
    fdqryTB_BORDERO_FOLHA_PGTOBFP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_BORDERO_FOLHA_PGTOBFP_DT_EMISSAO: TDateField;
    fdqryTB_BORDERO_FOLHA_PGTOBFP_DT_PAGAMENTO: TDateField;
    fdqryTB_BORDERO_FOLHA_PGTOBFP_USUARIO: TIntegerField;
    fdqryTB_BORDERO_FOLHA_PGTOBFP_STATUS: TStringField;
    fdqryTB_BORDERO_FOLHA_PGTOBFP_VALOR: TBCDField;
    fdqryTB_BORDERO_FOLHA_PGTOBFP_MES: TIntegerField;
    fdqryTB_BORDERO_FOLHA_PGTOBFP_ANO: TIntegerField;
    fdqryLISTA_BORDERO_FOLHA_PGTO: TFDQuery;
    fdqryLISTA_BORDERO_FOLHA_PGTOBFP_EMPRESA: TIntegerField;
    fdqryLISTA_BORDERO_FOLHA_PGTOBFP_STATUS: TStringField;
    fdqryLISTA_BORDERO_FOLHA_PGTOBFP_ID: TIntegerField;
    fdqryLISTA_BORDERO_FOLHA_PGTOBFP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_BORDERO_FOLHA_PGTOBFP_DT_EMISSAO: TDateField;
    fdqryLISTA_BORDERO_FOLHA_PGTOBFP_DT_PAGAMENTO: TDateField;
    fdqryLISTA_BORDERO_FOLHA_PGTOBFP_USUARIO: TIntegerField;
    fdqryLISTA_BORDERO_FOLHA_PGTOBFP_VALOR: TBCDField;
    fdqryLISTA_BORDERO_FOLHA_PGTOBFP_MES: TIntegerField;
    fdqryLISTA_BORDERO_FOLHA_PGTOBFP_ANO: TIntegerField;
    dsLISTA_BORDERO_FOLHA_PGTO: TDataSource;
    fdqryLISTA_FOLHA_PAG: TFDQuery;
    fdqryLISTA_FOLHA_PAGFLP_EMPRESA: TIntegerField;
    fdqryLISTA_FOLHA_PAGFLP_ID: TIntegerField;
    fdqryLISTA_FOLHA_PAGFLP_STATUS: TStringField;
    fdqryLISTA_FOLHA_PAGFLP_DT_EMISSAO: TDateField;
    fdqryLISTA_FOLHA_PAGFLP_COLABORADOR: TIntegerField;
    fdqryLISTA_FOLHA_PAGFLP_USUARIO: TIntegerField;
    fdqryLISTA_FOLHA_PAGFLP_VALOR_TOTAL: TBCDField;
    fdqryLISTA_FOLHA_PAGFLP_VALOR_DEBITO: TBCDField;
    fdqryLISTA_FOLHA_PAGFLP_VALOR_CREDITO: TBCDField;
    fdqryLISTA_FOLHA_PAGFLP_MES: TIntegerField;
    fdqryLISTA_FOLHA_PAGFLP_ANO: TIntegerField;
    fdqryLISTA_FOLHA_PAGCOL_APELIDO: TStringField;
    fdqryLISTA_FOLHA_PAGCOL_NOME: TStringField;
    fdqryLISTA_FOLHA_PAGCOL_CPF: TStringField;
    fdqryLISTA_FOLHA_PAGCID_NOME: TStringField;
    fdqryLISTA_FOLHA_PAGFLP_DT_PAGAMENTO: TDateField;
    dsLISTA_FOLHA_PAG: TDataSource;
    fdqryLISTA_FOLHA_PAGFLP_BORDERO: TIntegerField;
    fdqryLISTA_BORDERO_FOLHA_PGTOUSU_NOME: TStringField;
    fdqryLISTA_COLABORADOR: TFDQuery;
    fdqryLISTA_COLABORADORCOL_EMPRESA: TIntegerField;
    fdqryLISTA_COLABORADORCOL_ID: TIntegerField;
    fdqryLISTA_COLABORADORCOL_NOME: TStringField;
    fdqryLISTA_COLABORADORCOL_APELIDO: TStringField;
    fdqryLISTA_COLABORADORCOL_DT_NASCIMENTO: TDateField;
    fdqryLISTA_COLABORADORCOL_ENDERECO: TStringField;
    fdqryLISTA_COLABORADORCOL_BAIRRO: TStringField;
    fdqryLISTA_COLABORADORCOL_NUMERO: TStringField;
    fdqryLISTA_COLABORADORCOL_COMPLEMENTO: TStringField;
    fdqryLISTA_COLABORADORCOL_CIDADE: TIntegerField;
    fdqryLISTA_COLABORADORCOL_CEP: TStringField;
    fdqryLISTA_COLABORADORCOL_SALARIO: TBCDField;
    fdqryLISTA_COLABORADORCOL_STATUS: TStringField;
    fdqryLISTA_COLABORADORCOL_PROFISSAO: TStringField;
    fdqryLISTA_COLABORADORCOL_CPF: TStringField;
    fdqryLISTA_COLABORADORCOL_RG: TStringField;
    fdqryLISTA_COLABORADORCOL_ESTADO_CIVIL: TStringField;
    fdqryLISTA_COLABORADORCOL_DT_CADASTRO: TDateField;
    fdqryLISTA_COLABORADORCOL_EDITADO: TStringField;
    fdqryLISTA_COLABORADORCOL_FUNCAO: TStringField;
    fdqryLISTA_COLABORADORCOL_SERIE: TStringField;
    fdqryLISTA_COLABORADORCOL_TITULO_ELEITOR: TStringField;
    fdqryLISTA_COLABORADORCOL_TITULO_ZONA: TStringField;
    fdqryLISTA_COLABORADORCOL_TITULO_SECAO: TStringField;
    fdqryLISTA_COLABORADORCOL_PIS: TStringField;
    fdqryLISTA_COLABORADORCOL_DATA_ADMISSAO: TDateField;
    fdqryLISTA_COLABORADORCOL_DATA_AFASTAMENTO: TDateField;
    fdqryLISTA_COLABORADORCOL_HORARIO_ENTRADA: TTimeField;
    fdqryLISTA_COLABORADORCOL_INTERVALO_INCIAIL: TTimeField;
    fdqryLISTA_COLABORADORCOL_INTERVALO_FINAL: TTimeField;
    fdqryLISTA_COLABORADORCOL_HORARIO_SAIDA: TTimeField;
    fdqryLISTA_COLABORADORCOL_RAZAO_SOCIAL_REGISTRADA: TStringField;
    fdqryLISTA_COLABORADORCOL_CARTAO_PONTO: TStringField;
    fdqryLISTA_COLABORADORCOL_CARTEIRA_TRABALHO: TStringField;
    fdqryLISTA_COLABORADORCOL_SALARIO_VALOR: TBCDField;
    dtsLISTA_COLABORADOR: TDataSource;
    fdqryLISTA_COLABORADORCOL_SELECIONADO: TStringField;
    fdqryTB_BORDERO_FOLHA_PGTOFC_VALOR: TCurrencyField;
    fdqryTB_BORDERO_FOLHA_PGTOBFP_CONF_FOLHA_PAGTO: TIntegerField;
    fdqryTB_FOLHA_PAG_CONF: TFDQuery;
    fdqryTB_FOLHA_PAG_CONFFLC_EMPRESA: TIntegerField;
    fdqryTB_FOLHA_PAG_CONFFLC_ID: TIntegerField;
    fdqryTB_FOLHA_PAG_CONFFLC_BANCO: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_CONTA: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_CONTA_DIG: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_AGENCIA: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_AGENCIA_DIG: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_AG_CONTA_DIG: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_TIPO_SERVICO: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_FORMA_LANCAMENTO: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_CONVENIO: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_LAYOUT: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_EMP_NOME: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_EMP_TIPO_INSC: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_EMP_NUMERO_INC: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_ENDERECO: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_NUMERO: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_COMPLEMENTO: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_CIDADE: TIntegerField;
    fdqryTB_FOLHA_PAG_CONFFLC_CEP: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_CAMINHO_ARQUIVOS: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_LOTE: TIntegerField;
    fdqryTB_FOLHA_PAG_CONFFLC_CAMARA: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_BAIRRO: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_PADRAO: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_CONTA_NUMERO: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_CONTA_BANCO: TStringField;
    fdqryTB_FOLHA_PAG_CONFFLC_CONTA_AGENCIA: TStringField;
    dsTB_FOLHA_PAG_CONF: TDataSource;
    fdqryTB_FOLHA_PAG_CONFCID_NOME: TStringField;
    fdqryTB_FOLHA_PAG_CONFEST_SIGLA: TStringField;
    fdqryTB_FOLHA_PAG_CONFBCO_NOME_BANCO: TStringField;
    fdqryLISTA_FOLHA_PAGEST_SIGLA: TStringField;
    fdqryLISTA_FOLHA_PAGCOL_ENDERECO: TStringField;
    fdqryLISTA_FOLHA_PAGCOL_BAIRRO: TStringField;
    fdqryLISTA_FOLHA_PAGCOL_NUMERO: TStringField;
    fdqryLISTA_FOLHA_PAGCOL_COMPLEMENTO: TStringField;
    fdqryLISTA_FOLHA_PAGCOL_CEP: TStringField;
    fdqryTB_BORDERO_FOLHA_PGTOBFP_LOTE: TIntegerField;
    fdqryLISTA_FOLHA_PAGFLP_SALARIO_BASE: TBCDField;
    fdqryLISTA_FOLHA_PAGCOL_AGENCIA: TStringField;
    fdqryLISTA_FOLHA_PAGCOL_AGENCIA_DIG: TStringField;
    fdqryLISTA_FOLHA_PAGCOL_CONTA: TStringField;
    fdqryLISTA_FOLHA_PAGCOL_CONTA_DIG: TStringField;
    fdqryLISTA_FOLHA_PAGCOL_BANCO: TStringField;
    fdqryLISTA_FOLHA_PAGCOL_CC_AG_DIG: TStringField;
    procedure fdqryTB_BORDERO_FOLHA_PGTOCalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMBorderoFolhaPagto: TDMBorderoFolhaPagto;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

procedure TDMBorderoFolhaPagto.fdqryTB_BORDERO_FOLHA_PGTOCalcFields(
  DataSet: TDataSet);
var
  registro: TBookmark;
begin
  fdqryTB_BORDERO_FOLHA_PGTOFC_VALOR.asFloat := 0;
  registro := fdqryLISTA_FOLHA_PAG.GetBookmark;
  fdqryLISTA_FOLHA_PAG.DisableControls;
  try
    fdqryLISTA_FOLHA_PAG.First;
    while not(fdqryLISTA_FOLHA_PAG.Eof) do
    begin
      fdqryTB_BORDERO_FOLHA_PGTOFC_VALOR.AsFloat := fdqryTB_BORDERO_FOLHA_PGTOFC_VALOR.AsFloat
                                                        + DMBorderoFolhaPagto.fdqryLISTA_FOLHA_PAGFLP_VALOR_TOTAL.AsCurrency;

      fdqryLISTA_FOLHA_PAG.Next;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_FOLHA_PAG.RecordCount > 0) then
    begin
      fdqryLISTA_FOLHA_PAG.GotoBookmark(Registro);
      fdqryLISTA_FOLHA_PAG.FreeBookmark(Registro);
    end;
    fdqryLISTA_FOLHA_PAG.EnableControls;
  end;
end;

end.
