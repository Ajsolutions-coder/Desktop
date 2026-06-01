unit UDMSituacao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMSituacao = class(TDataModule)
    fdtrnsSituacao: TFDTransaction;
    fdqryTB_SITUACAO: TFDQuery;
    dsTB_SITUACAO: TDataSource;
    fdqryTB_SITUACAOSIT_ID: TIntegerField;
    fdqryTB_SITUACAOSIT_EMPRESA: TIntegerField;
    fdqryTB_SITUACAOSIT_DESCRICAO: TStringField;
    fdqryTB_SITUACAOSIT_STATUS: TStringField;
    fdqryTB_SITUACAOSIT_COR: TStringField;
    fdqryTB_SITUACAOSIT_OBSERVACAO: TBlobField;
    fdqryTB_SITUACAOSIT_ARQUIVO_IMP: TStringField;
    fdqryPESQUISA_SITUACAO: TFDQuery;
    fdqryPESQUISA_SITUACAOSIT_ID: TIntegerField;
    fdqryPESQUISA_SITUACAOSIT_EMPRESA: TIntegerField;
    fdqryPESQUISA_SITUACAOSIT_DESCRICAO: TStringField;
    fdqryPESQUISA_SITUACAOSIT_STATUS: TStringField;
    fdqryPESQUISA_SITUACAOSIT_COR: TStringField;
    fdqryPESQUISA_SITUACAOSIT_OBSERVACAO: TBlobField;
    fdqryPESQUISA_SITUACAOSIT_ARQUIVO_IMP: TStringField;
    dsPESQUISA_SITUACAO: TDataSource;
    fdqryLISTA_SITUACAO: TFDQuery;
    fdqryLISTA_SITUACAOSIT_ID: TIntegerField;
    fdqryLISTA_SITUACAOSIT_EMPRESA: TIntegerField;
    fdqryLISTA_SITUACAOSIT_DESCRICAO: TStringField;
    fdqryLISTA_SITUACAOSIT_STATUS: TStringField;
    fdqryLISTA_SITUACAOSIT_COR: TStringField;
    fdqryLISTA_SITUACAOSIT_OBSERVACAO: TBlobField;
    fdqryLISTA_SITUACAOSIT_ARQUIVO_IMP: TStringField;
    dsLISTA_SITUACAO: TDataSource;
    fdqryLISTA_SITUACAONOME: TStringField;
    fdqryPESQUISA_SITUACAONOME: TStringField;
    fdqryTB_SITUACAOSIT_WHATSUP: TStringField;
    fdqryLISTA_SITUACAOSIT_WHATSUP: TStringField;
    fdqryTB_SITUACAOSIT_PEDIDO_COMPRA: TStringField;
    fdqryLISTA_SITUACAOSIT_PEDIDO_COMPRA: TStringField;
    fdqryPESQUISA_SITUACAOSIT_PEDIDO_COMPRA: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMSituacao: TDMSituacao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
