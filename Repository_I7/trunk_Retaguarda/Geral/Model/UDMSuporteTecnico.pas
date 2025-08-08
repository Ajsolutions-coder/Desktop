unit UDMSuporteTecnico;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMSuporteTecnico = class(TDataModule)
    fdtrnsSuporteTecnico: TFDTransaction;
    fdqryTB_SUPORTE_TECNICO: TFDQuery;
    fdqryTB_SUPORTE_TECNICOSUP_EMPRESA: TIntegerField;
    fdqryTB_SUPORTE_TECNICOSUP_ID: TIntegerField;
    fdqryTB_SUPORTE_TECNICOSUP_USUARIO: TIntegerField;
    fdqryTB_SUPORTE_TECNICOSUP_STATUS: TStringField;
    fdqryTB_SUPORTE_TECNICOSUP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_SUPORTE_TECNICOSUP_DT_INICIO: TDateField;
    fdqryTB_SUPORTE_TECNICOSUP_HR_INICIO: TTimeField;
    fdqryTB_SUPORTE_TECNICOSUP_DT_TERMINO: TDateField;
    fdqryTB_SUPORTE_TECNICOSUP_HR_TERMINO: TTimeField;
    fdqryTB_SUPORTE_TECNICOSUP_CLIENTE: TIntegerField;
    fdqryTB_SUPORTE_TECNICOSUP_CONTATO: TIntegerField;
    fdqryTB_SUPORTE_TECNICOSUP_MENSAGEM_ALERTA: TStringField;
    fdqryTB_SUPORTE_TECNICOSUP_DESC_RESUMIDA: TStringField;
    fdqryTB_SUPORTE_TECNICOSUP_CATEGORIA: TStringField;
    fdqryTB_SUPORTE_TECNICOSUP_SOFTWARE: TStringField;
    fdqryTB_SUPORTE_TECNICOSUP_VERSAO: TStringField;
    fdqryTB_SUPORTE_TECNICOSUP_FORMULARIO: TIntegerField;
    fdqryTB_SUPORTE_TECNICOSUP_DESCRICAO: TBlobField;
    fdqryLISTA_SUPORTE_TECNICO: TFDQuery;
    fdqryLISTA_SUPORTE_TECNICOSUP_EMPRESA: TIntegerField;
    fdqryLISTA_SUPORTE_TECNICOSUP_ID: TIntegerField;
    fdqryLISTA_SUPORTE_TECNICOSUP_USUARIO: TIntegerField;
    fdqryLISTA_SUPORTE_TECNICOSUP_STATUS: TStringField;
    fdqryLISTA_SUPORTE_TECNICOSUP_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_SUPORTE_TECNICOSUP_DT_INICIO: TDateField;
    fdqryLISTA_SUPORTE_TECNICOSUP_HR_INICIO: TTimeField;
    fdqryLISTA_SUPORTE_TECNICOSUP_DT_TERMINO: TDateField;
    fdqryLISTA_SUPORTE_TECNICOSUP_HR_TERMINO: TTimeField;
    fdqryLISTA_SUPORTE_TECNICOSUP_CLIENTE: TIntegerField;
    fdqryLISTA_SUPORTE_TECNICOSUP_CONTATO: TIntegerField;
    fdqryLISTA_SUPORTE_TECNICOSUP_MENSAGEM_ALERTA: TStringField;
    fdqryLISTA_SUPORTE_TECNICOSUP_DESC_RESUMIDA: TStringField;
    fdqryLISTA_SUPORTE_TECNICOSUP_CATEGORIA: TStringField;
    fdqryLISTA_SUPORTE_TECNICOSUP_SOFTWARE: TStringField;
    fdqryLISTA_SUPORTE_TECNICOSUP_VERSAO: TStringField;
    fdqryLISTA_SUPORTE_TECNICOSUP_FORMULARIO: TIntegerField;
    fdqryLISTA_SUPORTE_TECNICOSUP_DESCRICAO: TBlobField;
    dsTB_SUPORTE_TECNICO: TDataSource;
    dsLISTA_SUPORTE_TECNICO: TDataSource;
    fdqryLISTA_SUPORTE_TECNICOCON_NOME: TStringField;
    fdqryLISTA_SUPORTE_TECNICOCLI_FANTASIA_APELIDO: TStringField;
    fdqryLISTA_SUPORTE_TECNICOUSU_NOME: TStringField;
    fdqryLISTA_SUPORTE_TECNICOFORM_DESCRICAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMSuporteTecnico: TDMSuporteTecnico;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
