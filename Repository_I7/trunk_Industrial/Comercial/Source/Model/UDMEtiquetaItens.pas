unit UDMEtiquetaItens;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMEtiquetasItens = class(TDataModule)
    fdtrnsETIQUETASITENS: TFDTransaction;
    fdqryLISTA_ETIQUETAS_ITENS: TFDQuery;
    fdqryTB_ETIQUETA_ITENS: TFDQuery;
    dsLISTA_ETIQUETAS_ITENS: TDataSource;
    dsTB_ETIQUETA_ITENS: TDataSource;
    fdqryTB_ETIQUETA_ITENSCOST_NOME: TStringField;
    fdqryTB_ETIQUETA_ITENSPRD_DESCRICAO: TStringField;
    fdqryTB_ETIQUETA_ITENSETQTI_EMPRESA: TIntegerField;
    fdqryTB_ETIQUETA_ITENSETQTI_ID: TIntegerField;
    fdqryTB_ETIQUETA_ITENSETQTI_BARRAS: TStringField;
    fdqryTB_ETIQUETA_ITENSETQTI_RECOLHIDA: TStringField;
    fdqryTB_ETIQUETA_ITENSETQTI_SEQUENCIA: TIntegerField;
    fdqryTB_ETIQUETA_ITENSETIQ_QUANTIDADE: TIntegerField;
    fdqryTB_ETIQUETA_ITENSETIQ_PONTOS: TCurrencyField;
    fdqryLISTA_ETIQUETAS_ITENSETQTI_ID: TIntegerField;
    fdqryLISTA_ETIQUETAS_ITENSETQTI_ETIQUETA: TIntegerField;
    fdqryLISTA_ETIQUETAS_ITENSETQTI_BARRAS: TStringField;
    fdqryLISTA_ETIQUETAS_ITENSETQTI_RECOLHIDA: TStringField;
    fdqryLISTA_ETIQUETAS_ITENSETQTI_SEQUENCIA: TIntegerField;
    fdqryLISTA_ETIQUETAS_ITENSETIQ_PONTOS: TCurrencyField;
    fdqryLISTA_ETIQUETAS_ITENSETIQ_QUANTIDADE: TIntegerField;
    fdqryLISTA_ETIQUETAS_ITENSCOST_NOME: TStringField;
    fdqryLISTA_ETIQUETAS_ITENSPRD_DESCRICAO: TStringField;
    fdqryLISTA_ETIQUETAS_ITENSETQTI_SELECIONADO: TStringField;
    fdqryTB_ETIQUETA_ITENSETQTI_SELECIONADO: TStringField;

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMEtiquetasItens: TDMEtiquetasItens;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
