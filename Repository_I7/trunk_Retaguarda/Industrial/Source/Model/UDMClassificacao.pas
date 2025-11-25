unit UDMClassificacao;

interface

uses
  System.SysUtils, System.Classes, UDMBase, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMClassificacao = class(TDataModule)
    fdtrnsClassificacao: TFDTransaction;
    fdqryTB_CLASSIFICACAO: TFDQuery;
    dsTB_CLASSIFICACAO: TDataSource;
    fdqryTB_CLASSIFICACAOCLA_ID: TIntegerField;
    fdqryTB_CLASSIFICACAOCLA_EMPRESA: TIntegerField;
    fdqryTB_CLASSIFICACAOCLA_DESCRICAO: TStringField;
    fdqryPESQUISA_CLASSIFICACAO: TFDQuery;
    fdqryPESQUISA_CLASSIFICACAOCLA_ID: TIntegerField;
    fdqryPESQUISA_CLASSIFICACAOCLA_DESCRICAO: TStringField;
    dsLISTA_CLASSIFICACAO: TDataSource;
    fdqryLISTA_CLASSIFICACAO: TFDQuery;
    fdqryLISTA_CLASSIFICACAOCLA_ID: TIntegerField;
    fdqryLISTA_CLASSIFICACAOCLA_EMPRESA: TIntegerField;
    fdqryLISTA_CLASSIFICACAOCLA_DESCRICAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMClassificacao: TDMClassificacao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
