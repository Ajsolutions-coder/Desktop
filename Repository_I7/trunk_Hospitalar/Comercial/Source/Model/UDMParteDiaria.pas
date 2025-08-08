unit UDMParteDiaria;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMParteDiaria = class(TDataModule)
    fdtrnsParteDiaria: TFDTransaction;
    fdqryLISTA_ParteDiaria: TFDQuery;
    fdqryTB_ParteDiaria: TFDQuery;
    dsLISTA_ParteDiaria: TDataSource;
    dsTB_ParteDiaria: TDataSource;
    fdqryLISTA_ParteDiariaPTD_EMPRESA: TIntegerField;
    fdqryLISTA_ParteDiariaPTD_ID: TIntegerField;
    fdqryLISTA_ParteDiariaPTD_NR_CONTROLE: TIntegerField;
    fdqryLISTA_ParteDiariaPTD_EMISSAO: TDateField;
    fdqryLISTA_ParteDiariaPTD_CLIENTE: TIntegerField;
    fdqryLISTA_ParteDiariaPTD_OBRA: TIntegerField;
    fdqryLISTA_ParteDiariaPTD_VEICULO: TIntegerField;
    fdqryLISTA_ParteDiariaPTD_TRANSPORTADOR: TIntegerField;
    fdqryLISTA_ParteDiariaPTD_TIPO: TStringField;
    fdqryLISTA_ParteDiariaPTD_EXISTE_DIESEL: TStringField;
    fdqryLISTA_ParteDiariaPTD_OBSERVACAO: TBlobField;
    fdqryLISTA_ParteDiariaPTD_USUARIO_BAIXA: TStringField;
    fdqryLISTA_ParteDiariaPTD_DATA_BAIXA: TDateField;
    fdqryLISTA_ParteDiariaPTD_HORA_BAIXA: TTimeField;
    fdqryLISTA_ParteDiariaPTD_STATUS: TStringField;
    fdqryLISTA_ParteDiariaPTD_HORA_MANHA_INI: TTimeField;
    fdqryLISTA_ParteDiariaPTD_HORA_MANHA_FIM: TTimeField;
    fdqryLISTA_ParteDiariaPTD_HORA_TARDE_INI: TTimeField;
    fdqryLISTA_ParteDiariaPTD_HORA_TARDE_FIM: TTimeField;
    fdqryTB_ParteDiariaPTD_EMPRESA: TIntegerField;
    fdqryTB_ParteDiariaPTD_ID: TIntegerField;
    fdqryTB_ParteDiariaPTD_NR_CONTROLE: TIntegerField;
    fdqryTB_ParteDiariaPTD_EMISSAO: TDateField;
    fdqryTB_ParteDiariaPTD_CLIENTE: TIntegerField;
    fdqryTB_ParteDiariaPTD_OBRA: TIntegerField;
    fdqryTB_ParteDiariaPTD_VEICULO: TIntegerField;
    fdqryTB_ParteDiariaPTD_TRANSPORTADOR: TIntegerField;
    fdqryTB_ParteDiariaPTD_TIPO: TStringField;
    fdqryTB_ParteDiariaPTD_EXISTE_DIESEL: TStringField;
    fdqryTB_ParteDiariaPTD_OBSERVACAO: TBlobField;
    fdqryTB_ParteDiariaPTD_USUARIO_BAIXA: TStringField;
    fdqryTB_ParteDiariaPTD_DATA_BAIXA: TDateField;
    fdqryTB_ParteDiariaPTD_HORA_BAIXA: TTimeField;
    fdqryTB_ParteDiariaPTD_STATUS: TStringField;
    fdqryTB_ParteDiariaPTD_HORA_MANHA_INI: TTimeField;
    fdqryTB_ParteDiariaPTD_HORA_MANHA_FIM: TTimeField;
    fdqryTB_ParteDiariaPTD_HORA_TARDE_INI: TTimeField;
    fdqryTB_ParteDiariaPTD_HORA_TARDE_FIM: TTimeField;
    fdqryLISTA_ParteDiariaCLI_RSOCIAL_NOME: TStringField;
    fdqryLISTA_ParteDiariaVEI_DESCRICAO: TStringField;
    fdqryLISTA_ParteDiariaOBR_ENDERECO: TStringField;
    fdqryLISTA_ParteDiariaPTD_HORA_ODOMETRO_INI: TBCDField;
    fdqryLISTA_ParteDiariaPTD_HORA_ODOMETRO_FIM: TBCDField;
    fdqryLISTA_ParteDiariaPTD_HORA_ODOMETRO_DIF: TBCDField;
    fdqryLISTA_ParteDiariaPTD_HORA_QTDE_HORA: TBCDField;
    fdqryLISTA_ParteDiariaPTD_HORA_VALOR_HORA: TBCDField;
    fdqryLISTA_ParteDiariaPTD_HORA_VALOR_TOTAL: TBCDField;
    fdqryLISTA_ParteDiariaPTD_DIARIA_QTDE: TBCDField;
    fdqryLISTA_ParteDiariaPTD_DIARIA_KM_INI: TBCDField;
    fdqryLISTA_ParteDiariaPTD_DIARIA_KM_FIM: TBCDField;
    fdqryLISTA_ParteDiariaPTD_DIARIA_KM_DIF: TBCDField;
    fdqryLISTA_ParteDiariaPTD_DIARIA_VALOR: TBCDField;
    fdqryLISTA_ParteDiariaPTD_DIARIA_VALOR_TOTAL: TBCDField;
    fdqryLISTA_ParteDiariaPTD_FRETE_QTDE: TBCDField;
    fdqryLISTA_ParteDiariaPTD_FRETE_KM_INI: TBCDField;
    fdqryLISTA_ParteDiariaPTD_FRETE_KM_FIM: TBCDField;
    fdqryLISTA_ParteDiariaPTD_FRETE_KM_DIF: TBCDField;
    fdqryLISTA_ParteDiariaPTD_FRETE_VALOR: TBCDField;
    fdqryLISTA_ParteDiariaPTD_FRETE_VALOR_TOTAL: TBCDField;
    fdqryLISTA_ParteDiariaPTD_M3_QTDE: TBCDField;
    fdqryLISTA_ParteDiariaPTD_M3_QTDE_M3: TBCDField;
    fdqryLISTA_ParteDiariaPTD_M3_TOTAL_M3: TBCDField;
    fdqryLISTA_ParteDiariaPTD_M3_VALOR: TBCDField;
    fdqryLISTA_ParteDiariaPTD_M3_VALOR_TOTAL: TBCDField;
    fdqryTB_ParteDiariaPTD_HORA_ODOMETRO_INI: TBCDField;
    fdqryTB_ParteDiariaPTD_HORA_ODOMETRO_FIM: TBCDField;
    fdqryTB_ParteDiariaPTD_HORA_ODOMETRO_DIF: TBCDField;
    fdqryTB_ParteDiariaPTD_HORA_QTDE_HORA: TBCDField;
    fdqryTB_ParteDiariaPTD_HORA_VALOR_HORA: TBCDField;
    fdqryTB_ParteDiariaPTD_HORA_VALOR_TOTAL: TBCDField;
    fdqryTB_ParteDiariaPTD_DIARIA_QTDE: TBCDField;
    fdqryTB_ParteDiariaPTD_DIARIA_KM_INI: TBCDField;
    fdqryTB_ParteDiariaPTD_DIARIA_KM_FIM: TBCDField;
    fdqryTB_ParteDiariaPTD_DIARIA_KM_DIF: TBCDField;
    fdqryTB_ParteDiariaPTD_DIARIA_VALOR: TBCDField;
    fdqryTB_ParteDiariaPTD_DIARIA_VALOR_TOTAL: TBCDField;
    fdqryTB_ParteDiariaPTD_FRETE_QTDE: TBCDField;
    fdqryTB_ParteDiariaPTD_FRETE_KM_INI: TBCDField;
    fdqryTB_ParteDiariaPTD_FRETE_KM_FIM: TBCDField;
    fdqryTB_ParteDiariaPTD_FRETE_KM_DIF: TBCDField;
    fdqryTB_ParteDiariaPTD_FRETE_VALOR: TBCDField;
    fdqryTB_ParteDiariaPTD_FRETE_VALOR_TOTAL: TBCDField;
    fdqryTB_ParteDiariaPTD_M3_QTDE: TBCDField;
    fdqryTB_ParteDiariaPTD_M3_QTDE_M3: TBCDField;
    fdqryTB_ParteDiariaPTD_M3_TOTAL_M3: TBCDField;
    fdqryTB_ParteDiariaPTD_M3_VALOR: TBCDField;
    fdqryTB_ParteDiariaPTD_M3_VALOR_TOTAL: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMParteDiaria: TDMParteDiaria;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

end.
