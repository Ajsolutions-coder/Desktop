unit UDMSequencial;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMSequencial = class(TDataModule)
    fdtrnsSequencial: TFDTransaction;
    fdqryLISTA_SEQUENCIAL: TFDQuery;
    fdqryTB_SEQUENCIAL: TFDQuery;
    dsLISTA_SEQUENCIAL: TDataSource;
    dsTB_SEQUENCIAL: TDataSource;
    fdqryLISTA_SEQUENCIALSEQ_EMPRESA: TIntegerField;
    fdqryLISTA_SEQUENCIALSEQ_TABELA: TStringField;
    fdqryLISTA_SEQUENCIALSEQ_SEQUENCIAL: TIntegerField;
    fdqryTB_SEQUENCIALSEQ_EMPRESA: TIntegerField;
    fdqryTB_SEQUENCIALSEQ_TABELA: TStringField;
    fdqryTB_SEQUENCIALSEQ_SEQUENCIAL: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMSequencial: TDMSequencial;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
