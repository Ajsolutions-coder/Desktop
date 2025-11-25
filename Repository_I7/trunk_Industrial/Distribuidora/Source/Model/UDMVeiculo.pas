unit UDMVeiculo;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TDMVeiculo = class(TDataModule)
    fdtrnsVeiculo: TFDTransaction;
    fdqryLISTA_VEICULO: TFDQuery;
    dtsLISTA_VEICULO: TDataSource;
    dsTB_VEICULO: TDataSource;
    fdqryPESQUISA_VEICULO: TFDQuery;
    dsPESQUISA_VEICULO: TDataSource;
    fdqryTB_VEICULO: TFDQuery;
    fdqryTB_VEICULOVEI_EMPRESA: TIntegerField;
    fdqryTB_VEICULOVEI_ID: TIntegerField;
    fdqryTB_VEICULOVEI_DESCRICAO: TStringField;
    fdqryTB_VEICULOVEI_MARCA: TStringField;
    fdqryTB_VEICULOVEI_MODELO: TStringField;
    fdqryTB_VEICULOVEI_ANO_FAB: TIntegerField;
    fdqryTB_VEICULOVEI_ANO_MODELO: TIntegerField;
    fdqryTB_VEICULOVEI_CHASSI: TStringField;
    fdqryTB_VEICULOVEI_COR: TStringField;
    fdqryTB_VEICULOVEI_PLACA: TStringField;
    fdqryTB_VEICULOVEI_PLACA_UF: TStringField;
    fdqryTB_VEICULOVEI_RENAVAM: TStringField;
    fdqryTB_VEICULOVEI_PESO_BRUTO: TBCDField;
    fdqryTB_VEICULOVEI_PESO_CARGA: TBCDField;
    fdqryTB_VEICULOVEI_METRAGEM_CUBICA: TBCDField;
    fdqryTB_VEICULOVEI_TIPO: TStringField;
    fdqryLISTA_VEICULOVEI_EMPRESA: TIntegerField;
    fdqryLISTA_VEICULOVEI_ID: TIntegerField;
    fdqryLISTA_VEICULOVEI_DESCRICAO: TStringField;
    fdqryLISTA_VEICULOVEI_MARCA: TStringField;
    fdqryLISTA_VEICULOVEI_MODELO: TStringField;
    fdqryLISTA_VEICULOVEI_ANO_FAB: TIntegerField;
    fdqryLISTA_VEICULOVEI_ANO_MODELO: TIntegerField;
    fdqryLISTA_VEICULOVEI_CHASSI: TStringField;
    fdqryLISTA_VEICULOVEI_COR: TStringField;
    fdqryLISTA_VEICULOVEI_PLACA: TStringField;
    fdqryLISTA_VEICULOVEI_PLACA_UF: TStringField;
    fdqryLISTA_VEICULOVEI_RENAVAM: TStringField;
    fdqryLISTA_VEICULOVEI_PESO_BRUTO: TBCDField;
    fdqryLISTA_VEICULOVEI_PESO_CARGA: TBCDField;
    fdqryLISTA_VEICULOVEI_METRAGEM_CUBICA: TBCDField;
    fdqryLISTA_VEICULOVEI_TIPO: TStringField;
    fdqryLISTA_VEICULOVEI_STATUS: TStringField;
    fdqryLISTA_VEICULOVEI_OBSERVACAO: TStringField;
    fdqryTB_VEICULOVEI_STATUS: TStringField;
    fdqryTB_VEICULOVEI_OBSERVACAO: TStringField;
    fdqryPESQUISA_VEICULOVEI_EMPRESA: TIntegerField;
    fdqryPESQUISA_VEICULOVEI_ID: TIntegerField;
    fdqryPESQUISA_VEICULOVEI_DESCRICAO: TStringField;
    fdqryPESQUISA_VEICULOVEI_PLACA: TStringField;
    fdqryPESQUISA_VEICULOVEI_PLACA_UF: TStringField;
    fdqryPESQUISA_VEICULOVEI_PESO_BRUTO: TBCDField;
    fdqryPESQUISA_VEICULOVEI_PESO_CARGA: TBCDField;
    fdqryPESQUISA_VEICULOVEI_METRAGEM_CUBICA: TBCDField;
    fdqryPESQUISA_VEICULOVEI_TIPO: TStringField;
    fdqryTB_VEICULOVEI_KM_LITRO: TBCDField;
    dsLISTA_VEICULO_MANUTENCAO: TDataSource;
    fdqryLISTA_VEICULO_MANUTENCAO: TFDQuery;
    fdqryTB_VEICULO_MANUTENCAO: TFDQuery;
    dsTB_VEICULO_MANUTENCAO: TDataSource;
    fdqryLISTA_VEICULO_MANUTENCAOVEIM_EMPRESA: TIntegerField;
    fdqryLISTA_VEICULO_MANUTENCAOVEIM_VEICULO: TIntegerField;
    fdqryLISTA_VEICULO_MANUTENCAOVEIM_SEQUENCIA: TIntegerField;
    fdqryLISTA_VEICULO_MANUTENCAOVEIM_DT_MANUTENCAO: TDateField;
    fdqryLISTA_VEICULO_MANUTENCAOVEIM_USUARIO: TIntegerField;
    fdqryLISTA_VEICULO_MANUTENCAOVEIM_DESCRICAO: TStringField;
    fdqryLISTA_VEICULO_MANUTENCAOVEIM_OBSERVACAO: TStringField;
    fdqryLISTA_VEICULO_MANUTENCAOVEIM_VALOR: TBCDField;
    fdqryLISTA_VEICULO_MANUTENCAOVEIM_KM_VEICULO: TBCDField;
    fdqryTB_VEICULO_MANUTENCAOVEIM_EMPRESA: TIntegerField;
    fdqryTB_VEICULO_MANUTENCAOVEIM_VEICULO: TIntegerField;
    fdqryTB_VEICULO_MANUTENCAOVEIM_SEQUENCIA: TIntegerField;
    fdqryTB_VEICULO_MANUTENCAOVEIM_DT_MANUTENCAO: TDateField;
    fdqryTB_VEICULO_MANUTENCAOVEIM_USUARIO: TIntegerField;
    fdqryTB_VEICULO_MANUTENCAOVEIM_DESCRICAO: TStringField;
    fdqryTB_VEICULO_MANUTENCAOVEIM_OBSERVACAO: TStringField;
    fdqryTB_VEICULO_MANUTENCAOVEIM_VALOR: TBCDField;
    fdqryTB_VEICULO_MANUTENCAOVEIM_KM_VEICULO: TBCDField;
    fdqryLISTA_VEICULO_MANUTENCAOUSU_NOME: TStringField;
    fdqryLISTA_VEICULO_MANUTENCAOVEIM_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryTB_VEICULO_MANUTENCAOVEIM_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_CARGA: TFDQuery;
    fdqryLISTA_CARGACARG_EMPRESA: TIntegerField;
    fdqryLISTA_CARGACARG_ID: TIntegerField;
    fdqryLISTA_CARGACARG_DT_EMISSAO: TDateField;
    fdqryLISTA_CARGACARG_DT_FATURAMENTO: TSQLTimeStampField;
    fdqryLISTA_CARGACARG_DT_LANCAMENTO: TSQLTimeStampField;
    fdqryLISTA_CARGACARG_DT_SAIDA: TDateField;
    fdqryLISTA_CARGACARG_HORA_SAIDA: TTimeField;
    fdqryLISTA_CARGACARG_QTDE_PEDIDOS: TIntegerField;
    fdqryLISTA_CARGACARG_USUARIO: TIntegerField;
    fdqryLISTA_CARGACARG_VALOR_TOTAL: TBCDField;
    fdqryLISTA_CARGACARG_VOLUMES: TIntegerField;
    fdqryLISTA_CARGACARG_TRANSPORTADOR: TIntegerField;
    fdqryLISTA_CARGATRANSP_RSOCIAL_NOME: TStringField;
    fdqryLISTA_CARGACARG_METRAGEM: TBCDField;
    fdqryLISTA_CARGACARG_PESO_BRUTO: TBCDField;
    fdqryLISTA_CARGACARG_PESO_LIQUIDO: TBCDField;
    fdqryLISTA_CARGACARG_PLACA: TStringField;
    fdqryLISTA_CARGACARG_UF: TStringField;
    fdqryLISTA_CARGACARG_STATUS: TStringField;
    fdqryLISTA_CARGACARG_TIPO_FRETE: TStringField;
    dsLISTA_CARGA: TDataSource;
    fdqryRel_Frota_Veiculo_Sintetico: TFDQuery;
    fdqryRel_Frota_Veiculo_SinteticoVEI_ID: TIntegerField;
    fdqryRel_Frota_Veiculo_SinteticoVEI_DESCRICAO: TStringField;
    fdqryRel_Frota_Veiculo_SinteticoVEI_PLACA: TStringField;
    fdqryRel_Frota_Veiculo_SinteticoVALOR_MANUTENCAO: TBCDField;
    fdqryRel_Frota_Veiculo_SinteticoQTDE_MANUTENCAO: TIntegerField;
    fdqryRel_Frota_Veiculo_SinteticoVALOR_CARGA: TBCDField;
    fdqryRel_Frota_Veiculo_SinteticoKM_GASTO: TBCDField;
    fdqryRel_Frota_Veiculo_SinteticoQTDE_CARGA: TIntegerField;
    fdqryTB_VEICULOVEI_TARA: TBCDField;
    fdqryTB_VEICULOVEI_TIPO_VEICULO: TIntegerField;
    fdqryTB_VEICULOVEI_TIPO_CARROCERIA: TIntegerField;
    fdqryTB_VEICULOVEI_RNTRC: TStringField;
    fdqryLISTA_VEICULOCLI_ID: TIntegerField;
    fdqryLISTA_VEICULOCLI_RSOCIAL_NOME: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMVeiculo: TDMVeiculo;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
