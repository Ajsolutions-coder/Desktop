unit UDMFormulario;

interface

uses
  System.Classes, FireDAC.Comp.Client,


  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet;

type
  TDMFormulario = class(TDataModule)
    fdtrnsFormulario: TFDTransaction;
    fdqryTB_FORMULARIO: TFDQuery;
    fdqryTB_FORMULARIOFORM_ID: TIntegerField;
    fdqryTB_FORMULARIOFORM_ACAO: TStringField;
    fdqryTB_FORMULARIOFORM_DESCRICAO: TStringField;
    dsTB_FORMULARIO: TDataSource;
    fdqryTB_FORMULARIOFORM_HABILITAR: TStringField;
    fdqryPESQUISAR_FORMULARIO: TFDQuery;
    fdqryPESQUISAR_FORMULARIOFORM_ID: TIntegerField;
    fdqryPESQUISAR_FORMULARIOFORM_DESCRICAO: TStringField;
    fdqryPESQUISAR_FORMULARIOFORM_ACAO: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMFormulario: TDMFormulario;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}



{$R *.dfm}

end.
