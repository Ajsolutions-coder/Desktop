unit UMovSuporteTecnico;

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
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxContainer, cxTextEdit,
  cxMemo, cxDBEdit, Vcl.Menus, System.ImageList, Vcl.ImgList, dxPSCore,
  dxPScxCommon, cxGridCustomPopupMenu, cxGridPopupMenu, cxClasses, ACBrBase,
  ACBrEnterTab, Vcl.AppEvnts, Vcl.StdCtrls, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.Buttons, Vcl.ExtCtrls, cxImageComboBox, dxGDIPlusClasses;

type
  TFrmMovSuporteTecnico = class(TFrmMovPadrao)
    grpObservacao: TGroupBox;
    dbmmoSUP_DESCRICAO: TcxDBMemo;
    cxgrdCadastroDBTableView1SUP_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SUP_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SUP_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SUP_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SUP_DT_INICIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SUP_HR_INICIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SUP_DT_TERMINO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SUP_HR_TERMINO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SUP_CLIENTE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SUP_CONTATO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SUP_DESC_RESUMIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SUP_CATEGORIA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SUP_SOFTWARE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SUP_VERSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1SUP_FORMULARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CON_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1CLI_FANTASIA_APELIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1FORM_DESCRICAO: TcxGridDBColumn;
    lbl1: TLabel;
    lblAberto: TLabel;
    img4: TImage;
    img5: TImage;
    lbl2: TLabel;
    img7: TImage;
    img1: TImage;
    lbl3: TLabel;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnFiltrarClick(Sender: TObject);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
    procedure btnAlterarClick(Sender: TObject);
    procedure btnExcluirClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  FrmMovSuporteTecnico: TFrmMovSuporteTecnico;

implementation

{$R *.dfm}

uses UDMSuporteTecnico, UFtrSuporteTecnico, UClassSuporteTecnico,
  UClassRegistroUtilizado, UManSuporteTecnico, UDMBase;

procedure TFrmMovSuporteTecnico.AbrirFormularioManutencao;
begin
  if (DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  if (vAcaoManutencao <> 'V') and (vAcaoManutencao <> 'I') then
  begin
    if (UClassRegistroUtilizado.VerificarRegistroUtilizado(vMensagem, 'SUPORTE TECNICO', DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICOSUP_ID.AsString)) then
    begin
      MessageDlg(vMensagem, mtWarning, [mbOK], 0);
      Exit;
    end
    else
      UClassRegistroUtilizado.IncluirRegistroUtilizado('SUPORTE TECNICO', DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICOSUP_ID.AsString, vAcaoManutencao);
  end;
  try
    ParametroAbertura.pInteger01 := DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICOSUP_ID.AsInteger;
    FrmManSuporteTecnico := TFrmManSuporteTecnico.Create(Self, vAcaoManutencao, ParametroAbertura);
    FrmManSuporteTecnico.ShowModal;
  finally
    FrmManSuporteTecnico.Release;
    UClassRegistroUtilizado.ExcluirRegistroUtilizado('SUPORTE TECNICO', DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICOSUP_ID.AsString);
  end;
  DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.Refresh;
  cxgrdCadastro.SetFocus;
end;

procedure TFrmMovSuporteTecnico.btnAlterarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSuporteTecnico.btnCancelarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSuporteTecnico.btnExcluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSuporteTecnico.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  FrmFtrSuporteTecnico.ShowModal;
end;

procedure TFrmMovSuporteTecnico.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSuporteTecnico.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TFrmMovSuporteTecnico.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassSuporteTecnico.FecharQueryLista();
  DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Text := SqlPadrao;
  FreeAndNil(FrmFtrSuporteTecnico);
  FrmMovSuporteTecnico.Release;
  FrmMovSuporteTecnico := nil;
end;

procedure TFrmMovSuporteTecnico.FormShow(Sender: TObject);
begin
  vAction:='act_Sup_Suporte_Tecnico';
  inherited;
  Self.Height := 650;
  Self.Width := 1250;
  // Guarda Sql Query
  SqlPadrao := DMSuporteTecnico.fdqryLISTA_SUPORTE_TECNICO.SQL.Text;
  // Criar tela de filtro
  Application.CreateForm(TFrmFtrSuporteTecnico, FrmFtrSuporteTecnico);
  // Abrir a Query que apresenta os dados no GRID
  UClassSuporteTecnico.FecharQueryLista;
  UClassSuporteTecnico.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
