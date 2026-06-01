unit UDMCupomExpresso;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMCupomExpresso = class(TDataModule)
    fdmtbLISTA_CUPOM_EXPRESSO: TFDMemTable;
    fdqryLISTA_CUPOM_EXPRESSOCE_PRODUTO: TIntegerField;
    fdqryLISTA_CUPOM_EXPRESSOCE_UNIDADE: TStringField;
    fdqryLISTA_CUPOM_EXPRESSOCE_QUANTIDADE: TFMTBCDField;
    fdqryLISTA_CUPOM_EXPRESSOCE_DESCRICAO: TStringField;
    dsLISTA_CUPOM_EXPRESSO: TDataSource;
    fdqryLISTA_CUPOM_EXPRESSOCE_VALOR_UNITARIO: TCurrencyField;
    fdqryLISTA_CUPOM_EXPRESSOCE_VALOR_TOTAL: TCurrencyField;
    dsLISTA_FORMA_PGTO: TDataSource;
    fdqryLISTA_FORMA_PGTO: TFDQuery;
    fdqryLISTA_FORMA_PGTOFPG_EMPRESA: TIntegerField;
    fdqryLISTA_FORMA_PGTOFPG_ID: TIntegerField;
    fdqryLISTA_FORMA_PGTOFPG_DESCRICAO: TStringField;
    fdqryLISTA_FORMA_PGTOFPG_NR_PARCELAS: TIntegerField;
    fdqryLISTA_FORMA_PGTOFPG_ENTRADA: TStringField;
    fdqryLISTA_FORMA_PGTOFPG_STATUS: TStringField;
    fdqryLISTA_FORMA_PGTOFPG_APLICAR_DESPESA: TStringField;
    fdqryLISTA_FORMA_PGTOFPG_VALOR_DESPESA: TBCDField;
    fdqryLISTA_FORMA_PGTOFPG_VALOR_PEDIDO_DESPESA: TBCDField;
    fdqryLISTA_FORMA_PGTOFPG_DESCRICAO_RESUMIDA: TStringField;
    fdqryLISTA_FORMA_PGTOFPG_ESPECIE_MOEDA: TStringField;
    fdqryLISTA_FORMA_PGTOFPG_NOTA_FISCAL: TStringField;
    fdqryLISTA_FORMA_PGTOFPG_FORMA_PAGTO_NFE: TStringField;
    fdqryLISTA_FORMA_PGTOFPG_PLANO_CONTAS: TIntegerField;
    fdqryLISTA_FORMA_PGTOFPG_EMITIR_FINALIZAR: TStringField;
    fdqryLISTA_FORMA_PGTOFPG_PERMITIR_TROCO: TStringField;
    fdqryLISTA_FORMA_PGTOFPG_IMAGEM: TBlobField;
    fdqryORCAMENTO_ITEM: TFDQuery;
    fdqryLISTA_CUPOM_EXPRESSOCE_ORIGEM: TStringField;
    fdqryORCAMENTO_ITEMORCI_SEQUENCIAL: TIntegerField;
    fdqryORCAMENTO_ITEMORCI_PRODUTO: TIntegerField;
    fdqryORCAMENTO_ITEMORCI_UNIDADE: TStringField;
    fdqryORCAMENTO_ITEMORCI_QUANTIDADE: TFMTBCDField;
    fdqryORCAMENTO_ITEMORCI_VALOR_UNITARIO: TBCDField;
    fdqryORCAMENTO_ITEMORCI_VALOR_TOTAL: TBCDField;
    fdqryORCAMENTO_ITEMPRD_DESCRICAO: TStringField;
    fdqryORCAMENTO_ITEMESTOQUE_NF: TBCDField;
    fdqryLISTA_CUPOM_EXPRESSOCE_SEQUENCIAL: TIntegerField;
    fdqryLISTA_CUPOM_EXPRESSOCE_PRECO_PRODUTO: TCurrencyField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCupomExpresso: TDMCupomExpresso;

implementation

uses
  UDMBase, UDMNotaFiscalEmitida;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
