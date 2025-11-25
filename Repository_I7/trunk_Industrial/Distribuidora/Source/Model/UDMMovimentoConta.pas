unit UDMMovimentoConta;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.Client, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, frxClass, frxDBSet;

type
  TDMMovimentoConta = class(TDataModule)
    fdtrnsMovimentoConta: TFDTransaction;
    fdqryTB_MOVIMENTO_CONTA: TFDQuery;
    fdqryTB_MOVIMENTO_CONTAMOV_EMPRESA: TIntegerField;
    fdqryTB_MOVIMENTO_CONTAMOV_ID: TIntegerField;
    fdqryTB_MOVIMENTO_CONTAMOV_DT_EMISSAO: TDateField;
    fdqryTB_MOVIMENTO_CONTAMOV_VALOR: TBCDField;
    fdqryTB_MOVIMENTO_CONTAMOV_COMPENSADO: TStringField;
    fdqryTB_MOVIMENTO_CONTAMOV_DT_COMPENSADO: TDateField;
    fdqryTB_MOVIMENTO_CONTAMOV_DT_AGENDADO: TDateField;
    fdqryTB_MOVIMENTO_CONTAMOV_USUARIO: TIntegerField;
    fdqryTB_MOVIMENTO_CONTAMOV_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_MOVIMENTO_CONTAMOV_HISTORICO: TStringField;
    fdqryTB_MOVIMENTO_CONTAMOV_STATUS: TStringField;
    fdqryTB_MOVIMENTO_CONTAMOV_OBSERVACAO: TBlobField;
    fdqryTB_MOVIMENTO_CONTAMOV_ORIGEM: TStringField;
    fdqryTB_MOVIMENTO_CONTAMOV_ID_ORIGEM: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTA: TFDQuery;
    fdqryLISTA_MOVIMENTO_CONTAMOV_EMPRESA: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_ID: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_DT_EMISSAO: TDateField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_VALOR: TBCDField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_COMPENSADO: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_DT_COMPENSADO: TDateField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_DT_AGENDADO: TDateField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_USUARIO: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_HISTORICO: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_OBSERVACAO: TBlobField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_STATUS: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAUSU_NOME: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_ORIGEM: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_ID_ORIGEM: TIntegerField;
    dsTB_MOVIMENTO_CONTA: TDataSource;
    dsLISTA_MOVIMENTO_CONTA: TDataSource;
    fdqryLISTA_MOVIMENTO_CONTAMOV_CONTA_DEBITO: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAMOV_CONTA_CREDITO: TIntegerField;
    fdqryLISTA_MOVIMENTO_CONTAPLC_CODIGO_DB: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAPLC_DESCRICAO_DB: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAPLC_CODIGO_CR: TStringField;
    fdqryLISTA_MOVIMENTO_CONTAPLC_DESCRICAO_CR: TStringField;
    fdqryTB_MOVIMENTO_CONTAMOV_CONTA_DEBITO: TIntegerField;
    fdqryTB_MOVIMENTO_CONTAMOV_CONTA_CREDITO: TIntegerField;
    fdqryEXTRATO_CONTA: TFDQuery;
    fdqryEXTRATO_CONTAMOV_EMPRESA: TIntegerField;
    fdqryEXTRATO_CONTAMOV_ID: TIntegerField;
    fdqryEXTRATO_CONTAMOV_DT_EMISSAO: TDateField;
    fdqryEXTRATO_CONTAMOV_DT_COMPENSADO: TDateField;
    fdqryEXTRATO_CONTACONTRA_PARTIDA: TIntegerField;
    fdqryEXTRATO_CONTADESCRICAO_CONTRA_PARTIDA: TStringField;
    fdqryEXTRATO_CONTAMOV_HISTORICO: TStringField;
    fdqryEXTRATO_CONTAVALOR_DEBITO: TBCDField;
    fdqryEXTRATO_CONTAVALOR_CREDITO: TBCDField;
    fdqryEXTRATO_CONTAMOV_CONTA_DEBITO: TIntegerField;
    fdqryEXTRATO_CONTAMOV_CONTA_CREDITO: TIntegerField;
    fdqryEXTRATO_CONTAPLC_DESCRICAO: TStringField;
    fdqryEXTRATO_CONTAPLC_DESCRICAO_1: TStringField;
    fdqryEXTRATO_CONTAMOV_VALOR: TBCDField;
    fdqryEXTRATO_CONTAMOV_COMPENSADO: TStringField;
    fdqryEXTRATO_CONTAMOV_USUARIO: TIntegerField;
    fdqryEXTRATO_CONTAMOV_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryEXTRATO_CONTAMOV_ORIGEM: TStringField;
    fdqryEXTRATO_CONTAMOV_ID_ORIGEM: TIntegerField;
    fdqryEXTRATO_CONTAUSU_NOME: TStringField;
    dsEXTRATO_CONTA: TDataSource;
    fdqryEXTRATO_CONTASALDO: TBCDField;
    frxEXTRATO_CONTAS: TfrxReport;
    frxdbdtstEXTRATO_CONTA: TfrxDBDataset;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMMovimentoConta: TDMMovimentoConta;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
