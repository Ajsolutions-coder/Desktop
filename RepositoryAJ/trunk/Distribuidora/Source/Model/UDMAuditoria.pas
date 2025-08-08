unit UDMAuditoria;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, Vcl.Controls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Stan.Async, FireDAC.DApt, Vcl.ImgList,
  FireDAC.Comp.DataSet, System.ImageList, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  frxClass, frxDBSet;

type
  TDMAuditoria = class(TDataModule)
    fdtrnsAuditoria: TFDTransaction;
    fdqryLISTA_AUDITORIA: TFDQuery;
    dsLISTA_AUDITORIA: TDataSource;
    fdqryLISTA_AUDITORIAAUD_EMPRESA: TIntegerField;
    fdqryLISTA_AUDITORIAAUD_TABELA: TStringField;
    fdqryLISTA_AUDITORIAAUD_ID_REGISTRO: TStringField;
    fdqryLISTA_AUDITORIAAUD_SEQUENCIA: TIntegerField;
    fdqryLISTA_AUDITORIAAUD_TABELA_DESC: TStringField;
    fdqryLISTA_AUDITORIAAUD_ACAO: TStringField;
    fdqryLISTA_AUDITORIAAUD_DT_ACAO: TDateField;
    fdqryLISTA_AUDITORIAAUD_USUARIO: TIntegerField;
    fdqryLISTA_AUDITORIAAUD_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_AUDITORIAUSU_NOME: TStringField;
    fdqryLISTA_AUDITORIAAUD_DESC_REGISTRO: TStringField;
    fdqryAUDITORIA_TABELAS: TFDQuery;
    dsAUDITORIA_TABELAS: TDataSource;
    fdqryAUDITORIA_TABELASAUD_TABELA: TStringField;
    fdqryAUDITORIA_TABELASAUD_TABELA_DESC: TStringField;
    fdqryAUDITORIA_REGISTRO: TFDQuery;
    dsAUDITORIA_REGISTRO: TDataSource;
    fdqryAUDITORIA_REGISTROAUD_EMPRESA: TIntegerField;
    fdqryAUDITORIA_REGISTROAUD_TABELA: TStringField;
    fdqryAUDITORIA_REGISTROAUD_ID_REGISTRO: TStringField;
    fdqryAUDITORIA_REGISTROAUD_SEQUENCIA: TIntegerField;
    fdqryAUDITORIA_REGISTROAUD_TABELA_DESC: TStringField;
    fdqryAUDITORIA_REGISTROAUD_ACAO: TStringField;
    fdqryAUDITORIA_REGISTROAUD_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryAUDITORIA_REGISTROAUD_DT_ACAO: TDateField;
    fdqryAUDITORIA_REGISTROAUD_USUARIO: TIntegerField;
    fdqryAUDITORIA_REGISTROAUD_DESC_REGISTRO: TStringField;
    fdqryAUDITORIA_REGISTROUSU_NOME: TStringField;
    ilAuditoria: TImageList;
    fdqryLISTA_AUDITORIA_ITEM: TFDQuery;
    dsLISTA_AUDITORIA_ITEM: TDataSource;
    fdqryLISTA_AUDITORIA_ITEMAUDI_EMPRESA: TIntegerField;
    fdqryLISTA_AUDITORIA_ITEMAUDI_TABELA: TStringField;
    fdqryLISTA_AUDITORIA_ITEMAUDI_ID_REGISTRO: TStringField;
    fdqryLISTA_AUDITORIA_ITEMAUDI_AUDITORIA: TIntegerField;
    fdqryLISTA_AUDITORIA_ITEMAUDI_CAMPO: TStringField;
    fdqryLISTA_AUDITORIA_ITEMAUDI_CAMPO_DESC: TStringField;
    fdqryLISTA_AUDITORIA_ITEMAUDI_VALOR_ANTIGO: TStringField;
    fdqryLISTA_AUDITORIA_ITEMAUDI_VALOR_NOVO: TStringField;
    fdqryAUDITORIA_REGISTRO_ITEM: TFDQuery;
    dsAUDITORIA_REGISTRO_ITEM: TDataSource;
    fdqryAUDITORIA_REGISTRO_ITEMAUDI_EMPRESA: TIntegerField;
    fdqryAUDITORIA_REGISTRO_ITEMAUDI_TABELA: TStringField;
    fdqryAUDITORIA_REGISTRO_ITEMAUDI_ID_REGISTRO: TStringField;
    fdqryAUDITORIA_REGISTRO_ITEMAUDI_AUDITORIA: TIntegerField;
    fdqryAUDITORIA_REGISTRO_ITEMAUDI_CAMPO: TStringField;
    fdqryAUDITORIA_REGISTRO_ITEMAUDI_CAMPO_DESC: TStringField;
    fdqryAUDITORIA_REGISTRO_ITEMAUDI_VALOR_ANTIGO: TStringField;
    fdqryAUDITORIA_REGISTRO_ITEMAUDI_VALOR_NOVO: TStringField;
    fdqryLISTA_AUDITORIA_ITEMAUD_TABELA_DESC: TStringField;
    fdqryLISTA_AUDITORIA_ITEMAUD_DESC_REGISTRO: TStringField;
    fdqryLISTA_AUDITORIA_ITEMAUD_ACAO: TStringField;
    fdqryLISTA_AUDITORIA_ITEMAUD_DT_ACAO: TDateField;
    fdqryLISTA_AUDITORIA_ITEMAUD_USUARIO: TIntegerField;
    fdqryLISTA_AUDITORIA_ITEMAUD_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_AUDITORIA_ITEMUSU_NOME: TStringField;
    fdqryREL_AUDI_HIST_PRECO: TFDQuery;
    frxdbREL_AUDI_HIST_PRECO: TfrxDBDataset;
    frxREL_AUDI_HIST_PRECO: TfrxReport;
    fdqryREL_VENDA_CANCEL: TFDQuery;
    frxdbREL_VENDA_CANCEL: TfrxDBDataset;
    frxRelVendaCancelada: TfrxReport;
    fdqryREL_VENDA_CANCELORC_ID: TIntegerField;
    fdqryREL_VENDA_CANCELORC_DT_EMISSAO: TDateField;
    fdqryREL_VENDA_CANCELORC_VALOR_TOTAL: TBCDField;
    fdqryREL_VENDA_CANCELORC_CLIENTE: TIntegerField;
    fdqryREL_VENDA_CANCELCLI_RSOCIAL_NOME: TStringField;
    fdqryREL_VENDA_CANCELUSU_LOGADO: TStringField;
    fdqryREL_VENDA_CANCELORC_USU_CANCELOU: TStringField;
    fdqryREL_VENDA_CANCELORC_DT_CANCELADO: TDateField;
    fdqryREL_VENDA_CANCELORC_HR_CANCELADO: TTimeField;
    fdqryREL_VENDA_CANCELORC_MOTIVO_CANCELOU: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMAuditoria: TDMAuditoria;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
