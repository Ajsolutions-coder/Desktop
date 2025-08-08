unit UDMTransfEstoque;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, frxClass, frxDBSet;

type
  TDMTransfEstoque = class(TDataModule)
    fdtrnsTransfEstoque: TFDTransaction;
    fdqryLISTA_TRANSF_ESTOQUE: TFDQuery;
    fdqryTB_TRANSF_ESTOQUE: TFDQuery;
    fdqryLISTA_TRANSF_ESTOQUE_ITEM: TFDQuery;
    fdqryTB_TRANSF_ESTOQUE_ITEM: TFDQuery;
    dsLISTA_TRANSF_ESTOQUE: TDataSource;
    dsTB_TRANSF_ESTOQUE: TDataSource;
    dsLISTA_TRANSF_ESTOQUE_ITEM: TDataSource;
    dsTB_TRANSF_ESTOQUE_ITEM: TDataSource;
    fdqryLISTA_TRANSF_ESTOQUETRE_EMPRESA: TIntegerField;
    fdqryLISTA_TRANSF_ESTOQUETRE_ID: TIntegerField;
    fdqryLISTA_TRANSF_ESTOQUETRE_DT_EMISSAO: TDateField;
    fdqryLISTA_TRANSF_ESTOQUETRE_USUARIO: TIntegerField;
    fdqryLISTA_TRANSF_ESTOQUETRE_STATUS: TStringField;
    fdqryLISTA_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA: TIntegerField;
    fdqryLISTA_TRANSF_ESTOQUEEMP_FANTASIA: TStringField;
    fdqryTB_TRANSF_ESTOQUETRE_EMPRESA: TIntegerField;
    fdqryTB_TRANSF_ESTOQUETRE_ID: TIntegerField;
    fdqryTB_TRANSF_ESTOQUETRE_DT_EMISSAO: TDateField;
    fdqryTB_TRANSF_ESTOQUETRE_USUARIO: TIntegerField;
    fdqryTB_TRANSF_ESTOQUETRE_STATUS: TStringField;
    fdqryTB_TRANSF_ESTOQUETRE_EMPRESA_DESTINADA: TIntegerField;
    fdqryTB_TRANSF_ESTOQUETRE_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_TRANSF_ESTOQUETRE_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_EMPRESA: TIntegerField;
    fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_TRANSF_ESTOQUE: TIntegerField;
    fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_SEQUENCIA: TIntegerField;
    fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_PRODUTO: TIntegerField;
    fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_QUANTIDADE: TBCDField;
    fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_EMPRESA_DESTINADA: TIntegerField;
    fdqryLISTA_TRANSF_ESTOQUE_ITEMTREI_PRODUTO_DETINADO: TIntegerField;
    fdqryLISTA_TRANSF_ESTOQUE_ITEMPRD_DESCRICAO: TStringField;
    fdqryLISTA_TRANSF_ESTOQUE_ITEMPRD_DESCRICAO_DEST: TStringField;
    fdqryTB_TRANSF_ESTOQUE_ITEMTREI_EMPRESA: TIntegerField;
    fdqryTB_TRANSF_ESTOQUE_ITEMTREI_TRANSF_ESTOQUE: TIntegerField;
    fdqryTB_TRANSF_ESTOQUE_ITEMTREI_SEQUENCIA: TIntegerField;
    fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO: TIntegerField;
    fdqryTB_TRANSF_ESTOQUE_ITEMTREI_QUANTIDADE: TBCDField;
    fdqryTB_TRANSF_ESTOQUE_ITEMTREI_EMPRESA_DESTINADA: TIntegerField;
    fdqryTB_TRANSF_ESTOQUE_ITEMTREI_PRODUTO_DETINADO: TIntegerField;
    fdqryPESQUISA_PRODUTO_ESTOQUE: TFDQuery;
    fdqryPESQUISA_PRODUTO_ESTOQUEPRD_ID: TIntegerField;
    fdqry5: TStringField;
    fdqryPESQUISA_PRODUTO_ESTOQUEPRD_DESCRICAO: TStringField;
    fdqry6: TStringField;
    fdqry7: TBCDField;
    dsPESQUISA_PRODUTO_ESTOQUE: TDataSource;
    fdqryPESQUISA_PRODUTO_ESTOQUEPRD_TIPO_PRODUTO: TStringField;
    fdqryLISTA_TRANSF_ESTOQUEUSU_NOME: TStringField;
    fdqryREL_TRANS: TFDQuery;
    frxdbREL_TRANS: TfrxDBDataset;
    fdqryREL_TRANSTRE_ID: TIntegerField;
    fdqryREL_TRANSTRE_DT_EMISSAO: TDateField;
    fdqryREL_TRANSTRE_STATUS: TStringField;
    fdqryREL_TRANSTRE_EMPRESA_DESTINADA: TIntegerField;
    fdqryREL_TRANSTREI_EMPRESA: TIntegerField;
    fdqryREL_TRANSTREI_TRANSF_ESTOQUE: TIntegerField;
    fdqryREL_TRANSTREI_SEQUENCIA: TIntegerField;
    fdqryREL_TRANSTREI_PRODUTO: TIntegerField;
    fdqryREL_TRANSTREI_QUANTIDADE: TBCDField;
    fdqryREL_TRANSTREI_EMPRESA_DESTINADA: TIntegerField;
    fdqryREL_TRANSTREI_PRODUTO_DETINADO: TIntegerField;
    fdqryREL_TRANSPRD_DESCRICAO: TStringField;
    fdqryREL_TRANSPRD_DESCRICAO_DEST: TStringField;
    fdqryREL_TRANSPRD_PRECO_CUSTO: TBCDField;
    fdqryREL_TRANSPRD_UN_VENDA: TStringField;
    frxREL_TRANS: TfrxReport;
    fdqryREL_TRANSEMP_FANTASIA: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMTransfEstoque: TDMTransfEstoque;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
