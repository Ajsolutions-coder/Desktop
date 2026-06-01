unit UDMPainelProgramacaoRadio;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMPainelProgramacaoRadio = class(TDataModule)
    fdtrnsPainelProgramacao: TFDTransaction;
    fdqryLISTA_PAINEL: TFDQuery;
    fdqryLISTA_PAINELGRR_EMPRESA: TIntegerField;
    fdqryLISTA_PAINELGRR_ID: TIntegerField;
    fdqryLISTA_PAINELGRR_DESCRICAO: TStringField;
    fdqryLISTA_PAINELGRR_HOR_INI: TTimeField;
    fdqryLISTA_PAINELGRR_HOR_FIN: TTimeField;
    fdqryLISTA_PAINELGRR_RESPONSAVEL: TIntegerField;
    fdqryLISTA_PAINELGRR_STATUS: TStringField;
    fdqryLISTA_PAINELGRR_SEGUNDA_FEIRA: TIntegerField;
    fdqryLISTA_PAINELGRR_TERCA_FEIRA: TIntegerField;
    fdqryLISTA_PAINELGRR_QUARTA_FEIRA: TIntegerField;
    fdqryLISTA_PAINELGRR_QUINTA_FEIRA: TIntegerField;
    fdqryLISTA_PAINELGRR_SEXTA_FEIRA: TIntegerField;
    fdqryLISTA_PAINELGRR_SABADO: TIntegerField;
    fdqryLISTA_PAINELGRR_DOMINGO: TIntegerField;
    fdqryLISTA_PAINELCOL_NOME: TStringField;
    dsLISTA_PAINEL: TDataSource;
    dsLISTA_GRADE: TDataSource;
    fdqryLISTA_GRADE: TFDQuery;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    StringField1: TStringField;
    TimeField1: TTimeField;
    TimeField2: TTimeField;
    IntegerField3: TIntegerField;
    StringField2: TStringField;
    IntegerField4: TIntegerField;
    IntegerField5: TIntegerField;
    IntegerField6: TIntegerField;
    IntegerField7: TIntegerField;
    IntegerField8: TIntegerField;
    IntegerField9: TIntegerField;
    IntegerField10: TIntegerField;
    StringField3: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMPainelProgramacaoRadio: TDMPainelProgramacaoRadio;

implementation

uses
  UDMBase, UClassGlobal;

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
