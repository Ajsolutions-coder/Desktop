unit UDMDRE;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMDRE = class(TDataModule)
    fdtrnsDRE: TFDTransaction;
    fdqryTB_DRE: TFDQuery;
    dsTB_DRE: TDataSource;
    dsLISTA_DRE: TDataSource;
    fdqryTB_DREDRE_EMPRESA: TIntegerField;
    fdqryTB_DREDRE_ID: TIntegerField;
    fdqryTB_DREDRE_STATUS: TStringField;
    fdqryTB_DREDRE_DESCRICAO: TStringField;
    fdqryTB_DREDRE_DT_INICIAL: TDateField;
    fdqryTB_DREDRE_DT_FINAL: TDateField;
    fdqryTB_DREDRE_VALOR_RECEITA: TBCDField;
    fdqryTB_DREDRE_VALOR_DESPESA: TBCDField;
    fdqryTB_DREDRE_RESULTADO: TBCDField;
    fdqryTB_DREDRE_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_DREDRE_USUARIO: TIntegerField;
    fdqryTB_DREDRE_DT_EMISSAO: TDateField;
    fdqryLISTA_DRE: TFDQuery;
    fdqryLISTA_DREDRE_EMPRESA: TIntegerField;
    fdqryLISTA_DREDRE_ID: TIntegerField;
    fdqryLISTA_DREDRE_STATUS: TStringField;
    fdqryLISTA_DREDRE_DESCRICAO: TStringField;
    fdqryLISTA_DREDRE_DT_INICIAL: TDateField;
    fdqryLISTA_DREDRE_DT_FINAL: TDateField;
    fdqryLISTA_DREDRE_VALOR_RECEITA: TBCDField;
    fdqryLISTA_DREDRE_VALOR_DESPESA: TBCDField;
    fdqryLISTA_DREDRE_RESULTADO: TBCDField;
    fdqryLISTA_DREDRE_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_DREDRE_USUARIO: TIntegerField;
    fdqryLISTA_DREDRE_DT_EMISSAO: TDateField;
    fdqryLISTA_DRE_CONTAS: TFDQuery;
    dsLISTA_DRE_CONTAS: TDataSource;
    fdqryLISTA_DRE_CONTASPLC_CODIGO: TStringField;
    fdqryLISTA_DRE_CONTASPLC_DESCRICAO: TStringField;
    fdqryLISTA_DRE_CONTASDREC_SALDO_PERIODO: TBCDField;
    fdqryLISTA_DRE_CONTASDREC_SALDO_TOTAL: TBCDField;
    fdqryLISTA_DRE_CONTASDREC_CONTA: TIntegerField;
    fdqryLISTA_DRE_CONTASPLC_TIPO_CONTA: TStringField;
    fdqryLISTA_DRE_CONTASPLC_PAI: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMDRE: TDMDRE;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
