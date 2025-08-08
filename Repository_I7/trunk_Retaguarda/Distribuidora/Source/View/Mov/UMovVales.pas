unit UMovVales;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UMovPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport,
  cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwRibbon, dxPSPrVwAdv,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, Vcl.Menus, Vcl.ImgList,
  dxPSCore, dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses,
  ACBrBase, ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons, Vcl.ExtCtrls, dxGDIPlusClasses, cxImageComboBox;

type
  TfrmMovVales = class(TFrmMovPadrao)
    img4: TImage;
    lblAberto: TLabel;
    lbl1: TLabel;
    img5: TImage;
    lbl3: TLabel;
    img7: TImage;
    cxgrdbclmnCadastroDBTableView1VAL_STATUS: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VAL_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VAL_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1VAL_VALOR: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1COL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1VAL_COLABORADOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovVales: TfrmMovVales;

implementation

{$R *.dfm}

uses UDMVales, UClassVales, UManVales, UDMBase, UFtrVale;

{ TfrmMovVales }

procedure TfrmMovVales.AbrirFormularioManutencao;
begin
  if (DMVales.fdqryLISTA_VALES.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMVales.fdqryLISTA_VALESVAL_ID.AsInteger;
    frmManVales := TfrmManVales.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManVales.ShowModal;
  finally
    frmManVales.Release;
  end;
  DMVales.fdqryLISTA_VALES.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovVales.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovVales.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovVales.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  frmFtrVale.ShowModal;
end;

procedure TfrmMovVales.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovVales.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovVales.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  UClassVales.FecharQueryLista();
  DMVales.fdqryLISTA_VALES.SQL.Text := SqlPadrao;
  FreeAndNil(frmFtrVale);
  frmMovVales.Release;
  frmMovVales := nil;
end;

procedure TfrmMovVales.FormShow(Sender: TObject);
begin
  inherited;
  vAction := 'act_Mov_Vales';
  inherited;
  Self.Height := 545;
  Self.Width := 895;
  // Guarda Sql Query
  SqlPadrao := DMVales.fdqryLISTA_VALES.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TfrmFtrVale, frmFtrVale);
  // Abrir a Query que apresenta os dados no GRID
  UClassVales.FecharQueryLista;
  UClassVales.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
