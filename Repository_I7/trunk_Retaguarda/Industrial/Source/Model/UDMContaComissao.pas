unit UDMContaComissao;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, frxClass, frxDBSet,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMContaComissao = class(TDataModule)
    fdtrnsContaComissao: TFDTransaction;
    fdqryTB_CONTA_COMISSAO: TFDQuery;
    fdqryLISTA_CONTA_COMISSAO: TFDQuery;
    dsTB_CONTA_COMISSAO: TDataSource;
    dsLISTA_CONTA_COMISSAO: TDataSource;
    fdqryTB_CONTA_COMISSAOCTC_EMPRESA: TIntegerField;
    fdqryTB_CONTA_COMISSAOCTC_ID: TIntegerField;
    fdqryTB_CONTA_COMISSAOCTC_CAIXA: TIntegerField;
    fdqryTB_CONTA_COMISSAOCTC_DEBITO_CREDITO: TStringField;
    fdqryTB_CONTA_COMISSAOCTC_DT_EMISSAO: TDateField;
    fdqryTB_CONTA_COMISSAOCTC_VALOR: TBCDField;
    fdqryTB_CONTA_COMISSAOCTC_COMPENSADO: TStringField;
    fdqryTB_CONTA_COMISSAOCTC_DT_COMPENSADO: TDateField;
    fdqryTB_CONTA_COMISSAOCTC_DT_AGENDADO: TDateField;
    fdqryTB_CONTA_COMISSAOCTC_USUARIO: TIntegerField;
    fdqryTB_CONTA_COMISSAOCTC_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_CONTA_COMISSAOCTC_HISTORICO: TStringField;
    fdqryTB_CONTA_COMISSAOCTC_OBSERVACAO: TBlobField;
    fdqryTB_CONTA_COMISSAOCTC_STATUS: TStringField;
    fdqryTB_CONTA_COMISSAOCTC_PLANO_CONTA: TIntegerField;
    fdqryTB_CONTA_COMISSAOCTC_ORIGEM: TStringField;
    fdqryTB_CONTA_COMISSAOCTC_ID_ORIGEM: TIntegerField;
    fdqryTB_CONTA_COMISSAOCTC_CLIENTE: TIntegerField;
    fdqryTB_CONTA_COMISSAOCTC_FORNECEDOR: TIntegerField;
    fdqryTB_CONTA_COMISSAOCTC_ESPECIE_MOEDA: TStringField;
    fdqryTB_CONTA_COMISSAOCTC_FECHAMENTO: TIntegerField;
    fdqryTB_CONTA_COMISSAOCTC_CONTA_CAIXA: TIntegerField;
    fdqryTB_CONTA_COMISSAOCTC_VENDEDOR: TIntegerField;
    fdqryLISTA_CONTA_COMISSAOCTC_ID: TIntegerField;
    fdqryLISTA_CONTA_COMISSAOCTC_VENDEDOR: TIntegerField;
    fdqryLISTA_CONTA_COMISSAOCTC_DEBITO_CREDITO: TStringField;
    fdqryLISTA_CONTA_COMISSAOCTC_DT_EMISSAO: TDateField;
    fdqryLISTA_CONTA_COMISSAOMOV_VALOR: TBCDField;
    fdqryLISTA_CONTA_COMISSAOCTC_COMPENSADO: TStringField;
    fdqryLISTA_CONTA_COMISSAOCTC_DT_COMPENSADO: TDateField;
    fdqryLISTA_CONTA_COMISSAOCTC_DT_AGENDADO: TDateField;
    fdqryLISTA_CONTA_COMISSAOCTC_HISTORICO: TStringField;
    fdqryLISTA_CONTA_COMISSAOCTC_STATUS: TStringField;
    fdqryLISTA_CONTA_COMISSAOVDR_FANTASIA_APELIDO: TStringField;
    fdqryLISTA_CONTA_COMISSAOUSU_NOME: TStringField;
    fdqryREL_HISTORICO: TFDQuery;
    frxdbREL_HISTORICO: TfrxDBDataset;
    frxREL_HISTORICO: TfrxReport;
    fdqryREL_HISTORICOCTC_EMPRESA: TIntegerField;
    fdqryREL_HISTORICOCTC_ID: TIntegerField;
    fdqryREL_HISTORICOCTC_VENDEDOR: TIntegerField;
    fdqryREL_HISTORICOCTC_DT_EMISSAO: TDateField;
    fdqryREL_HISTORICOMOV_VALOR: TBCDField;
    fdqryREL_HISTORICOCTC_COMPENSADO: TStringField;
    fdqryREL_HISTORICOCTC_FECHAMENTO: TIntegerField;
    fdqryREL_HISTORICOCTC_DT_COMPENSADO: TDateField;
    fdqryREL_HISTORICOCTC_DT_AGENDADO: TDateField;
    fdqryREL_HISTORICOCTC_USUARIO: TIntegerField;
    fdqryREL_HISTORICOCTC_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryREL_HISTORICOCTC_HISTORICO: TStringField;
    fdqryREL_HISTORICOCTC_OBSERVACAO: TBlobField;
    fdqryREL_HISTORICOCTC_STATUS: TStringField;
    fdqryREL_HISTORICOCTC_PLANO_CONTA: TIntegerField;
    fdqryREL_HISTORICOCTC_ESPECIE_MOEDA: TStringField;
    fdqryREL_HISTORICOCTC_ORIGEM: TStringField;
    fdqryREL_HISTORICOCTC_ID_ORIGEM: TIntegerField;
    fdqryREL_HISTORICOUSU_NOME: TStringField;
    fdqryREL_HISTORICOVDR_FANTASIA_APELIDO: TStringField;
    fdqryREL_HISTORICOCTC_DEBITO_CREDITO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMContaComissao: TDMContaComissao;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
