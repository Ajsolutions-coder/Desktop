unit UDMFecharCaixa;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMFecharCaixa = class(TDataModule)
    fdtrnsFxCaixa: TFDTransaction;
    fdqryTB_FX_CAIXA: TFDQuery;
    dsTB_FX_CAIXA: TDataSource;
    fdqryLISTA_MEIOS_PGTO: TFDQuery;
    fdqryLISTA_MEIOS_PGTOCFIP_ESPECIE_MOEDA: TStringField;
    fdqryLISTA_MEIOS_PGTOVALOR: TBCDField;
    fdqryTB_FX_CAIXACFICX_EMPRESA: TIntegerField;
    fdqryTB_FX_CAIXACFICX_ID: TIntegerField;
    fdqryTB_FX_CAIXACFICX_ECF: TIntegerField;
    fdqryTB_FX_CAIXACFICX_DATA_EMISSAO: TDateField;
    fdqryTB_FX_CAIXACFICX_OPERADOR: TIntegerField;
    fdqryTB_FX_CAIXACFICX_DATA_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_FX_CAIXACFICX_STATUS: TStringField;
    fdqryTB_FX_CAIXA_ITEM: TFDQuery;
    IntegerField1: TIntegerField;
    IntegerField2: TIntegerField;
    IntegerField3: TIntegerField;
    DateField1: TDateField;
    IntegerField4: TIntegerField;
    SQLTimeStampField1: TSQLTimeStampField;
    StringField1: TStringField;
    dsTB_FX_CAIXA_ITEM: TDataSource;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMFecharCaixa: TDMFecharCaixa;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
