unit UDMGondola;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.Client, frxClass, frxExportPDF, frxDBSet,
  ACBrETQ, FireDAC.Phys.Intf, FireDAC.DApt.Intf, ACBrBase, FireDAC.Comp.DataSet;

type
  TDMGondola = class(TDataModule)
    fdtrnsGondola: TFDTransaction;
    fdqryLISTA_GONDOLA: TFDQuery;
    fdqryTB_GONDOLA: TFDQuery;
    dsLISTA_GONDOLA: TDataSource;
    dsTB_GONDOLA: TDataSource;
    fdqryLISTA_GONDOLAGDL_EMPRESA: TIntegerField;
    fdqryLISTA_GONDOLAGDL_PRODUTO: TIntegerField;
    fdqryLISTA_GONDOLAGDL_QUANTIDADE: TIntegerField;
    fdqryLISTA_GONDOLAGDL_SELECIONADO: TStringField;
    fdqryLISTA_GONDOLAGDL_USUARIO: TIntegerField;
    fdqryLISTA_GONDOLAPRD_DESCRICAO: TStringField;
    fdqryLISTA_GONDOLAUSU_NOME: TStringField;
    fdqryTB_GONDOLAGDL_EMPRESA: TIntegerField;
    fdqryTB_GONDOLAGDL_PRODUTO: TIntegerField;
    fdqryTB_GONDOLAGDL_QUANTIDADE: TIntegerField;
    fdqryTB_GONDOLAGDL_SELECIONADO: TStringField;
    fdqryTB_GONDOLAGDL_USUARIO: TIntegerField;
    fdqryREL_GONDOLA: TFDQuery;
    fdqryREL_GONDOLAPRD_CODIGO: TStringField;
    fdqryREL_GONDOLAPRD_QTDE_CAIXA: TBCDField;
    fdqryREL_GONDOLAPRD_APLICA_DESCONTO: TStringField;
    fdqryREL_GONDOLAPRD_DESCRICAO: TStringField;
    fdqryREL_GONDOLAGDL_PRODUTO: TIntegerField;
    fdqryREL_GONDOLAGDL_QUANTIDADE: TIntegerField;
    fdqryREL_GONDOLAGDL_SELECIONADO: TStringField;
    frxdbdtstGONDOLA: TfrxDBDataset;
    fdqryREL_GONDOLAPRD_PRECO_EMBALAGEM: TStringField;
    fdqryREL_GONDOLAPRD_PRECO_VENDA: TStringField;
    fdqryREL_GONDOLAPRD_PRECO_VISTA: TStringField;
    frxrprtGONDOLA_A4: TfrxReport;
    fdqryREL_GONDOLAPRD_CAIXA_MASTER: TBCDField;
    fdqryEtiqueta_Gondola: TFDQuery;
    fdqryEtiqueta_GondolaGDL_EMPRESA: TIntegerField;
    fdqryEtiqueta_GondolaGDL_PRODUTO: TIntegerField;
    fdqryEtiqueta_GondolaGDL_QUANTIDADE: TIntegerField;
    fdqryEtiqueta_GondolaGDL_SELECIONADO: TStringField;
    fdqryEtiqueta_GondolaPRD_COD_BARRAS: TStringField;
    fdqryEtiqueta_GondolaPRD_DESCRICAO: TStringField;
    fdqryEtiqueta_GondolaPRD_PRECO_VENDA: TBCDField;
    fdqryEtiqueta_GondolaPRD_UN_VENDA: TStringField;
    fdqryEtiqueta_GondolaPRD_BALANCA_CODIGO: TIntegerField;
    fdqryTB_GONDOLAGDL_DESCRICAO: TStringField;
    fdqryREL_GONDOLAGDL_DESCRICAO: TStringField;
    fdqryLISTA_GONDOLAGDL_DESCRICAO: TStringField;
    fdqryEtiqueta_GondolaGDL_DESCRICAO: TStringField;
    frxDBdtsGONDOLA_ZEBRA: TfrxDBDataset;
    frxrptGONDOLA_ZEBRA: TfrxReport;
    frxrptGONDOLA_ZEBRA_3COL: TfrxReport;
    fdqryTB_GONDOLAGDL_ID: TIntegerField;
    fdqryTB_GONDOLAGDL_VALOR: TBCDField;
    fdqryTB_GONDOLAGDL_UN: TStringField;
    fdqryTB_GONDOLAGDL_CODIGO_BARRAS: TStringField;
    fdqryLISTA_GONDOLAGDL_ID: TIntegerField;
    fdqryLISTA_GONDOLAGDL_VALOR: TBCDField;
    fdqryLISTA_GONDOLAGDL_UN: TStringField;
    fdqryLISTA_GONDOLAGDL_CODIGO_BARRAS: TStringField;
    fdqryEtiqueta_GondolaGDL_USUARIO: TIntegerField;
    fdmmtGONDOLA_ZEBRA: TFDMemTable;
    fdmmtGONDOLA_ZEBRAPRD_CODIGO: TIntegerField;
    fdmmtGONDOLA_ZEBRAPRD_DESCRICAO: TStringField;
    fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS: TStringField;
    fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA: TCurrencyField;
    fdmmtGONDOLA_ZEBRAPRD_UN_VENDA: TStringField;
    fdmmtGONDOLA_ZEBRAPRD_DESCRICAO2: TStringField;
    fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS2: TStringField;
    fdmmtGONDOLA_ZEBRAPRD_DESCRICAO3: TStringField;
    fdmmtGONDOLA_ZEBRAPRD_COD_BARRAS3: TStringField;
    frxGONDOLA_ZEBRA_76X30: TfrxReport;
    fdmmtGONDOLA_ZEBRAPRD_CODIGO2: TIntegerField;
    fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA2: TCurrencyField;
    fdmmtGONDOLA_ZEBRAPRD_UN_VENDA2: TStringField;
    fdmmtGONDOLA_ZEBRAPRD_CODIGO3: TIntegerField;
    fdmmtGONDOLA_ZEBRAPRD_PRECO_VENDA3: TCurrencyField;
    fdmmtGONDOLA_ZEBRAPRD_UN_VENDA3: TStringField;
    frxGONDOLA_ZEBRA_3COL_PRECO: TfrxReport;
    frxGONDOLA_A4_7COL: TfrxReport;
    frxGONDOLA_A4_3COL_LOGO: TfrxReport;
    fdqryLISTA_DADOS_EMPRESA: TFDQuery;
    fdqryLISTA_DADOS_EMPRESAEMP_ID: TIntegerField;
    fdqryLISTA_DADOS_EMPRESAEMP_TELEFONE: TStringField;
    fdqryLISTA_DADOS_EMPRESAEMP_CELULAR: TStringField;
    fdqryLISTA_DADOS_EMPRESAEMPN_GERAL_LOGO: TStringField;
    frxdbdtstLISTA_DADOS_EMPRESA: TfrxDBDataset;
    fdqryGONDOLA_PROMOCAO: TFDQuery;
    fdqryGONDOLA_PROMOCAOPRDM_EMPRESA: TIntegerField;
    fdqryGONDOLA_PROMOCAOPRDM_PRODUTO: TIntegerField;
    fdqryGONDOLA_PROMOCAOPRDM_SEQUENCIA: TSmallintField;
    fdqryGONDOLA_PROMOCAOPRDM_QTDE_INI: TBCDField;
    fdqryGONDOLA_PROMOCAOPRDM_QTDE_FIM: TBCDField;
    fdqryGONDOLA_PROMOCAOPRDM_VALOR_PROM: TBCDField;
    frxGONDOLA_A4_2COL_ETQ_PRECO: TfrxReport;
    fdqryEtiqueta_GondolaPRD_REFERENCIA: TStringField;
    fdmmtGONDOLA_ZEBRAPRD_REFERENCIA: TStringField;
    fdqryTB_GONDOLAGDL_DT_VALIDADE: TDateField;
    frxGONDOLA_ZEBRA_MOD2: TfrxReport;
    frxGONDOLA_DescriBarrasMaior: TfrxReport;
    frxGONDOLA_DescriBarrasMenor: TfrxReport;
    frxrprtGONDOLA_A4_MOD1: TfrxReport;
    frxTABELA_NUTRICIONAL: TfrxReport;
    fdmmtGONDOLA_ZEBRAPRD_INGREDIENTES: TStringField;
    fdmmtGONDOLA_ZEBRAPRD_VALIDADE: TStringField;
    fdqryPRODUTO_COMPOSICAO: TFDQuery;
    fdqryPRODUTO_COMPOSICAOPRDC_EMPRESA: TIntegerField;
    fdqryPRODUTO_COMPOSICAOPRDC_PRODUTO: TIntegerField;
    fdqryPRODUTO_COMPOSICAOPRDC_MATERIA_PRIMA: TIntegerField;
    fdqryPRODUTO_COMPOSICAOPRDC_QUANTIDADE: TBCDField;
    fdqryPRODUTO_COMPOSICAOPRDC_DT_INICIO: TDateField;
    fdqryPRODUTO_COMPOSICAOPRDC_UNIDADE: TStringField;
    fdqryPRODUTO_COMPOSICAOPRDC_TIPO_PRODUTO: TStringField;
    fdqryPRODUTO_COMPOSICAOPRDC_PORCENTAGEM: TBCDField;
    fdqryPRODUTO_COMPOSICAOPRD_DESCRICAO: TStringField;
    fdqryPRODUTO_COMPOSICAOPRD_UN_VENDA: TStringField;
    fdqryPRODUTO_COMPOSICAOPRD_PRECO_VENDA: TBCDField;
    fdqryPRODUTO_COMPOSICAOPRD_PRECO_CUSTO: TBCDField;
    fdqryPRODUTO_COMPOSICAOVALOR_TOTAL: TFMTBCDField;
    fdqryPRODUTO_COMPOSICAOVALOR_TOTAL_CUSTO: TFMTBCDField;
    frxrptGONDOLA_ZEBRA_2COL50x30: TfrxReport;
    frxA4_Cod_Empresa_Barras_Preço: TfrxReport;
    ACBrETQ: TACBrETQ;
    fdmmtTAB_NUTRICIONAL: TFDMemTable;
    fdqryTAB_NUTRICIONALPRD_CODIGO: TIntegerField;
    fdqryTAB_NUTRICIONALPRD_DESCRICAO: TStringField;
    fdqryTAB_NUTRICIONALPRD_COD_BARRAS: TStringField;
    fdqryTAB_NUTRICIONALPRD_PRECO_VENDA: TCurrencyField;
    fdqryTAB_NUTRICIONALPRD_UN_VENDA: TStringField;
    fdqryTAB_NUTRICIONALPRD_REFERENCIA: TStringField;
    fdqryTAB_NUTRICIONALPRD_INGREDIENTES: TStringField;
    fdqryTAB_NUTRICIONALPRD_VALIDADE: TStringField;
    fdqryTAB_NUTRICIONALPRD_GELADEIRA: TIntegerField;
    fdqryTAB_NUTRICIONALPRD_CONGELADOR: TIntegerField;
    fdqryTAB_NUTRICIONALPRD_PORCAO: TIntegerField;
    fdqryTAB_NUTRICIONALPRD_UN_PORCAO: TStringField;
    frxdbTAB_NUTRICIONAL: TfrxDBDataset;
    fdqryEtiqueta_GondolaPRD_GELADEIRA: TIntegerField;
    fdqryEtiqueta_GondolaPRD_CONGELADOR: TIntegerField;
    fdqryEtiqueta_GondolaPRDN_PORCAO_QTDE: TIntegerField;
    fdqryEtiqueta_GondolaPRDN_PORCAO_UN: TStringField;
    fdqryEtiqueta_GondolaPRDN_VALOR_ENERGETICO: TIntegerField;
    fdqryEtiqueta_GondolaPRDN_CARBOIDRATO: TBCDField;
    fdqryEtiqueta_GondolaPRDN_PROTEINA: TBCDField;
    fdqryEtiqueta_GondolaPRDN_GORDURA_TOTAL: TBCDField;
    fdqryEtiqueta_GondolaPRDN_GORDURA_SATURADA: TBCDField;
    fdqryEtiqueta_GondolaPRDN_GORDURA_TRANS: TBCDField;
    fdqryEtiqueta_GondolaPRDN_FIBRA: TBCDField;
    fdqryEtiqueta_GondolaPRDN_SODIO: TBCDField;
    fdqryTAB_NUTRICIONALPRDN_VLR_ENERGETICO: TCurrencyField;
    fdqryTAB_NUTRICIONALPRDN_CARBOIDRATO: TCurrencyField;
    fdqryTAB_NUTRICIONALPRDN_PROTEINA: TCurrencyField;
    fdqryTAB_NUTRICIONALPRDN_GORDURA_TOTAL: TCurrencyField;
    fdqryTAB_NUTRICIONALPRDN_GORDURA_SATURADA: TCurrencyField;
    fdqryTAB_NUTRICIONALPRDN_GORDURA_TRANS: TCurrencyField;
    fdqryTAB_NUTRICIONALPRDN_FIBRA: TCurrencyField;
    fdqryTAB_NUTRICIONALPRDN_SODIO: TCurrencyField;
    frxSemiJoias2Colunas: TfrxReport;
    frxSemiJoias1Coluna: TfrxReport;
    fdqryEtiqueta_GondolaPRD_PRECO_VENDA_ATACADO: TBCDField;
    fdqryEtiqueta_GondolaPRD_PRECO_VENDA_VAREJO: TBCDField;
    frxETIQUETA_INGREDIENTE: TfrxReport;
    fdqryPRODUTO_COMPOSICAOPRDC_ORDEM: TIntegerField;
    frxSemiJoias3Colunas: TfrxReport;
    frxSemiJoias3Col5parcelas: TfrxReport;
    frxSemiJoias1Col5parcelas: TfrxReport;
    fdqryEtiqueta_GondolaPRD_PRECO_VENDA_SHOPPING: TBCDField;
    fdmmtGONDOLA_ZEBRAPRD_PRECO_SHOPPING: TCurrencyField;
    frxGONDOLA_ZEBRA_3COL_PRECO_35X24: TfrxReport;
    frxGONDOLA_ZEBRA_PR_PRO: TfrxReport;
    fdmmtGONDOLA_ZEBRAPRD_PRECO_PROMOCAO: TCurrencyField;
    fdqryEtiqueta_GondolaPRD_VALOR_PROM: TBCDField;
    fdqryEtiqueta_GondolaPRD_DT_INI_PROM: TDateField;
    fdqryEtiqueta_GondolaPRD_DT_FIM_PROM: TDateField;
    fdqryEtiqueta_GondolaGDL_TAMANHO: TIntegerField;
    fdqryEtiqueta_GondolaGDL_ALGODAO: TIntegerField;
    fdqryEtiqueta_GondolaGDL_POLIESTER: TIntegerField;
    fdqryEtiqueta_GondolaGDL_ELASTANO: TIntegerField;
    fdqryGONDOLA_ZEBRAPRD_TAMANHO: TIntegerField;
    fdqryGONDOLA_ZEBRAPRD_TAMANHO2: TIntegerField;
    fdqryGONDOLA_ZEBRAPRD_TAMANHO3: TIntegerField;
    fdqryGONDOLA_ZEBRAPRD_ALGODAO: TIntegerField;
    fdqryGONDOLA_ZEBRAPRD_ALGODAO2: TIntegerField;
    fdqryGONDOLA_ZEBRAPRD_ALGODAO3: TIntegerField;
    fdqryGONDOLA_ZEBRAPRD_POLIESTER: TIntegerField;
    fdqryGONDOLA_ZEBRAPRD_POLIESTER2: TIntegerField;
    fdqryGONDOLA_ZEBRAPRD_POLIESTER3: TIntegerField;
    fdqryGONDOLA_ZEBRAPRD_ELASTANO: TIntegerField;
    fdqryGONDOLA_ZEBRAPRD_ELASTANO2: TIntegerField;
    fdqryGONDOLA_ZEBRAPRD_ELASTANO3: TIntegerField;
    fdqryTB_GONDOLAGDL_TAMANHO: TIntegerField;
    fdqryTB_GONDOLAGDL_ALGODAO: TIntegerField;
    fdqryTB_GONDOLAGDL_POLIESTER: TIntegerField;
    fdqryTB_GONDOLAGDL_ELASTANO: TIntegerField;
    frxSemiJoias3Col5parcelasRef: TfrxReport;
    frxGONDOLA_ZEBRA_PR_PRO_A4: TfrxReport;
    fdqryEtiqueta_GondolaPRD_PESO_LIQUIDO: TBCDField;
    frxGONDOLA_ZEBRA_110X30: TfrxReport;
    fdmmtGONDOLA_ZEBRAPRD_PRECO_KG: TCurrencyField;
    frxGONDOLA_60X100: TfrxReport;
    fdqryEtiqueta_GondolaGDL_DT_VALIDADE: TDateField;
    frxrptGONDOLA_2COL38x25: TfrxReport;
    fdqryLISTA_DADOS_EMPRESAEMP_FANTASIA: TStringField;
    fdqryEtiqueta_GondolaEMP_ID: TIntegerField;
    fdqryEtiqueta_GondolaEMP_TELEFONE: TStringField;
    fdqryEtiqueta_GondolaEMP_CELULAR: TStringField;
    fdqryEtiqueta_GondolaEMP_FANTASIA: TStringField;
    fdqryEtiqueta_GondolaEMPN_GERAL_LOGO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMGondola: TDMGondola;

implementation

uses
  UDMBase;


{$R *.dfm}

end.
