unit UDMOrdemProducao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB, RDprint,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, frxClass, frxDBSet;

type
  TDMOrdemProducao = class(TDataModule)
    fdtrnsOrdemProducao: TFDTransaction;
    dsLISTA_ORDEM_PRODUCAO: TDataSource;
    fdqryLISTA_ORDEM_PRODUCAO_ITEM: TFDQuery;
    dsLISTA_ORDEM_PRODUCAO_ITEM: TDataSource;
    rdprtOrdemProducao: TRDprint;
    fdqryTB_ORDEM_PRODUCAO: TFDQuery;
    dsTB_ORDEM_PRODUCAO: TDataSource;
    fdqryTB_ORDEM_PRODUCAOOP_EMPRESA: TIntegerField;
    fdqryTB_ORDEM_PRODUCAOOP_ID: TIntegerField;
    fdqryTB_ORDEM_PRODUCAOOP_PRODUTO: TIntegerField;
    fdqryTB_ORDEM_PRODUCAOOP_DT_EMISSAO: TDateField;
    fdqryTB_ORDEM_PRODUCAOOP_QUANTIDADE: TBCDField;
    fdqryTB_ORDEM_PRODUCAOOP_STATUS: TStringField;
    fdqryTB_ORDEM_PRODUCAOOP_ORIGEM: TStringField;
    fdqryTB_ORDEM_PRODUCAOOP_ID_ORIGEM: TIntegerField;
    fdqryTB_ORDEM_PRODUCAOOP_USUARIO: TIntegerField;
    fdqryTB_ORDEM_PRODUCAOOP_COLABORADOR: TIntegerField;
    fdqryTB_ORDEM_PRODUCAOOP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_ORDEM_PRODUCAOOP_DT_PRODUCAO: TDateField;
    fdqryLISTA_ORDEM_PRODUCAO: TFDQuery;
    fdqryLISTA_ORDEM_PRODUCAOOP_EMPRESA: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAOOP_ID: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAOOP_PRODUTO: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAOOP_DT_EMISSAO: TDateField;
    fdqryLISTA_ORDEM_PRODUCAOOP_QUANTIDADE: TBCDField;
    fdqryLISTA_ORDEM_PRODUCAOOP_STATUS: TStringField;
    fdqryLISTA_ORDEM_PRODUCAOOP_ORIGEM: TStringField;
    fdqryLISTA_ORDEM_PRODUCAOOP_ID_ORIGEM: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAOOP_USUARIO: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAOOP_COLABORADOR: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAOOP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_ORDEM_PRODUCAOOP_DT_PRODUCAO: TDateField;
    fdqryLISTA_ORDEM_PRODUCAOCOL_NOME: TStringField;
    fdqryLISTA_ORDEM_PRODUCAOPRD_DESCRICAO: TStringField;
    fdqryTB_ORDEM_PRODUCAOOP_TIPO_PRODUTO: TStringField;
    fdqryTB_ORDEM_PRODUCAOOP_UNIDADE: TStringField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_EMPRESA: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE: TBCDField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_DT_EMISSAO: TDateField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_COLABORADOR: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO: TBCDField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_VALOR_TOTAL: TBCDField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_PRODUTO: TIntegerField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMPRD_DESCRICAO: TStringField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_UNIDADE: TStringField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMOPI_TIPO_PRODUTO: TStringField;
    fdqryLISTA_ORDEM_PRODUCAO_ITEMCOL_NOME: TStringField;
    fdqryTB_ORDEM_PRODUCAO_ITEM: TFDQuery;
    dsTB_ORDEM_PRODUCAO_ITEM: TDataSource;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_EMPRESA: TIntegerField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO: TIntegerField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA: TIntegerField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE: TBCDField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_DT_EMISSAO: TDateField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_COLABORADOR: TIntegerField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO: TBCDField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_VALOR_TOTAL: TBCDField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_PRODUTO: TIntegerField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_UNIDADE: TStringField;
    fdqryTB_ORDEM_PRODUCAO_ITEMOPI_TIPO_PRODUTO: TStringField;
    fdqryLISTA_ORDEM_PRODUCAOUSU_NOME: TStringField;
    fdqryTB_ORDEM_PRODUCAOOP_OBSERVACAO: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO: TFDQuery;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEM: TFDQuery;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_EMPRESA: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ID: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_PRODUTO: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_DT_EMISSAO: TDateField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_QUANTIDADE: TBCDField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_STATUS: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ORIGEM: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_ID_ORIGEM: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_USUARIO: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_COLABORADOR: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_DT_PRODUCAO: TDateField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOCOL_NOME: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOUSU_NOME: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_EMPRESA: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_ORDEM_PRODUCAO: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_SEQUENCIA: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_QUANTIDADE: TBCDField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_DT_EMISSAO: TDateField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_COLABORADOR: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_VALOR_UNITARIO: TBCDField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_VALOR_TOTAL: TBCDField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_PRODUTO: TIntegerField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMPRD_DESCRICAO: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_UNIDADE: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMOPI_TIPO_PRODUTO: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAO_ITEMCOL_NOME: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_UNIDADE: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOOP_OBSERVACAO: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOTIPO_PRODUTO: TStringField;
    fdqryTB_ORDEM_PRODUCAOOP_NR_CONTROLE: TStringField;
    fdqryLISTA_ORDEM_PRODUCAOOP_NR_CONTROLE: TStringField;
    fdqryTB_ORDEM_PRODUCAOOP_DESCRICAO: TStringField;
    fdqryLISTA_ORDEM_PRODUCAOOP_DESCRICAO: TStringField;
    fdqryIMPRIMIR_ORDEM_PRODUCAOPRD_DESCRICAO: TStringField;
    fdqryTB_ORDEM_PRODUCAOOP_SEQ_ORIGEM: TIntegerField;
    fdqryRel_Prod_Ordem_Producao: TFDQuery;
    fdqryRel_Prod_Ordem_Prod_Sintetico: TFDQuery;
    fdqryRel_Prod_Ordem_Prod_Analitico: TFDQuery;
    fdqryRel_Prod_Ordem_ProducaoPRD_DESCRICAO: TStringField;
    fdqryRel_Prod_Ordem_ProducaoOPI_VALOR_UNITARIO: TBCDField;
    fdqryRel_Prod_Ordem_ProducaoOPI_PRODUTO: TIntegerField;
    fdqryRel_Prod_Ordem_ProducaoOPI_QUANTIDADE: TBCDField;
    fdqryRel_Prod_Ordem_ProducaoOPI_TOTAL_CUSTO: TBCDField;
    frxdbdtstRel_Prod_Ordem_Prod_Sintetico: TfrxDBDataset;
    frxdbdtstRel_Prod_Ordem_Prod_Analitico: TfrxDBDataset;
    frxdbdtstRel_Prod_Ordem_Producao: TfrxDBDataset;
    frxRel_Prod_Ordem_Prod_Analitico: TfrxReport;
    fdqryRel_Prod_Ordem_Prod_SinteticoOP_PRODUTO: TIntegerField;
    fdqryRel_Prod_Ordem_Prod_SinteticoPRD_DESCRICAO: TStringField;
    fdqryRel_Prod_Ordem_Prod_SinteticoPRD_PRECO_CUSTO: TBCDField;
    fdqryRel_Prod_Ordem_Prod_SinteticoOP_QUANTIDADE: TBCDField;
    fdqryRel_Prod_Ordem_Prod_SinteticoOPI_TOTAL_CUSTO: TBCDField;
    frxRel_Prod_Ordem_Prod_Sintetico: TfrxReport;
    frxRel_Prod_Ordem_Producao: TfrxReport;
    fdqryRel_Prod_Ordem_Prod_AnaliticoOP_PRODUTO: TIntegerField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoPRD_DESCRICAO_ORDEM: TStringField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoOP_QUANTIDADE: TBCDField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoOPI_PRODUTO: TIntegerField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoPRD_DESCRICAO: TStringField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoOPI_VALOR_UNITARIO: TBCDField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoOPI_QUANTIDADE: TBCDField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoOPI_TOTAL_CUSTO: TBCDField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoPRD_PRECO_CUSTO: TBCDField;
    fdqryRel_Prod_Ordem_ProducaoPRD_PRECO_CUSTO: TBCDField;
    fdqryRel_Prod_Ordem_Prod_AnaliticoOPI_PROD_CUSTO: TBCDField;
    fdqryRel_Prod_Ordem_ProducaoOPI_PROD_CUSTO: TBCDField;
    fdqryTB_ORDEM_PRODUCAO_CONF: TFDQuery;
    dsTB_ORDEM_PRODUCAO_CONF: TDataSource;
    fdqryTB_ORDEM_PRODUCAO_CONFOPC_EMPRESA: TIntegerField;
    fdqryTB_ORDEM_PRODUCAO_CONFOPC_FINALIZAR: TStringField;
    procedure rdprtOrdemProducaoNewPage(Sender: TObject; Pagina: Integer);
  private
    { Private declarations }
  public
    { Public declarations }
    var
      Linha: Integer;
  end;

var
  DMOrdemProducao: TDMOrdemProducao;
  Linha: Integer;
implementation


uses UDMBase, UClassGlobal;

{$R *.dfm}

procedure TDMOrdemProducao.rdprtOrdemProducaoNewPage(Sender: TObject;
  Pagina: Integer);
begin
{
123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456
         10        20        30        40        50        60        70        80         90
|---------------------------------------------------------------------------------------------|
|                                 RAZAO SOCIAL DA EMPRESA                                     |
|ORDEM PRODUCAO                                                              99/99/9999 99:99 |
|---------------------------------------------------------------------------------------------|
|ORD.PROD  PROD/SERV DESCRICAO                      UN    TIPO        QTD     RESPONSAVEL     |
|---------------------------------------------------------------------------------------------|
|00000001    8071389 ACHOCOLATADO DANETE            UN  PROD.ACABADO 0000003  NOME RESPONSAVE |
|---------------------------------------------------------------------------------------------|
|       CODIGO  SERV/MAT.PRIMA                                        UN     QTDE             |
|       -----------------------------------------------------------------------------         |
|       000000  XXXXXXXXXXXXXXXXXXXXXXXXXXX                           CX  00.000,000          |
|       000000  XXXXXXXXXXXXXXXXXXXXXXXXXXX                           CX  00.000,000          |
|OBSERVAÇAO: OBSERVACAO                                                                       |
|                                                                                             |
|                                                                                             |
|---------------------------------------------------------------------------------------------|

                            _________________________________________
                                    ASSINATURA RESPONSAVEL                      }

  rdprtOrdemProducao.Impf(2, Round(48 - (Length(TGlobal.GetInstance.EmpFantasia)/2)), TGlobal.GetInstance.EmpFantasia, [normal, negrito]);
  rdprtOrdemProducao.Impf(3, 2, 'ORDEM DE PRODUCAO', [negrito]);
  rdprtOrdemProducao.Imp(3, 78, FormatDateTime('DD/MM/YYYY HH:MM', getNow));
  rdprtOrdemProducao.LinhaH(4, 01, 96, 0, false); //Imprime linha separando
  rdprtOrdemProducao.Impf(5, 2, 'ORD.PROD  PROD/SERV DESCRICAO                       UN    TIPO      QUANTID. RESPONSAVEL', [negrito]);
  rdprtOrdemProducao.LinhaH(6, 01, 96, 0, false); //Imprime linha separando
  Linha := 7;
end;

end.
