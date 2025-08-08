unit UDMCardapioAgenda;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMCardapioAgenda = class(TDataModule)
    fdtrnsCardapio: TFDTransaction;
    fdqryLISTA_CARDAPIO: TFDQuery;
    fdqryTB_CARDAPIO: TFDQuery;
    dsLISTA_CARDAPIO: TDataSource;
    dsTB_CARDAPIO: TDataSource;
    fdqryPESQUISA_SUB_GRUPO: TFDQuery;
    fdqry1: TIntegerField;
    fdqry2: TStringField;
    fdqry3: TIntegerField;
    dsPESQUISA_SUB_GRUPO: TDataSource;
    fdqryLISTA_CARDAPIOCDPA_ID: TIntegerField;
    fdqryLISTA_CARDAPIOCDPA_HORA_INICIAL: TTimeField;
    fdqryLISTA_CARDAPIOCDPA_HORA_FINAL: TTimeField;
    fdqryLISTA_CARDAPIOCDPA_SEGUNDA: TStringField;
    fdqryLISTA_CARDAPIOCDPA_TERCA: TStringField;
    fdqryLISTA_CARDAPIOCDPA_QUARTA: TStringField;
    fdqryLISTA_CARDAPIOCDPA_QUINTA: TStringField;
    fdqryLISTA_CARDAPIOCDPA_SEXTA: TStringField;
    fdqryLISTA_CARDAPIOCDPA_SABADO: TStringField;
    fdqryLISTA_CARDAPIOCDPA_DOMINGO: TStringField;
    fdqryLISTA_CARDAPIOCDPA_FERIADO: TStringField;
    fdqryLISTA_CARDAPIOCDPA_GRUPO: TIntegerField;
    fdqryLISTA_CARDAPIOCDPA_PRODUTO: TIntegerField;
    fdqryLISTA_CARDAPIOPGRU_DESCRICAO: TStringField;
    fdqryLISTA_CARDAPIOPRD_DESCRICAO: TStringField;
    fdqryTB_CARDAPIOCDPA_EMPRESA: TIntegerField;
    fdqryTB_CARDAPIOCDPA_ID: TIntegerField;
    fdqryTB_CARDAPIOCDPA_HORA_INICIAL: TTimeField;
    fdqryTB_CARDAPIOCDPA_HORA_FINAL: TTimeField;
    fdqryTB_CARDAPIOCDPA_SEGUNDA: TStringField;
    fdqryTB_CARDAPIOCDPA_TERCA: TStringField;
    fdqryTB_CARDAPIOCDPA_QUARTA: TStringField;
    fdqryTB_CARDAPIOCDPA_QUINTA: TStringField;
    fdqryTB_CARDAPIOCDPA_SEXTA: TStringField;
    fdqryTB_CARDAPIOCDPA_SABADO: TStringField;
    fdqryTB_CARDAPIOCDPA_DOMINGO: TStringField;
    fdqryTB_CARDAPIOCDPA_FERIADO: TStringField;
    fdqryTB_CARDAPIOCDPA_GRUPO: TIntegerField;
    fdqryTB_CARDAPIOCDPA_PRODUTO: TIntegerField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMCardapioAgenda: TDMCardapioAgenda;

implementation

uses
  UDMBase;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
