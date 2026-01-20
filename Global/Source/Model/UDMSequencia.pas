unit UDMSequencia;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMSequencia = class(TDataModule)
    fdtrnsSeq: TFDTransaction;
    fdqryLISTA_SEQ: TFDQuery;
    fdqryLISTA_SEQSEQ_EMPRESA: TIntegerField;
    fdqryLISTA_SEQSEQ_TABELA: TStringField;
    fdqryLISTA_SEQSEQ_SEQUENCIAL: TIntegerField;
    fdqryLISTA_SEQEMP_FANTASIA: TStringField;
    dsLISTA_SEQ: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMSequencia: TDMSequencia;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
