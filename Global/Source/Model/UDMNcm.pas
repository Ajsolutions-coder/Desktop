unit UDMNcm;

interface

uses
  System.Classes, FireDAC.Comp.Client,
  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, ACBrBase, ACBrSocket,
  ACBrIBPTax, FireDAC.Phys.Intf, FireDAC.DApt.Intf;

type
  TDMNCM = class(TDataModule)
    dsLISTA_NCM: TDataSource;
    dsTB_NCM: TDataSource;
    dsPESQUISA_NCM: TDataSource;
    fdtrnsNCM: TFDTransaction;
    fdqryLISTA_NCM: TFDQuery;
    fdqryTB_NCM: TFDQuery;
    fdqryPESQUISA_NCM: TFDQuery;
    fdqryLISTA_NCMNCM_CODIGO: TStringField;
    fdqryLISTA_NCMNCM_DESCRICAO: TStringField;
    fdqryLISTA_NCMNCM_TIPO: TStringField;
    fdqryLISTA_NCMNCM_ALIQ_NAC: TBCDField;
    fdqryLISTA_NCMNCM_ALIQ_IMP: TBCDField;
    fdqryTB_NCMNCM_CODIGO: TStringField;
    fdqryTB_NCMNCM_DESCRICAO: TStringField;
    fdqryTB_NCMNCM_TIPO: TStringField;
    fdqryTB_NCMNCM_ALIQ_NAC: TBCDField;
    fdqryTB_NCMNCM_ALIQ_IMP: TBCDField;
    fdqryPESQUISA_NCMNCM_CODIGO: TStringField;
    fdqryPESQUISA_NCMNCM_DESCRICAO: TStringField;
    fdqryTB_NCMNCM_GENERO: TStringField;
    AcBrIBPT: TACBrIBPTax;
    fdqryTB_NCMNCM_ALIQ_EST: TBCDField;
    fdqryTB_NCMNCM_ALIQ_MUN: TBCDField;
    fdqryLISTA_NCMNCM_ALIQ_EST: TBCDField;
    fdqryLISTA_NCMNCM_ALIQ_MUN: TBCDField;
    fdqryLISTA_NCMNCM_STATUS: TStringField;
    fdqryTB_NCMNCM_STATUS: TStringField;
    fdqryLISTA_NCM_USADOS: TFDQuery;
    dsLISTA_NCM_USADOS: TDataSource;
    fdqryLISTA_NCM_USADOSPRD_QTDE: TIntegerField;
    fdqryLISTA_NCM_USADOSPRD_NCM: TStringField;
    fdqryLISTA_NCM_USADOSNCM_STATUS: TStringField;
    fdqryLISTA_NCM_USADOSNCM_DESCRICAO: TStringField;
    fdqryLISTA_PRODUTO: TFDQuery;
    fdqryLISTA_PRODUTOPRD_EMPRESA: TIntegerField;
    fdqryLISTA_PRODUTOPRD_STATUS: TStringField;
    fdqryLISTA_PRODUTOPRD_ID: TIntegerField;
    fdqryLISTA_PRODUTOPRD_CODIGO: TStringField;
    fdqryLISTA_PRODUTOPRD_COD_BARRAS: TStringField;
    fdqryLISTA_PRODUTOPRD_DESCRICAO: TStringField;
    fdqryLISTA_PRODUTOPRD_GRUPO: TIntegerField;
    fdqryLISTA_PRODUTOPRD_SUBGRUPO: TIntegerField;
    fdqryLISTA_PRODUTOPRD_MARCA: TIntegerField;
    fdqryLISTA_PRODUTOPRD_UN_VENDA: TStringField;
    fdqryLISTA_PRODUTOPRD_FOTO: TStringField;
    fdqryLISTA_PRODUTOPRD_LUCRO: TBCDField;
    fdqryLISTA_PRODUTOPRD_NCM: TStringField;
    fdqryLISTA_PRODUTOPRD_LIGACAO: TIntegerField;
    fdqryLISTA_PRODUTOPRD_PESO_LIQUIDO: TBCDField;
    fdqryLISTA_PRODUTOPRD_PESO_BRUTO: TBCDField;
    fdqryLISTA_PRODUTOPRD_CONTROLA_ESTOQUE: TStringField;
    fdqryLISTA_PRODUTOPRD_ESTOQUE_MINIMO: TIntegerField;
    fdqryLISTA_PRODUTOPRD_TIPO_PRODUTO: TStringField;
    fdqryLISTA_PRODUTOPGRU_DESCRICAO: TStringField;
    fdqryLISTA_PRODUTOPMAR_DESCRICAO: TStringField;
    fdqryLISTA_PRODUTOPRD_SELECIONADO: TStringField;
    fdqryLISTA_PRODUTOPRD_PRECO_CUSTO_LIQ: TFMTBCDField;
    fdqryLISTA_PRODUTOPRD_PRECO_CUSTO: TFMTBCDField;
    fdqryLISTA_PRODUTOPRD_PRECO_VENDA: TFMTBCDField;
    fdqryLISTA_PRODUTOPRD_SISTEMA: TStringField;
    fdqryLISTA_PRODUTOPRD_SETOR: TIntegerField;
    fdqryLISTA_PRODUTOPSGR_DESCRICAO: TStringField;
    dsLISTA_PRODUTO: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMNCM: TDMNCM;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;



{$R *.dfm}

end.
