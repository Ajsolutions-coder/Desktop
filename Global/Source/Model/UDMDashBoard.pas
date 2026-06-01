unit UDMDashBoard;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TDMDashBoard = class(TDataModule)
    fdqryRECEBER_TIPO: TFDQuery;
    fdqryRECEBER_TIPOESP_ID: TIntegerField;
    fdqryRECEBER_TIPOESP_SEQUENCIA: TIntegerField;
    fdqryRECEBER_TIPOESP_DESCRICAO: TStringField;
    fdqryRECEBER_TIPOVALOR_TOTAL: TBCDField;
    fdqryRECEBER_TIPOVALOR_ABERTO: TBCDField;
    dsREEBER_TIPO: TDataSource;
    fdqryRECEBER_DIA: TFDQuery;
    dsRECEBER_DIA: TDataSource;
    fdqryRECEBER_DIAVENCIMENTO: TStringField;
    fdqryRECEBER_DIAVALOR_TOTAL: TBCDField;
    fdqryRECEBER_DIAVALOR_ABERTO: TBCDField;
    fdtrnsDashboard: TFDTransaction;
    fdqryTB_DASH_BOARD: TFDQuery;
    dsTB_DASH_BOARD: TDataSource;
    fdqryTB_DASH_BOARDDSH_EMPRESA: TIntegerField;
    fdqryTB_DASH_BOARDDSH_USUARIO: TIntegerField;
    fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_REC: TStringField;
    fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_REC: TIntegerField;
    fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_PAG: TStringField;
    fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_PAG: TIntegerField;
    fdqryTB_DASH_BOARDDSH_TIPO_FILTRO_FAT: TStringField;
    fdqryTB_DASH_BOARDDSH_VALOR_FILTRO_FAT: TIntegerField;
    fdqryTB_DASH_BOARDDSH_PADRAO: TStringField;
    fdqryTB_DASH_BOARDDSH_ABERTO: TStringField;
    fdqryRECEBER_DIAMES: TStringField;
    fdqryPAGAR_TIPO: TFDQuery;
    dsPAGAR_TIPO: TDataSource;
    fdqryPAGAR_DIA: TFDQuery;
    dsPAGAR_DIA: TDataSource;
    fdqryPAGAR_DIAMES: TStringField;
    fdqryPAGAR_DIAVENCIMENTO: TStringField;
    fdqryPAGAR_DIAVALOR_TOTAL: TBCDField;
    fdqryPAGAR_DIAVALOR_ABERTO: TBCDField;
    fdqryPAGAR_TIPOVALOR_TOTAL: TBCDField;
    fdqryPAGAR_TIPOVALOR_ABERTO: TBCDField;
    fdqryPAGAR_TIPOESP_ID: TIntegerField;
    fdqryPAGAR_TIPOESP_SEQUENCIA: TIntegerField;
    fdqryPAGAR_TIPOESP_DESCRICAO: TStringField;
    fdqryRECEBER_DIAREC_DT_VENCIMENTO: TDateField;
    fdqryRECEBER_DIASEQ: TIntegerField;
    fdqryPAGAR_DIAPAG_DT_VENCIMENTO: TDateField;
    fdqryPAGAR_DIASEQ: TIntegerField;
    fdqryPEDIDO_FAT: TFDQuery;
    fdqryPEDIDO_FATPEV_DT_FATURAMENTO: TDateField;
    fdqryPEDIDO_FATMES: TStringField;
    fdqryPEDIDO_FATDATA_FATURAMENTO: TStringField;
    fdqryPEDIDO_FATSEQ: TIntegerField;
    fdqryPEDIDO_FATQTDE_PEDIDO: TIntegerField;
    fdqryPEDIDO_FATPEV_VALOR_TOTAL: TBCDField;
    fdqryPEDIDO_FATPEV_TOTAL_NOTA: TBCDField;
    dsPEDIDO_FAT: TDataSource;
    dsNOTAS_FAT: TDataSource;
    fdqryNOTAS_FAT: TFDQuery;
    fdqryNOTAS_FATNF_DT_EMISSAO: TDateField;
    fdqryNOTAS_FATMES: TStringField;
    fdqryNOTAS_FATDATA_FATURAMENTO: TStringField;
    fdqryNOTAS_FATSEQ: TIntegerField;
    fdqryNOTAS_FATVALOR_TRANSMITIDO: TBCDField;
    fdqryNOTAS_FATVALOR_CANCELADO: TBCDField;
    fdqryNOTAS_FATVALOR_PENDENTE: TBCDField;
    fdqryTB_DASH_BOARDDSH_LAYOUT_PADRAO: TBlobField;
    fdqryTB_DASH_BOARDDSH_LAYOUT_ATUAL: TBlobField;
    fdqryOS_FAT: TFDQuery;
    fdqryOS_FATOS_DT_FATURAMENTO: TDateField;
    fdqryOS_FATMES: TStringField;
    fdqryOS_FATDATA_FATURAMENTO: TStringField;
    fdqryOS_FATSEQ: TIntegerField;
    fdqryOS_FATQTDE_PEDIDO: TIntegerField;
    dsOS_FAT: TDataSource;
    fdqryOS_FATOS_VALOR_TOTAL: TBCDField;
    fdqryOS_FATOS_VALOR_PRODUTOS: TBCDField;
    fdqryOS_FATOS_VALOR_SERVICO: TBCDField;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  DMDashBoard: TDMDashBoard;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

uses UDMBase;

{$R *.dfm}

end.
