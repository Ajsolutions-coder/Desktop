unit UDMControleGeladeira;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, frxClass, frxDBSet;

type
  TDMControleGeladeira = class(TDataModule)
    fdtrnsControleGeladeira: TFDTransaction;
    fdqryTB_CONT_GELADEIRA: TFDQuery;
    dsTB_CONT_GELADEIRA: TDataSource;
    fdqryLISTA_CONT_GELADEIRA: TFDQuery;
    dsLISTA_CONT_GELADEIRA: TDataSource;
    fdqryTB_CONT_GELADEIRA_ITEM: TFDQuery;
    dsTB_CONT_GELADEIRA_ITEM: TDataSource;
    fdqryLISTA_CONT_GELADEIRA_ITEM: TFDQuery;
    dsLISTA_CONT_GELADEIRA_ITEM: TDataSource;
    fdqryLISTA_CONT_GELADEIRAVIT_EMPRESA: TIntegerField;
    fdqryLISTA_CONT_GELADEIRAVIT_ID: TIntegerField;
    fdqryLISTA_CONT_GELADEIRAVIT_DT_EMISSAO: TDateField;
    fdqryLISTA_CONT_GELADEIRAVIT_USUARIO: TIntegerField;
    fdqryLISTA_CONT_GELADEIRAVIT_STATUS: TStringField;
    fdqryLISTA_CONT_GELADEIRAUSU_NOME: TStringField;
    fdqryTB_CONT_GELADEIRAVIT_EMPRESA: TIntegerField;
    fdqryTB_CONT_GELADEIRAVIT_ID: TIntegerField;
    fdqryTB_CONT_GELADEIRAVIT_DT_EMISSAO: TDateField;
    fdqryTB_CONT_GELADEIRAVIT_USUARIO: TIntegerField;
    fdqryTB_CONT_GELADEIRAVIT_STATUS: TStringField;
    fdqryLISTA_CONT_GELADEIRA_ITEMVITI_EMPRESA: TIntegerField;
    fdqryLISTA_CONT_GELADEIRA_ITEMVITI_VITRINE: TIntegerField;
    fdqryLISTA_CONT_GELADEIRA_ITEMVITI_SEQUENCIAL: TIntegerField;
    fdqryLISTA_CONT_GELADEIRA_ITEMVITI_PRODUTO: TIntegerField;
    fdqryLISTA_CONT_GELADEIRA_ITEMVITI_QTDE: TBCDField;
    fdqryLISTA_CONT_GELADEIRA_ITEMPRD_DESCRICAO: TStringField;
    fdqryLISTA_CONT_GELADEIRA_ITEMVITI_ORIGEM: TStringField;
    fdqryLISTA_CONT_GELADEIRA_ITEMVITI_ID_ORIGEM: TIntegerField;
    fdqryTB_CONT_GELADEIRA_ITEMVITI_EMPRESA: TIntegerField;
    fdqryTB_CONT_GELADEIRA_ITEMVITI_VITRINE: TIntegerField;
    fdqryTB_CONT_GELADEIRA_ITEMVITI_SEQUENCIAL: TIntegerField;
    fdqryTB_CONT_GELADEIRA_ITEMVITI_PRODUTO: TIntegerField;
    fdqryTB_CONT_GELADEIRA_ITEMVITI_QTDE: TBCDField;
    fdqryTB_CONT_GELADEIRA_ITEMVITI_ORIGEM: TStringField;
    fdqryTB_CONT_GELADEIRA_ITEMVITI_ID_ORIGEM: TIntegerField;
    fdqryLISTA_MOV_GELADEIRA: TFDQuery;
    dsLISTA_MOV_GELADEIRA: TDataSource;
    frxDBDtsControleGeladeira: TfrxDBDataset;
    frxREL_LISTA_GELADEIRA: TfrxReport;
    fdqryLISTA_MOV_GELADEIRAVIT_ID: TIntegerField;
    fdqryLISTA_MOV_GELADEIRAVIT_DT_EMISSAO: TDateField;
    fdqryLISTA_MOV_GELADEIRAPRD_ID: TIntegerField;
    fdqryLISTA_MOV_GELADEIRAPRD_DESCRICAO: TStringField;
    fdqryLISTA_MOV_GELADEIRAVITI_QTDE: TBCDField;
    fdqryLISTA_MOV_GELADEIRAQUANTIDADE_VENDIDA: TBCDField;
    fdqryLISTA_MOV_GELADEIRAQUANTIDADE_DISPONIVEL: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMControleGeladeira: TDMControleGeladeira;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
