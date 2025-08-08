unit UDMNotaFiscalInutilizada;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Comp.Client,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet;

type
  TDMNotaFiscalinutilizada = class(TDataModule)
    fdtrnsctnNotaInutizada: TFDTransaction;
    fdqryLISTA_NOTA_FISCAL_NFE_INUT: TFDQuery;
    fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_EMPRESA: TIntegerField;
    fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_ID: TIntegerField;
    fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_MODELO: TStringField;
    fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_SERIE: TIntegerField;
    fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_NR_INICIAL: TIntegerField;
    fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_NR_FINAL: TIntegerField;
    fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_DT_INUTILIZACAO: TDateField;
    fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_JUSTIFICATIVA: TStringField;
    fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_USUARIO: TIntegerField;
    dsLISTA_NOTA_FISCAL_NFE_INUT: TDataSource;
    fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_ANO: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMNotaFiscalinutilizada: TDMNotaFiscalinutilizada;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
