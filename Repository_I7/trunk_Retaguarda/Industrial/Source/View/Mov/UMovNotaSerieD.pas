unit UMovNotaSerieD;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, System.ImageList,
  Vcl.ImgList, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu,
  cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox;

type
  TfrmMovNotaSerieD = class(TFrmMovPadrao)
    cxgrdCadastroDBTableView1NFC_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFC_DT_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFC_SITUACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFC_SUB_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFC_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFC_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    img4: TImage;
    lblAberto: TLabel;
    img7: TImage;
    lbl1: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovNotaSerieD: TfrmMovNotaSerieD;

implementation

uses
  UDMNotaSerieD, UClassNotaSerieD, UFtrNotaSerieD, UDMBase, UFrmManNotaFiscalSerieD, UClassGlobal;

{$R *.dfm}

procedure TfrmMovNotaSerieD.AbrirFormularioManutencao;
begin
  if (DMNotaSerieD.fdqryLISTA_SERIE_D.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMNotaSerieD.fdqryLISTA_SERIE_DNFC_ID.AsInteger;
    frmManNotaFiscalSerieD := TfrmManNotaFiscalSerieD.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManNotaFiscalSerieD.ShowModal;
  finally
    frmManNotaFiscalSerieD.Release;
  end;
  DMNotaSerieD.fdqryLISTA_SERIE_D.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovNotaSerieD.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovNotaSerieD.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovNotaSerieD.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrNotaSerieD.Showmodal;
end;

procedure TfrmMovNotaSerieD.btnIncluirClick(Sender: TObject);
begin
  inherited;
  try
    TGlobal.GetInstance.VerificarRegistrosDemo('TB_NOTA_FISCAL_CONSUMIDOR', 'nfc_empresa');
    AbrirFormularioManutencao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmMovNotaSerieD.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovNotaSerieD.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassNotaSerieD.FecharQueryLista();
  DMNotaSerieD.fdqryLISTA_SERIE_D.SQL.Text := SqlPadrao;
  FreeAndNil(frmFtrNotaSerieD);
  frmMovNotaSerieD.Release;
  frmMovNotaSerieD := nil;
end;

procedure TfrmMovNotaSerieD.FormShow(Sender: TObject);
begin
  inherited;
  vAction:='act_Mov_Nota_Fiscal_Serie_D';
  inherited;
  Self.Height := 490;
  Self.Width := 660;
  // Guarda Sql Query
  SqlPadrao := DMNotaSerieD.fdqryLISTA_SERIE_D.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TfrmFtrNotaSerieD, frmFtrNotaSerieD);
  // Abrir a Query que apresenta os dados no GRID
  UClassNotaSerieD.FecharQueryLista;
  UClassNotaSerieD.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
