unit UDMFormaPagto;

interface

uses
  System.Classes,

  Data.DB,
  FireDAC.Comp.Client, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet;

type
  TDMFormaPagto = class(TDataModule)
    fdtrnsFormaPagto: TFDTransaction;
    fdqryLISTA_FORMA_PAGTO: TFDQuery;
    fdqryTB_FORMA_PAGTO: TFDQuery;
    fdqryLISTA_FORMA_PAGTO_PARCELAS: TFDQuery;
    dsLISTA_FORMA_PAGTO: TDataSource;
    dsTB_FORMA_PAGTO: TDataSource;
    dsLISTA_FORMA_PAGTO_PARCELAS: TDataSource;
    fdqryLISTA_FORMA_PAGTOFPG_EMPRESA: TIntegerField;
    fdqryLISTA_FORMA_PAGTOFPG_ID: TIntegerField;
    fdqryLISTA_FORMA_PAGTOFPG_DESCRICAO: TStringField;
    fdqryLISTA_FORMA_PAGTOFPG_DESCRICAO_RESUMIDA: TStringField;
    fdqryLISTA_FORMA_PAGTOFPG_NR_PARCELAS: TIntegerField;
    fdqryTB_FORMA_PAGTOFPG_EMPRESA: TIntegerField;
    fdqryTB_FORMA_PAGTOFPG_ID: TIntegerField;
    fdqryTB_FORMA_PAGTOFPG_DESCRICAO: TStringField;
    fdqryTB_FORMA_PAGTOFPG_DESCRICAO_RESUMIDA: TStringField;
    fdqryTB_FORMA_PAGTOFPG_ACRES_DESC: TStringField;
    fdqryTB_FORMA_PAGTOFPG_VALOR_ACRES_DESC: TBCDField;
    fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_EMPRESA: TIntegerField;
    fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_FORMA_PAGTO: TIntegerField;
    fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_SEQUENCIA: TIntegerField;
    fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_PRAZO_DIAS: TIntegerField;
    fdqryLISTA_FORMA_PAGTOFPG_STATUS: TStringField;
    fdqryTB_FORMA_PAGTOFPG_STATUS: TStringField;
    fdqryTB_FORMA_PAGTOFPG_ENTRADA: TStringField;
    fdqryTB_FORMA_PAGTOFPG_NR_PARCELAS: TIntegerField;
    fdqryLISTA_FORMA_PAGTOFPG_ENTRADA: TStringField;
    fdqryPESQUISA_FORMA_PAGTO: TFDQuery;
    fdqryPESQUISA_FORMA_PAGTOFPG_ID: TIntegerField;
    fdqryPESQUISA_FORMA_PAGTOFPG_DESCRICAO: TStringField;
    dsPESQUISA_FORMA_PAGTO: TDataSource;
    fdqryTB_FORMA_PAGTOFPG_ESPECIE_MOEDA: TStringField;
    fdqryTB_FORMA_PAGTOFPG_TAXA_CARTAO: TBCDField;
    fdqryLISTA_FORMA_PAGTO_PARCELASFPGP_ESPECIE_MOEDA: TStringField;
    fdqryTB_FORMA_PAGTOFPG_APLICAR_ACRES_DESC: TStringField;
    fdqryTB_FORMA_PAGTOFPG_AJUSTAR: TStringField;
    fdqryTB_FORMA_PAGTOFPG_EXPORTAR: TStringField;
    fdqryLISTA_FORMA_PAGTOFPG_EXPORTAR: TStringField;
    fdqryTB_FORMA_PAGTOFPG_VALOR_MINIMO: TBCDField;
    fdqryLISTA_FORMA_PAGTOFPG_VALOR_MINIMO: TBCDField;
    fdqryTB_FORMA_PAGTOFPG_NOTA_FISCAL: TStringField;
    fdqryLISTA_FORMA_PAGTOFPG_NOTA_FISCAL: TStringField;
    fdqryTB_FORMA_PAGTOFPG_AJUSTE: TBCDField;
    fdqryTB_FORMA_PAGTOFPG_APLICAR_DESPESA: TStringField;
    fdqryTB_FORMA_PAGTOFPG_VALOR_DESPESA: TBCDField;
    fdqryTB_FORMA_PAGTOFPG_VALOR_PEDIDO_DESPESA: TBCDField;
    fdqryTB_FORMA_PAGTOFPG_FORMA_PAGTO_NFE: TStringField;
    fdqryLISTA_FORMA_PAGTOFPG_FORMA_PAGTO_NFE: TStringField;
    fdqryTB_FORMA_PAGTOFPG_USAR_NFCE: TStringField;
    fdqryTB_FORMA_PAGTOFPG_PERMITIR_TROCO: TStringField;
    fdqryLISTA_FORMA_PAGTOFPG_PERMITIR_TROCO: TStringField;
    fdqryLISTA_FORMA_PAGTOFPG_ORDEM: TIntegerField;
    fdqryTB_FORMA_PAGTOFPG_ORDEM: TIntegerField;
    fdqryLISTA_FORMA_PAGTOFPG_USAR_NFCE: TStringField;
    fdqryTB_FORMA_PAGTOFPG_IMPRIME_NO_PEDIDO: TStringField;
    fdqryTB_FORMA_PAGTOFPG_PLANO_CONTAS: TIntegerField;
    fdqryTB_FORMA_PAGTOFPG_USAR_NFE: TStringField;
    fdqryTB_FORMA_PAGTOFPG_EMITIR_FINALIZAR: TStringField;
    fdqryTB_FORMA_PAGTOFPG_BANCO: TStringField;
    fdqryTB_FORMA_PAGTOFPG_BANCO_AGENCIA: TStringField;
    fdqryTB_FORMA_PAGTOFPG_NUMERO_CONTA: TStringField;
    fdqryTB_FORMA_PAGTOFPG_INTERVALO: TIntegerField;
    fdqryPESQUISA_FORMA_PAGTOFPG_ESPECIE_MOEDA: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMFormaPagto: TDMFormaPagto;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
