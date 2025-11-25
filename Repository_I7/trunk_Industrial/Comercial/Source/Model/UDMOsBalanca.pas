unit UDMOsBalanca;

interface

uses
  System.SysUtils, System.Classes, UDMBase, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, frxClass, frxDBSet;

type
  TDMOSBalanca = class(TDataModule)
    fdtrnsOSBalanca: TFDTransaction;
    fdqryTB_OS_BALANCA: TFDQuery;
    dsTB_OS_BALANCA: TDataSource;
    fdqryTB_OS_BALANCAOSB_EMPRESA: TIntegerField;
    fdqryTB_OS_BALANCAOSB_ID: TIntegerField;
    fdqryTB_OS_BALANCAOSB_STATUS: TStringField;
    fdqryTB_OS_BALANCAOSB_DT_EMISSAO: TDateField;
    fdqryTB_OS_BALANCAOSB_DT_FECHAMENTO: TDateField;
    fdqryTB_OS_BALANCAOSB_FORMA_PAGTO: TIntegerField;
    fdqryTB_OS_BALANCAOSB_TECNICO: TIntegerField;
    fdqryTB_OS_BALANCAOSB_GRUPO_PRODUTO: TIntegerField;
    fdqryTB_OS_BALANCAOSB_MARCA_PRODUTO: TIntegerField;
    fdqryTB_OS_BALANCAOSB_CARGA: TBCDField;
    fdqryTB_OS_BALANCAOSB_NR_INMETRO: TStringField;
    fdqryTB_OS_BALANCAOSB_NR_SERIE: TStringField;
    fdqryTB_OS_BALANCAOSB_NOSSO_LACRE: TStringField;
    fdqryTB_OS_BALANCAOSB_LACRE_AZUL: TStringField;
    fdqryTB_OS_BALANCAOSB_CLIENTE: TIntegerField;
    fdqryTB_OS_BALANCAOSB_VALOR_SERVICO: TBCDField;
    fdqryTB_OS_BALANCAOSB_VALOR_PECAS: TBCDField;
    fdqryTB_OS_BALANCAOSB_VALOR_DESCONTO: TBCDField;
    fdqryTB_OS_BALANCAOSB_DESCONTO: TBCDField;
    fdqryTB_OS_BALANCAOSB_VALOR_TOTAL: TBCDField;
    fdqryTB_OS_BALANCAOSB_DESCRICAO_SERVICOS: TStringField;
    fdqryTB_OS_BALANCAOSB_OBSERVACAO: TStringField;
    fdqryTB_OS_BALANCAOSB_ACESSORIOS: TStringField;
    fdqryTB_OS_BALANCAOSB_DESFEITOS: TStringField;
    fdqryLISTA_OS_BALANCA: TFDQuery;
    fdqryLISTA_OS_BALANCAOSB_EMPRESA: TIntegerField;
    fdqryLISTA_OS_BALANCAOSB_ID: TIntegerField;
    fdqryLISTA_OS_BALANCAOSB_STATUS: TStringField;
    fdqryLISTA_OS_BALANCAOSB_DT_EMISSAO: TDateField;
    fdqryLISTA_OS_BALANCAOSB_DT_FECHAMENTO: TDateField;
    fdqryLISTA_OS_BALANCAOSB_FORMA_PAGTO: TIntegerField;
    fdqryLISTA_OS_BALANCAOSB_TECNICO: TIntegerField;
    fdqryLISTA_OS_BALANCAOSB_GRUPO_PRODUTO: TIntegerField;
    fdqryLISTA_OS_BALANCAOSB_MARCA_PRODUTO: TIntegerField;
    fdqryLISTA_OS_BALANCAOSB_CARGA: TBCDField;
    fdqryLISTA_OS_BALANCAOSB_NR_INMETRO: TStringField;
    fdqryLISTA_OS_BALANCAOSB_NR_SERIE: TStringField;
    fdqryLISTA_OS_BALANCAOSB_NOSSO_LACRE: TStringField;
    fdqryLISTA_OS_BALANCAOSB_LACRE_AZUL: TStringField;
    fdqryLISTA_OS_BALANCAOSB_CLIENTE: TIntegerField;
    fdqryLISTA_OS_BALANCAOSB_VALOR_SERVICO: TBCDField;
    fdqryLISTA_OS_BALANCAOSB_VALOR_PECAS: TBCDField;
    fdqryLISTA_OS_BALANCAOSB_VALOR_DESCONTO: TBCDField;
    fdqryLISTA_OS_BALANCAOSB_DESCONTO: TBCDField;
    fdqryLISTA_OS_BALANCAOSB_VALOR_TOTAL: TBCDField;
    fdqryLISTA_OS_BALANCAOSB_DESCRICAO_SERVICOS: TStringField;
    fdqryLISTA_OS_BALANCAOSB_OBSERVACAO: TStringField;
    fdqryLISTA_OS_BALANCAOSB_ACESSORIOS: TStringField;
    fdqryLISTA_OS_BALANCAOSB_DESFEITOS: TStringField;
    fdqryLISTA_OS_BALANCATEC_NOME: TStringField;
    fdqryLISTA_OS_BALANCACLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_OS_BALANCAFPG_DESCRICAO: TStringField;
    dsLISTA_OS_BALANCA: TDataSource;
    fdqryTB_OS_BALANCA_PECA: TFDQuery;
    dsTB_OS_BALANCA_PECA: TDataSource;
    fdqryTB_OS_BALANCA_PECAOSP_EMPRESA: TIntegerField;
    fdqryTB_OS_BALANCA_PECAOSP_OS_BALANCA: TIntegerField;
    fdqryTB_OS_BALANCA_PECAOSP_SEQUENCIA: TIntegerField;
    fdqryTB_OS_BALANCA_PECAOSP_PRODUTO: TIntegerField;
    fdqryTB_OS_BALANCA_PECAOSP_VALOR_UNITARIO: TBCDField;
    fdqryTB_OS_BALANCA_PECAOSP_QUANTIDADE: TFMTBCDField;
    fdqryTB_OS_BALANCA_PECAOSP_VALOR_TOTAL: TBCDField;
    fdqryLISTA_OS_BALANCA_PECA: TFDQuery;
    fdqryLISTA_OS_BALANCA_PECAOSP_EMPRESA: TIntegerField;
    fdqryLISTA_OS_BALANCA_PECAOSP_OS_BALANCA: TIntegerField;
    fdqryLISTA_OS_BALANCA_PECAOSP_SEQUENCIA: TIntegerField;
    fdqryLISTA_OS_BALANCA_PECAOSP_PRODUTO: TIntegerField;
    fdqryLISTA_OS_BALANCA_PECAOSP_VALOR_UNITARIO: TBCDField;
    fdqryLISTA_OS_BALANCA_PECAOSP_QUANTIDADE: TFMTBCDField;
    fdqryLISTA_OS_BALANCA_PECAOSP_VALOR_TOTAL: TBCDField;
    fdqryLISTA_OS_BALANCA_PECAPRD_DESCRICAO: TStringField;
    dsLISTA_OS_BALANCA_PECA: TDataSource;
    fdqryTB_OS_BALANCAOSB_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_OS_BALANCAFC_TOTAL_PECAS: TCurrencyField;
    fdqryLISTA_CHEQUE_RECEBIDO: TFDQuery;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_EMPRESA: TIntegerField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_ID: TIntegerField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_STATUS: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_SITUACAO: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CHEQUE: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_BANCO: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_AGENCIA: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_NUMERO_CONTA: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE: TBCDField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_EMISSAO: TDateField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_DT_VENCIMENTO: TDateField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_VENCIMENTO_ORIGINAL: TDateField;
    fdqryLISTA_CHEQUE_RECEBIDOCHR_TIPO_CHEQUE: TStringField;
    fdqryLISTA_CHEQUE_RECEBIDOEMT_RSOCIAL_NOME: TStringField;
    fdqryLISTA_RECEBIMENTO: TFDQuery;
    fdqryLISTA_RECEBIMENTOREC_ID: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_EMPRESA: TIntegerField;
    fdqryLISTA_RECEBIMENTOREC_STATUS: TStringField;
    fdqryLISTA_RECEBIMENTOREC_DT_VENCIMENTO: TDateField;
    fdqryLISTA_RECEBIMENTOREC_DOCUMENTO: TStringField;
    fdqryLISTA_RECEBIMENTOVALOR_DOCUMENTO: TBCDField;
    fdqryLISTA_RECEBIMENTOVALOR_ABERTO: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_VALOR: TBCDField;
    fdqryLISTA_RECEBIMENTOREC_ORIGEM: TStringField;
    fdqryLISTA_RECEBIMENTOREC_ID_ORIGEM: TIntegerField;
    dsLISTA_CHEQUE_RECEBIDO: TDataSource;
    dsLISTA_RECEBIMENTO: TDataSource;
    fdqryTB_OS_BALANCAFC_VALOR_TOTAL_RECEBIDO: TFloatField;
    fdqryTB_OS_BALANCAFC_VALOR_RECEBER_APRAZO: TFloatField;
    fdqryTB_OS_BALANCAFC_VALOR_RECEBIDO_CHEQUE: TFloatField;
    fdqryTB_OS_BALANCAFC_TOTAL_FINANCEIRO: TCurrencyField;
    fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_DINHEIRO: TBCDField;
    fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CARTAO: TBCDField;
    fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CREDITO: TBCDField;
    fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CHEQUE: TBCDField;
    fdqryTB_OS_BALANCAOSB_CAIXA: TIntegerField;
    fdqryTB_OS_BALANCAOSB_VALOR_TOTAL_RECEBIDO: TBCDField;
    fdqryTB_OS_BALANCAOSB_DT_FATURAMENTO: TDateField;
    fdqryLISTA_OS_BALANCAOSB_DT_FATURAMENTO: TDateField;
    fdqryIMP_OS: TFDQuery;
    fdqryIMP_OSOSB_EMPRESA: TIntegerField;
    fdqryIMP_OSOSB_STATUS: TStringField;
    fdqryIMP_OSOSB_DT_EMISSAO: TDateField;
    fdqryIMP_OSOSB_DT_FECHAMENTO: TDateField;
    fdqryIMP_OSOSB_DT_FATURAMENTO: TDateField;
    fdqryIMP_OSOSB_FORMA_PAGTO: TIntegerField;
    fdqryIMP_OSOSB_TECNICO: TIntegerField;
    fdqryIMP_OSOSB_GRUPO_PRODUTO: TIntegerField;
    fdqryIMP_OSOSB_MARCA_PRODUTO: TIntegerField;
    fdqryIMP_OSOSB_CARGA: TBCDField;
    fdqryIMP_OSOSB_NR_INMETRO: TStringField;
    fdqryIMP_OSOSB_NR_SERIE: TStringField;
    fdqryIMP_OSOSB_NOSSO_LACRE: TStringField;
    fdqryIMP_OSOSB_LACRE_AZUL: TStringField;
    fdqryIMP_OSOSB_CLIENTE: TIntegerField;
    fdqryIMP_OSOSB_VALOR_SERVICO: TBCDField;
    fdqryIMP_OSOSB_VALOR_PECAS: TBCDField;
    fdqryIMP_OSOSB_VALOR_DESCONTO: TBCDField;
    fdqryIMP_OSOSB_DESCONTO: TBCDField;
    fdqryIMP_OSOSB_VALOR_TOTAL: TBCDField;
    fdqryIMP_OSOSB_DESCRICAO_SERVICOS: TStringField;
    fdqryIMP_OSOSB_OBSERVACAO: TStringField;
    fdqryIMP_OSOSB_ACESSORIOS: TStringField;
    fdqryIMP_OSOSB_DESFEITOS: TStringField;
    fdqryIMP_OSTEC_NOME: TStringField;
    fdqryIMP_OSCLI_RSOCIAL_NOME: TStringField;
    fdqryIMP_OSFPG_DESCRICAO: TStringField;
    frxIMP_OS: TfrxReport;
    frxdbdtstIMP_OS: TfrxDBDataset;
    fdqryIMP_OSOSB_ID: TStringField;
    fdqryIMP_OSCLI_ENDERECO: TStringField;
    fdqryIMP_OSCLI_NUMERO: TStringField;
    fdqryIMP_OSCLI_BAIRRO: TStringField;
    fdqryIMP_OSCID_NOME: TStringField;
    fdqryIMP_OSCLI_CEP: TStringField;
    fdqryIMP_OSCLI_TELEFONE: TStringField;
    fdqryIMP_OSCLI_TIPO_PESSOA: TStringField;
    fdqryIMP_OSCLI_CNPJ_CPF: TStringField;
    fdqryIMP_OSCLI_IE_RG: TStringField;
    fdqryIMP_OSCLI_EMAIL: TStringField;
    fdqryIMP_OSPGRU_DESCRICAO: TStringField;
    fdqryIMP_OSPMAR_DESCRICAO: TStringField;
    fdqryIMP_OS_PECAS: TFDQuery;
    frxdbdtstIMP_OS_PECAS: TfrxDBDataset;
    fdqryIMP_OS_PECASOSP_EMPRESA: TIntegerField;
    fdqryIMP_OS_PECASOSP_OS_BALANCA: TIntegerField;
    fdqryIMP_OS_PECASOSP_SEQUENCIA: TIntegerField;
    fdqryIMP_OS_PECASOSP_PRODUTO: TIntegerField;
    fdqryIMP_OS_PECASOSP_VALOR_UNITARIO: TBCDField;
    fdqryIMP_OS_PECASOSP_QUANTIDADE: TFMTBCDField;
    fdqryIMP_OS_PECASOSP_VALOR_TOTAL: TBCDField;
    fdqryIMP_OS_PECASPRD_DESCRICAO: TStringField;
    fdqryTB_OS_BALANCAOSB_GARANTIA: TStringField;
    fdqryLISTA_OS_BALANCAOSB_GARANTIA: TStringField;
    frxHelpFogoes: TfrxReport;
    frxBijuteria: TfrxReport;
    fdqryLISTA_OS_BALANCAOSB_DIAS_SERV: TIntegerField;
    fdqryLISTA_OS_BALANCAFPG_ESPECIE_MOEDA: TStringField;
    procedure fdqryTB_OS_BALANCACalcFields(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMOSBalanca: TDMOSBalanca;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDMOSBalanca.fdqryTB_OS_BALANCACalcFields(DataSet: TDataSet);
var
  registro: TBookmark;
begin
  fdqryTB_OS_BALANCAFC_TOTAL_PECAS.AsCurrency := 0;

  registro := fdqryLISTA_OS_BALANCA_PECA.GetBookmark;

  fdqryLISTA_OS_BALANCA_PECA.DisableControls;
  try
    fdqryLISTA_OS_BALANCA_PECA.First;
    while not(fdqryLISTA_OS_BALANCA_PECA.Eof) do
    begin
      fdqryTB_OS_BALANCAFC_TOTAL_PECAS.AsCurrency := fdqryTB_OS_BALANCAFC_TOTAL_PECAS.AsCurrency
                                                     + fdqryLISTA_OS_BALANCA_PECAOSP_VALOR_TOTAL.AsCurrency;

      fdqryLISTA_OS_BALANCA_PECA.Next;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_OS_BALANCA_PECA.RecordCount > 0) then
    begin
      fdqryLISTA_OS_BALANCA_PECA.GotoBookmark(Registro);
      fdqryLISTA_OS_BALANCA_PECA.FreeBookmark(Registro);
    end;
    fdqryLISTA_OS_BALANCA_PECA.EnableControls;
  end;

    // Financeiro
  fdqryTB_OS_BALANCAFC_VALOR_RECEBIDO_CHEQUE.AsFloat := 0;
  fdqryTB_OS_BALANCAFC_VALOR_TOTAL_RECEBIDO.AsFloat := 0;
  fdqryTB_OS_BALANCAFC_VALOR_RECEBER_APRAZO.AsFloat := 0;
  fdqryTB_OS_BALANCAFC_TOTAL_FINANCEIRO.AsFloat     := 0;

  // Cheques Recebidos
  registro := fdqryLISTA_CHEQUE_RECEBIDO.GetBookmark;
  fdqryLISTA_CHEQUE_RECEBIDO.DisableControls;
  try
    fdqryLISTA_CHEQUE_RECEBIDO.First;
    while not(fdqryLISTA_CHEQUE_RECEBIDO.Eof) do
    begin
      fdqryTB_OS_BALANCAFC_VALOR_RECEBIDO_CHEQUE.AsFloat := (fdqryTB_OS_BALANCAFC_VALOR_RECEBIDO_CHEQUE.AsFloat
                                                              + fdqryLISTA_CHEQUE_RECEBIDOCHR_VALOR_CHEQUE.AsFloat);

      fdqryLISTA_CHEQUE_RECEBIDO.Next;
    end;

  finally
    if (Registro <> nil) and (fdqryLISTA_CHEQUE_RECEBIDO.RecordCount > 0) then
    begin
      fdqryLISTA_CHEQUE_RECEBIDO.GotoBookmark(Registro);
      fdqryLISTA_CHEQUE_RECEBIDO.FreeBookmark(Registro);
    end;
    fdqryLISTA_CHEQUE_RECEBIDO.EnableControls;
  end;

  // Recebimentos
  registro := fdqryLISTA_RECEBIMENTO.GetBookmark;
  fdqryLISTA_RECEBIMENTO.DisableControls;
  try
    fdqryLISTA_RECEBIMENTO.First;
    while not(fdqryLISTA_RECEBIMENTO.Eof) do
    begin
      fdqryTB_OS_BALANCAFC_TOTAL_FINANCEIRO.AsFloat := (fdqryTB_OS_BALANCAFC_TOTAL_FINANCEIRO.AsFloat
                                                         + fdqryLISTA_RECEBIMENTOREC_VALOR.AsFloat);

      fdqryLISTA_RECEBIMENTO.Next;
    end;
  finally
    if (Registro <> nil) and (fdqryLISTA_RECEBIMENTO.RecordCount > 0) then
    begin
      fdqryLISTA_RECEBIMENTO.GotoBookmark(Registro);
      fdqryLISTA_RECEBIMENTO.FreeBookmark(Registro);
    end;
    fdqryLISTA_RECEBIMENTO.EnableControls;
  end;

  // Total Recebido
  fdqryTB_OS_BALANCAFC_VALOR_TOTAL_RECEBIDO.AsFloat := (fdqryTB_OS_BALANCAFC_VALOR_RECEBIDO_CHEQUE.AsFloat
                                                        + fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_DINHEIRO.AsFloat
                                                        + fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CREDITO.AsFloat
                                                        + fdqryTB_OS_BALANCAOSB_VALOR_RECEBIDO_CARTAO.AsFloat);
  // Valor a Receber à Prazo
  fdqryTB_OS_BALANCAFC_VALOR_RECEBER_APRAZO.AsFloat := (fdqryTB_OS_BALANCAOSB_VALOR_TOTAL.AsFloat
                                                         - fdqryTB_OS_BALANCAFC_VALOR_TOTAL_RECEBIDO.AsFloat);
end;

end.
