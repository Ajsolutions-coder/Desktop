unit UDMAcertoEstoque;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, frxClass, frxDBSet, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet;

type
  TDMAcertoEstoque = class(TDataModule)
    fdtrnsAcertoEstoque: TFDTransaction;
    fdqryLISTA_ACERTO_ESTOQUE: TFDQuery;
    fdqryTB_ACERTO_ESTOQUE: TFDQuery;
    dsLISTA_ACERTO_ESTOQUE: TDataSource;
    dsTB_ACERTO_ESTOQUE: TDataSource;
    fdqryLISTA_ACERTO_ESTOQUEACE_EMPRESA: TIntegerField;
    fdqryLISTA_ACERTO_ESTOQUEACE_ID: TIntegerField;
    fdqryLISTA_ACERTO_ESTOQUEACE_PRODUTO: TIntegerField;
    fdqryLISTA_ACERTO_ESTOQUEACE_ESTOQUE_NOVO: TBCDField;
    fdqryLISTA_ACERTO_ESTOQUEACE_ESTOQUE_ANTIGO: TBCDField;
    fdqryLISTA_ACERTO_ESTOQUEACE_DT_EMISSAO: TDateField;
    fdqryLISTA_ACERTO_ESTOQUEACE_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_ACERTO_ESTOQUEACE_USUARIO: TIntegerField;
    fdqryLISTA_ACERTO_ESTOQUEACE_GRADE: TIntegerField;
    fdqryLISTA_ACERTO_ESTOQUEPRD_DESCRICAO: TStringField;
    fdqryLISTA_ACERTO_ESTOQUEGRA_DESCRICAO: TStringField;
    fdqryTB_ACERTO_ESTOQUEACE_EMPRESA: TIntegerField;
    fdqryTB_ACERTO_ESTOQUEACE_ID: TIntegerField;
    fdqryTB_ACERTO_ESTOQUEACE_PRODUTO: TIntegerField;
    fdqryTB_ACERTO_ESTOQUEACE_ESTOQUE_NOVO: TBCDField;
    fdqryTB_ACERTO_ESTOQUEACE_ESTOQUE_ANTIGO: TBCDField;
    fdqryTB_ACERTO_ESTOQUEACE_DT_EMISSAO: TDateField;
    fdqryTB_ACERTO_ESTOQUEACE_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_ACERTO_ESTOQUEACE_USUARIO: TIntegerField;
    fdqryTB_ACERTO_ESTOQUEACE_GRADE: TIntegerField;
    fdqryLISTA_ACERTO_ESTOQUEACE_STATUS: TStringField;
    fdqryTB_ACERTO_ESTOQUEACE_STATUS: TStringField;
    fdqryLISTA_ACERTO_ESTOQUEACE_HISTORICO: TStringField;
    fdqryTB_ACERTO_ESTOQUEACE_HISTORICO: TStringField;
    fdqryREL_ACERTO_ESTOQUE: TFDQuery;
    frxdbdtstREL_ACERTO_ESTOQUE: TfrxDBDataset;
    frxrprtREL_ACERTO_ESTOQUE: TfrxReport;
    fdqryREL_ACERTO_ESTOQUEACE_EMPRESA: TIntegerField;
    fdqryREL_ACERTO_ESTOQUEACE_ID: TIntegerField;
    fdqryREL_ACERTO_ESTOQUEACE_STATUS: TStringField;
    fdqryREL_ACERTO_ESTOQUEACE_PRODUTO: TIntegerField;
    fdqryREL_ACERTO_ESTOQUEACE_ESTOQUE_NOVO: TBCDField;
    fdqryREL_ACERTO_ESTOQUEACE_ESTOQUE_ANTIGO: TBCDField;
    fdqryREL_ACERTO_ESTOQUEACE_DT_EMISSAO: TDateField;
    sqltmstmpfldREL_ACERTO_ESTOQUEACE_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryREL_ACERTO_ESTOQUEACE_USUARIO: TIntegerField;
    fdqryREL_ACERTO_ESTOQUEACE_HISTORICO: TStringField;
    fdqryREL_ACERTO_ESTOQUEPRD_DESCRICAO: TStringField;
    fdqryREL_ACERTO_ESTOQUEUSU_NOME: TStringField;
    fdqryTB_ACERTO_ESTOQUEACE_TIPO_ESTOQUE: TStringField;
    fdqryLISTA_ACERTO_ESTOQUEACE_TIPO_ESTOQUE: TStringField;
    fdqryTB_ACERTO_ESTOQUEACE_SETOR_MOVIMENTO: TIntegerField;
    fdqryTB_ACERTO_ESTOQUEACE_REFERENCIA: TStringField;
    fdqryREL_ACERTO_ESTOQUEPRD_UN_VENDA: TStringField;
    fdqryTB_ACERTO_ESTOQUEACE_PRECO_VENDA_NOVO: TBCDField;
    fdqryTB_ACERTO_ESTOQUEACE_PRECO_VENDA_ANTIGO: TBCDField;
    fdqryLISTA_ACERTO_ESTOQUEACE_PRECO_VENDA_ANTIGO: TBCDField;
    fdqryLISTA_ACERTO_ESTOQUEACE_PRECO_VENDA_NOVO: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMAcertoEstoque: TDMAcertoEstoque;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
