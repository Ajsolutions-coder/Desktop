unit UMovTFD;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit,
  cxNavigator, Data.DB, cxDBData, Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxSkinsdxBarPainter, dxSkinsdxRibbonPainter,
  dxGDIPlusClasses, Vcl.ExtCtrls, Vcl.StdCtrls, System.ImageList, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, cxButtons, Vcl.Buttons, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxImageComboBox;

type
  TfrmMovTFD = class(TFrmMovPadrao)
    grp1: TGroupBox;
    lbl2: TLabel;
    img1: TImage;
    img2: TImage;
    lbl4: TLabel;
    img3: TImage;
    lbl1: TLabel;
    gridItensDBTableViewCadastroDBTableView1TFD_STATUS: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1TFD_ID: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1TFD_DT_ENTRADA: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1TFD_TIPO_GUIA: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1TFD_DT_CONSULTA: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1PAC_NOME: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1PAC_BAIRRO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CID_PACIENTE: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1EST_PACIENTE: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1MED_NOME: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1PRO_DESCRICAO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1MED_NOME_SAIDA: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1PRO_DESCRICAO_SAIDA: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CON_NOME: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1CID_CONVENIADO: TcxGridDBColumn;
    gridItensDBTableViewCadastroDBTableView1EST_CONVENIADO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovTFD: TfrmMovTFD;

implementation

uses
  UDMTFD, UManTFD, UClassTFD, UDMBase;

{$R *.dfm}

{ TfrmMovTFD }

procedure TfrmMovTFD.AbrirFormularioManutencao;
begin
  if (dmTFD.fdqryLISTA_TFD.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := dmTFD.fdqryLISTA_TFDTFD_ID.AsInteger;
    frmManTFD := TfrmManTFD.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManTFD.ShowModal;
  finally
    frmManTFD.Release;
  end;
  dmTFD.fdqryLISTA_TFD.Refresh;
  dmTFD.fdqryLISTA_TFD.First;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovTFD.FormShow(Sender: TObject);
begin
  vAction := 'act_Mov_TFD';
  inherited;
  Self.Height := 600;
  Self.Width := 1200;
  // Guarda Sql Query
  SqlPadrao := dmTFD.fdqryLISTA_TFD.SQL.Text;
  UClassTFD.FecharQueryLista;
  UClassTFD.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
