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
    dsLISTA_NOTA_FISCAL_NUMERO: TDataSource;
    fdqryLISTA_NOTA_FISCAL_NUMERO: TFDQuery;
    fdqryLISTA_NOTA_FISCAL_NUMERONFN_EMPRESA: TIntegerField;
    fdqryLISTA_NOTA_FISCAL_NUMERONFN_NOTA_FISCAL: TIntegerField;
    fdqryLISTA_NOTA_FISCAL_NUMERONFN_MODELO: TStringField;
    fdqryLISTA_NOTA_FISCAL_NUMERONFN_SERIE: TIntegerField;
    fdqryLISTA_NOTA_FISCAL_NUMERONFN_NUMERO: TIntegerField;
    fdqryLISTA_NOTA_FISCAL_NUMERONFN_AMBIENTE: TIntegerField;
    fdqryLISTA_CONHEC_TRANSP_NUM: TFDQuery;
    fdqryLISTA_CONHEC_TRANSP_NUMCTN_EMPRESA: TIntegerField;
    fdqryLISTA_CONHEC_TRANSP_NUMCTN_MODELO: TStringField;
    fdqryLISTA_CONHEC_TRANSP_NUMCTN_SERIE: TIntegerField;
    fdqryLISTA_CONHEC_TRANSP_NUMCTN_NUMERO: TIntegerField;
    fdqryLISTA_CONHEC_TRANSP_NUMCTN_AMBIENTE: TIntegerField;
    fdqryLISTA_CONHEC_TRANSP_NUMCTN_NOTA_FISCAL: TIntegerField;
    dsLISTA_CONHEC_TRANSP_NUM: TDataSource;
    fdqryLISTA_MANIFESTO_ELETRONICO_NUM: TFDQuery;
    fdqryLISTA_MANIFESTO_ELETRONICO_NUMMEN_EMPRESA: TIntegerField;
    fdqryLISTA_MANIFESTO_ELETRONICO_NUMMEN_MANIFESTO: TIntegerField;
    fdqryLISTA_MANIFESTO_ELETRONICO_NUMMEN_MODELO: TStringField;
    fdqryLISTA_MANIFESTO_ELETRONICO_NUMMEN_SERIE: TIntegerField;
    fdqryLISTA_MANIFESTO_ELETRONICO_NUMMEN_NUMERO: TIntegerField;
    fdqryLISTA_MANIFESTO_ELETRONICO_NUMMEN_AMBIENTE: TIntegerField;
    dsLISTA_MANIFESTO_ELETRONICO_NUM: TDataSource;
    dsLISTA_NOTA_SERVICO_NUM: TDataSource;
    fdqryLISTA_NOTA_SERVICO_NUM: TFDQuery;
    fdqryLISTA_NOTA_SERVICO_NUMNSN_EMPRESA: TIntegerField;
    fdqryLISTA_NOTA_SERVICO_NUMNSN_NOTA_SERVICO: TIntegerField;
    fdqryLISTA_NOTA_SERVICO_NUMNSN_NUMERO: TIntegerField;
    fdqryLISTA_NOTA_SERVICO_NUMNSN_AMBIENTE: TIntegerField;
    fdqryLISTA_NOTA_SERVICO_NUMNSN_SERIE: TStringField;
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
