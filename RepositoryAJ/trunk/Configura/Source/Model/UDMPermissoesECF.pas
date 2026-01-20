unit UDMPermissoesECF;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.Client, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, frxClass, frxDBSet;

type
  TDMPermissoesECF = class(TDataModule)
    fdtrnsPermissoesECF: TFDTransaction;
    fdqryLISTA_PERMISSOES_ECF: TFDQuery;
    dsLISTA__PERMISSOES_ECF: TDataSource;
    dsTB_PERMISSOES_ECF: TDataSource;
    fdqryTB_PERMISSOES_ECF: TFDQuery;
    fdqryLISTA_PERMISSOES_ECFPER_STATUS: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_DATA_CADASTRO: TDateField;
    fdqryLISTA_PERMISSOES_ECFPER_ABRIR_GAVETA: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_CANCELAR_ITEM: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_CANCELAR_CUPOM: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_DESCONTO_ITEM: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_DESCONTO_CUPOM: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_FECHAMENTO_CAIXA: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_LEITURA_X: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_MEMORIA_FISCAL: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_REDUCAO_Z: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_SANGRIA: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_SUPRIMENTO: TStringField;
    fdqryLISTA_PERMISSOES_ECFUSU_NOME: TStringField;
    fdqryTB_PERMISSOES_ECFPER_EMPRESA: TIntegerField;
    fdqryTB_PERMISSOES_ECFPER_ID: TIntegerField;
    fdqryTB_PERMISSOES_ECFPER_STATUS: TStringField;
    fdqryTB_PERMISSOES_ECFPER_DATA_CADASTRO: TDateField;
    fdqryTB_PERMISSOES_ECFPER_ABRIR_GAVETA: TStringField;
    fdqryTB_PERMISSOES_ECFPER_CANCELAR_ITEM: TStringField;
    fdqryTB_PERMISSOES_ECFPER_CANCELAR_CUPOM: TStringField;
    fdqryTB_PERMISSOES_ECFPER_DESCONTO_ITEM: TStringField;
    fdqryTB_PERMISSOES_ECFPER_DESCONTO_CUPOM: TStringField;
    fdqryTB_PERMISSOES_ECFPER_FECHAMENTO_CAIXA: TStringField;
    fdqryTB_PERMISSOES_ECFPER_LEITURA_X: TStringField;
    fdqryTB_PERMISSOES_ECFPER_MEMORIA_FISCAL: TStringField;
    fdqryTB_PERMISSOES_ECFPER_REDUCAO_Z: TStringField;
    fdqryTB_PERMISSOES_ECFPER_SANGRIA: TStringField;
    fdqryTB_PERMISSOES_ECFPER_SUPRIMENTO: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_ID: TIntegerField;
    fdqryTB_PERMISSOES_ECFPER_SENHA: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_SAIR_SISTEMA: TStringField;
    fdqryTB_PERMISSOES_ECFPER_SAIR_SISTEMA: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_LIBERAR_VENDA: TStringField;
    fdqryTB_PERMISSOES_ECFPER_LIBERAR_VENDA: TStringField;
    fdqryCARTAO_SENHA: TFDQuery;
    frxdbdtstCARTAO_SENHA: TfrxDBDataset;
    frxrprtCARTAO_SENHA: TfrxReport;
    fdqryCARTAO_SENHAUSU_NOME: TStringField;
    fdqryCARTAO_SENHAPER_SENHA: TStringField;
    fdqryTB_PERMISSOES_ECFPER_LIBERAR_LIMITE: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_LIBERAR_LIMITE: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_FILTRAR_VENDA: TStringField;
    fdqryLISTA_PERMISSOES_ECFPER_ALTERAR_PRECO: TStringField;
    fdqryTB_PERMISSOES_ECFPER_ALTERAR_PRECO: TStringField;
    fdqryTB_PERMISSOES_ECFPER_FILTRAR_VENDA: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMPermissoesECF: TDMPermissoesECF;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
