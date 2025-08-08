unit UDMEtiqueta;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, ACBrBase, ACBrETQ, frxClass,
  frxDBSet;

type
  TDMEtiqueta = class(TDataModule)
    fdtrnsEtiqueta: TFDTransaction;
    fdqryLISTA_ETIQUETA: TFDQuery;
    dsLISTA_ETIQUETA: TDataSource;
    fdqryLISTA_ETIQUETAETIQ_EMPRESA: TIntegerField;
    fdqryLISTA_ETIQUETAETIQ_ID: TIntegerField;
    fdqryLISTA_ETIQUETAETIQ_PRODUTO: TIntegerField;
    fdqryLISTA_ETIQUETAETIQ_COSTUREIRO: TIntegerField;
    fdqryLISTA_ETIQUETAETIQ_QUANTIDADE: TIntegerField;
    fdqryLISTA_ETIQUETAETIQ_PONTOS: TCurrencyField;
    fdqryLISTA_ETIQUETAPRD_DESCRICAO: TStringField;
    fdqryLISTA_ETIQUETACOST_NOME: TStringField;
    fdqryTB_ETIQUETA: TFDQuery;
    dsTB_ETIQUETA: TDataSource;
    fdqryTB_ETIQUETAETIQ_EMPRESA: TIntegerField;
    fdqryTB_ETIQUETAETIQ_ID: TIntegerField;
    fdqryTB_ETIQUETAETIQ_PRODUTO: TIntegerField;
    fdqryTB_ETIQUETAETIQ_COSTUREIRO: TIntegerField;
    fdqryTB_ETIQUETAETIQ_QUANTIDADE: TIntegerField;
    fdqryTB_ETIQUETAETIQ_PONTOS: TCurrencyField;
    ACBrETQ: TACBrETQ;
    fdqryLISTA_ETIQUETAETIQ_EMISSAO: TDateField;
    fdqryTB_ETIQUETAETIQ_EMISSAO: TDateField;
    fdqryLISTA_ETIQUETAETIQ_IMPRESSAO: TStringField;
    frxDBEtiquetas: TfrxDBDataset;
    fdqryRel_Etiquetas: TFDQuery;
    dsRel_Etiquetas: TDataSource;
    fdqryRel_EtiquetasETIQ_EMPRESA: TIntegerField;
    fdqryRel_EtiquetasETIQ_ID: TIntegerField;
    fdqryRel_EtiquetasETIQ_PRODUTO: TIntegerField;
    fdqryRel_EtiquetasETIQ_COSTUREIRO: TIntegerField;
    fdqryRel_EtiquetasETIQ_QUANTIDADE: TIntegerField;
    fdqryRel_EtiquetasETIQ_PONTOS: TCurrencyField;
    fdqryRel_EtiquetasETIQ_EMISSAO: TDateField;
    fdqryRel_EtiquetasETIQ_IMPRESSAO: TStringField;
    frxEtiquetas: TfrxReport;
    fdqryRel_EtiquetasCOST_NOME: TStringField;
    fdqryRel_EtiquetasPRD_DESCRICAO: TStringField;
    fdqryLISTA_ETIQUETAETIQ_QTDE_RECEPCIONADA: TIntegerField;
    fdqryTB_ETIQUETAETIQ_QTDE_RECEPCIONADA: TIntegerField;
    fdqryRel_EtiquetasETIQ_QTDE_RECEPCIONADA: TIntegerField;
    frxGrafico_Etiqueta: TfrxReport;
    fdqryGrafico_Etiqueta: TFDQuery;
    dsGrafico_Etiqueta: TDataSource;
    frxDBGraficoEtiqueta: TfrxDBDataset;
    fdqryGrafico_EtiquetaETIQ_COSTUREIRO: TStringField;
    fdqryGrafico_EtiquetaETIQ_PONTOS: TBCDField;
    frxReport1: TfrxReport;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMEtiqueta: TDMEtiqueta;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
