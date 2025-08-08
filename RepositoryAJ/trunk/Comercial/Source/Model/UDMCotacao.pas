unit UDMCotacao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, frxClass, frxDBSet;

type
  TDMCotacao = class(TDataModule)
    fdtrnsCotacao: TFDTransaction;
    fdqryLISTA_COTACAO: TFDQuery;
    dsLISTA_COTACAO: TDataSource;
    fdqryTB_COTACAO: TFDQuery;
    dsTB_COTACAO: TDataSource;
    fdqryLISTA_COTACAO_ITEM: TFDQuery;
    dsLISTA_COTACAO_ITEM: TDataSource;
    fdqryTB_COTACAO_ITEM: TFDQuery;
    dsTB_COTACAO_ITEM: TDataSource;
    fdqryPESQUISA_COTACAO: TFDQuery;
    fdqryPESQUISA_COTACAOPEV_STATUS: TStringField;
    fdqryPESQUISA_COTACAOPEV_ID: TIntegerField;
    fdqryPESQUISA_COTACAOPEV_DT_EMISSAO: TDateField;
    fdqryPESQUISA_COTACAOPEV_CLIENTE: TStringField;
    fdqryPESQUISA_COTACAOPEV_VALOR_TOTAL: TBCDField;
    fdqryPESQUISA_COTACAOPEV_CIDADE: TStringField;
    fdqryPESQUISA_COTACAOVDR_FANTASIA_APELIDO: TStringField;
    fdqryPESQUISA_COTACAOPEV_VOLUME: TIntegerField;
    dsPESQUISA_COTACAO: TDataSource;
    fdqryLISTA_COTACAOCOT_EMPRESA: TIntegerField;
    fdqryLISTA_COTACAOCOT_ID: TIntegerField;
    fdqryLISTA_COTACAOCOT_STATUS: TStringField;
    fdqryLISTA_COTACAOCOT_DT_ABERTURA: TDateField;
    fdqryLISTA_COTACAOCOT_HORA_ABERTURA: TTimeField;
    fdqryLISTA_COTACAOCOT_DT_FECHAMENTO: TDateField;
    fdqryLISTA_COTACAOCOT_HORA_FECHAMENTO: TTimeField;
    fdqryLISTA_COTACAOCOT_DT_LANCAMENTO: TDateField;
    fdqryLISTA_COTACAOCOT_DT_ENCERRAMENTO: TDateField;
    fdqryLISTA_COTACAOCOT_HORA_ENCERRAMENTO: TTimeField;
    fdqryTB_COTACAOCOT_EMPRESA: TIntegerField;
    fdqryTB_COTACAOCOT_ID: TIntegerField;
    fdqryTB_COTACAOCOT_STATUS: TStringField;
    fdqryTB_COTACAOCOT_DT_ABERTURA: TDateField;
    fdqryTB_COTACAOCOT_HORA_ABERTURA: TTimeField;
    fdqryTB_COTACAOCOT_DT_FECHAMENTO: TDateField;
    fdqryTB_COTACAOCOT_HORA_FECHAMENTO: TTimeField;
    fdqryTB_COTACAOCOT_DT_LANCAMENTO: TDateField;
    fdqryTB_COTACAOCOT_DT_ENCERRAMENTO: TDateField;
    fdqryTB_COTACAOCOT_HORA_ENCERRAMENTO: TTimeField;
    fdqryLISTA_COTACAO_ITEMCOTI_EMPRESA: TIntegerField;
    fdqryLISTA_COTACAO_ITEMCOTI_COTACAO: TIntegerField;
    fdqryLISTA_COTACAO_ITEMCOTI_SEQUENCIA: TIntegerField;
    fdqryLISTA_COTACAO_ITEMCOTI_PRODUTO: TIntegerField;
    fdqryLISTA_COTACAO_ITEMCOTI_UNIDADE_COMPRA: TStringField;
    fdqryLISTA_COTACAO_ITEMCOTI_QUANTIDADE: TIntegerField;
    fdqryLISTA_COTACAO_ITEMPRD_DESCRICAO: TStringField;
    fdqryTB_COTACAO_ITEMCOTI_EMPRESA: TIntegerField;
    fdqryTB_COTACAO_ITEMCOTI_COTACAO: TIntegerField;
    fdqryTB_COTACAO_ITEMCOTI_SEQUENCIA: TIntegerField;
    fdqryTB_COTACAO_ITEMCOTI_PRODUTO: TIntegerField;
    fdqryTB_COTACAO_ITEMCOTI_PRODUTO_DESCRICAO: TStringField;
    fdqryTB_COTACAO_ITEMCOTI_UNIDADE_COMPRA: TStringField;
    fdqryTB_COTACAO_ITEMCOTI_QUANTIDADE: TIntegerField;
    fdqryTB_COTACAO_ITEMPRD_DESCRICAO: TStringField;
    fdqryLISTA_COTACAOCOT_USUARIO: TIntegerField;
    fdqryLISTA_COTACAOCOT_DT_CANCELAMENTO: TDateField;
    fdqryLISTA_COTACAOCOT_HORA_CANCELAMENTO: TTimeField;
    fdqryTB_COTACAOCOT_USUARIO: TIntegerField;
    fdqryTB_COTACAOCOT_DT_CANCELAMENTO: TDateField;
    fdqryTB_COTACAOCOT_HORA_CANCELAMENTO: TTimeField;
    fdqryLISTA_COTACAO_ITEMCOTI_STATUS: TStringField;
    fdqryTB_COTACAO_ITEMCOTI_STATUS: TStringField;
    fdqryCOTACAO_FECHAMENTO: TFDQuery;
    fdqryCOTACAO_FORNECEDOR: TFDQuery;
    fdqryCOTACAO_FORNECEDORCOTL_FORNECEDOR: TIntegerField;
    fdqryCOTACAO_FORNECEDORFOR_RSOCIAL_NOME: TStringField;
    fdqryCOTACAO_FECHAMENTOCOTL_EMPRESA: TIntegerField;
    fdqryCOTACAO_FECHAMENTOCOTL_ID: TIntegerField;
    fdqryCOTACAO_FECHAMENTOCOTL_COTACAO: TIntegerField;
    fdqryCOTACAO_FECHAMENTOCOTL_FORNECEDOR: TIntegerField;
    fdqryCOTACAO_FECHAMENTOCOTL_PRODUTO: TIntegerField;
    fdqryCOTACAO_FECHAMENTOCOTL_PRODUTO_DESCRICAO: TStringField;
    fdqryCOTACAO_FECHAMENTOCOTL_PRODUTO_UNIDADE: TStringField;
    fdqryCOTACAO_FECHAMENTOCOTL_PRECO_DIGITADO: TBCDField;
    fdqryCOTACAO_FECHAMENTOCOTL_ITEM_VENCEDOR: TStringField;
    fdqryCOTACAO_FECHAMENTOCOTL_POSICAO: TIntegerField;
    fdqryCOTACAO_FECHAMENTOCOTL_QUANTIDADE: TIntegerField;
    fdqryCOTACAO_FECHAMENTOFOR_RSOCIAL_NOME: TStringField;
    fdqryCOTACAO_ITENS: TFDQuery;
    fdqryCOTACAO_ITENSCOTL_PRODUTO: TIntegerField;
    fdqryCOTACAO_ITENSCOTL_PRODUTO_DESCRICAO: TStringField;
    fdqryCOTACAO_ITENSCOTL_PRODUTO_UNIDADE: TStringField;
    fdqryCOTACAO_ITENSCOTL_QUANTIDADE: TIntegerField;
    fdqryLISTA_COTACAO_ITEMCOTI_PRODUTO_DESCRICAO: TStringField;
    fdqryREL_GANHADORES: TFDQuery;
    fdqry2: TIntegerField;
    fdqry3: TIntegerField;
    fdqry4: TIntegerField;
    fdqry5: TIntegerField;
    fdqry6: TIntegerField;
    fdqry7: TStringField;
    fdqry8: TStringField;
    fdqry9: TBCDField;
    fdqryREL_GANHADORES0: TStringField;
    fdqryREL_GANHADORES1: TIntegerField;
    fdqryREL_GANHADORES2: TIntegerField;
    fdqryREL_GANHADORES3: TStringField;
    frxdbdtstREL_GANHADORES: TfrxDBDataset;
    frxREL_GANHADORES: TfrxReport;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCotacao: TDMCotacao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
