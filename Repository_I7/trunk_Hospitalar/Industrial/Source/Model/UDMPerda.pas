unit UDMPerda;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, frxClass, frxDBSet;

type
  TDMPerda = class(TDataModule)
    fdtrnsPerda: TFDTransaction;
    fdqryLISTA_PERDA: TFDQuery;
    fdqryTB_PERDA: TFDQuery;
    dsLISTA_PERDA: TDataSource;
    dsTB_PERDA: TDataSource;
    fdqryLISTA_PERDAPRD_EMPRESA: TIntegerField;
    fdqryLISTA_PERDAPRD_ID: TIntegerField;
    fdqryLISTA_PERDAPRD_PRODUTO: TIntegerField;
    fdqryLISTA_PERDAPRD_DT_EMISSAO: TDateField;
    fdqryLISTA_PERDAPRD_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_PERDAPRD_TIPO: TStringField;
    fdqryLISTA_PERDAPRD_STATUS: TStringField;
    fdqryLISTA_PERDAPRD_QUANTIDADE: TBCDField;
    fdqryLISTA_PERDAPRD_USUARIO: TIntegerField;
    fdqryLISTA_PERDAPRD_OBSERVACAO: TBlobField;
    fdqryLISTA_PERDAPRD_DESCRICAO: TStringField;
    fdqryTB_PERDAPRD_EMPRESA: TIntegerField;
    fdqryTB_PERDAPRD_ID: TIntegerField;
    fdqryTB_PERDAPRD_PRODUTO: TIntegerField;
    fdqryTB_PERDAPRD_DT_EMISSAO: TDateField;
    fdqryTB_PERDAPRD_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_PERDAPRD_TIPO: TStringField;
    fdqryTB_PERDAPRD_STATUS: TStringField;
    fdqryTB_PERDAPRD_QUANTIDADE: TBCDField;
    fdqryTB_PERDAPRD_USUARIO: TIntegerField;
    fdqryTB_PERDAPRD_OBSERVACAO: TBlobField;
    fdqryRELATORIO_PERDA: TFDQuery;
    frxdbdtstPERDA: TfrxDBDataset;
    frxrprtPERDA: TfrxReport;
    fdqryRELATORIO_PERDAPRD_EMPRESA: TIntegerField;
    fdqryRELATORIO_PERDAPRD_ID: TIntegerField;
    fdqryRELATORIO_PERDAPRD_PRODUTO: TIntegerField;
    fdqryRELATORIO_PERDAPRD_DT_EMISSAO: TDateField;
    fdqryRELATORIO_PERDAPRD_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryRELATORIO_PERDAPRD_QUANTIDADE: TBCDField;
    fdqryRELATORIO_PERDAPRD_USUARIO: TIntegerField;
    fdqryRELATORIO_PERDAPRD_OBSERVACAO: TBlobField;
    fdqryRELATORIO_PERDAPRD_DESCRICAO: TStringField;
    fdqryRELATORIO_PERDAUSU_NOME: TStringField;
    fdqryRELATORIO_PERDAPRD_TIPO: TStringField;
    fdqryRELATORIO_PERDAPRD_STATUS: TStringField;
    fdqryTB_PERDAPRD_VALOR_UNITARIO: TBCDField;
    fdqryTB_PERDAPRD_VALOR_TOTAL: TBCDField;
    fdqryLISTA_PERDAPRD_VALOR_UNITARIO: TBCDField;
    fdqryLISTA_PERDAPRD_VALOR_TOTAL: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMPerda: TDMPerda;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
