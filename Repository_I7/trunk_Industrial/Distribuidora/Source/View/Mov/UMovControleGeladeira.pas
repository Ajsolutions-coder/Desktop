unit UMovControleGeladeira;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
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
  cxControls, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxSkinsdxBarPainter,
  dxSkinsdxRibbonPainter, dxGDIPlusClasses, Vcl.ExtCtrls, Vcl.StdCtrls,
  System.ImageList, Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxButtons, Vcl.Buttons, cxImageComboBox;

type
  TfrmMovControleGeladeira = class(TFrmMovPadrao)
    lbl1: TLabel;
    lblAberto: TLabel;
    img4: TImage;
    img5: TImage;
    lbl2: TLabel;
    img7: TImage;
    cxgrdbclmnCadastroDBTableView1VIT_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VIT_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VIT_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VIT_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    btnFinalizar: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnImprimirClick(Sender: TObject);
    procedure btnFinalizarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovControleGeladeira: TfrmMovControleGeladeira;

implementation

uses
  UDMControleGeladeira, UClassGlobal, UClassControleGeladeira, UManControleGeladeira, UDMBase;

{$R *.dfm}

{ TFrmMovPadrao1 }

procedure TfrmMovControleGeladeira.AbrirFormularioManutencao;
begin
  if (DMControleGeladeira.fdqryLISTA_CONT_GELADEIRA.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMControleGeladeira.fdqryLISTA_CONT_GELADEIRAVIT_ID.AsInteger;
    frmManControleGeladeira := TfrmManControleGeladeira.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManControleGeladeira.ShowModal;
  finally
    frmManControleGeladeira.Release;
  end;
  DMControleGeladeira.fdqryLISTA_CONT_GELADEIRA.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovControleGeladeira.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovControleGeladeira.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovControleGeladeira.btnFinalizarClick(Sender: TObject);
begin
  inherited;
  if (DMControleGeladeira.fdqryLISTA_CONT_GELADEIRAVIT_STATUS.AsString = 'F') then
    Exit;

  vAcaoManutencao := 'F';
  AbrirFormularioManutencao;
end;

procedure TfrmMovControleGeladeira.btnImprimirClick(Sender: TObject);
begin
  inherited;
  UClassControleGeladeira.AbrirQueryListaMovimentacao(DMControleGeladeira.fdqryLISTA_CONT_GELADEIRAVIT_DT_EMISSAO.AsDateTime);
  if (DMControleGeladeira.fdqryLISTA_MOV_GELADEIRA.RecordCount > 0) then
  begin
    try
      DMControleGeladeira.frxREL_LISTA_GELADEIRA.variables['vEmpresa'] := QuotedStr(TGlobal.GetInstance.EmpFantasia);
      DMControleGeladeira.frxREL_LISTA_GELADEIRA.ShowReport();
    except
      on E: Exception do
      begin
        raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
      end;
    end;
  end;

end;

procedure TfrmMovControleGeladeira.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovControleGeladeira.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovControleGeladeira.FormShow(Sender: TObject);
begin
  vAction:='act_Mov_Controle_Geladeira';
  inherited;
  Self.Height := 600;
  Self.Width := 860;
  // Guarda Sql Query
  SqlPadrao := DMControleGeladeira.fdqryLISTA_CONT_GELADEIRA.SQL.Text;
  // Criar tela de filtro
//  Application.CreateForm(TFrmFtrBorderoBoleto, FrmFtrBorderoBoleto);
  // Abrir a Query que apresenta os dados no GRID
  UClassControleGeladeira.FecharQueryLista;
  UClassControleGeladeira.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
