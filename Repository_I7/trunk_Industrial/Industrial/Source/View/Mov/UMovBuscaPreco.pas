unit UMovBuscaPreco;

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
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxGDIPlusClasses,
  Vcl.ExtCtrls, Vcl.StdCtrls, dxPSCore, dxPScxCommon, cxGridCustomPopupMenu,
  cxGridPopupMenu, cxClasses, ACBrBase, ACBrEnterTab, Vcl.AppEvnts, cxGridLevel,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.Buttons;

type
  TfrmMovBuscaPreco = class(TFrmMovPadrao)
    cxgrdbclmnCadastroDBTableView1CBP_ID: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBP_USUARIO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBP_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBP_DT_EMISSAO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1CBP_CAMINHO_ARQUIVO: TcxGridDBColumn;
    cxgrdbclmnCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnVisualizarClick(Sender: TObject);
    procedure btnIncluirClick(Sender: TObject);
  private
    { Private declarations }
    procedure AbrirFormularioManutencao();
  public
    { Public declarations }
  end;

var
  frmMovBuscaPreco: TfrmMovBuscaPreco;

implementation

{$R *.dfm}

uses UDMBuscaPreco, UClassBuscaPreco, UManBuscaPreco;

procedure TfrmMovBuscaPreco.AbrirFormularioManutencao;
begin
  if (DMBuscaPreco.fdqryLISTA_BUSCA_PRECO.RecordCount = 0) and (vAcaoManutencao <> 'I') then
    Exit;
  try
    ParametroAbertura.pInteger01 := DMBuscaPreco.fdqryLISTA_PRODUTOPRD_ID.AsInteger;
    frmManBuscaPreco := TfrmManBuscaPreco.Create(Self, vAcaoManutencao, ParametroAbertura);
    frmManBuscaPreco.ShowModal;
  finally
    frmManBuscaPreco.Release;
  end;
  DMBuscaPreco.fdqryLISTA_BUSCA_PRECO.Refresh;
  DMBuscaPreco.fdqryLISTA_BUSCA_PRECO.First;
  cxgrdCadastro.SetFocus;
end;

procedure TfrmMovBuscaPreco.btnIncluirClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovBuscaPreco.btnVisualizarClick(Sender: TObject);
begin
  inherited;
  AbrirFormularioManutencao;
end;

procedure TfrmMovBuscaPreco.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBuscaPreco.FecharQueryLista();
  frmMovBuscaPreco.Release;
  frmMovBuscaPreco := nil;
end;

procedure TfrmMovBuscaPreco.FormShow(Sender: TObject);
begin
  vAction := 'act_Exportacao_Busca_Preco';
  inherited;
  Self.Height := 600;
  Self.Width := 1100;
  // Guarda Sql Query
  SqlPadrao := DMBuscaPreco.fdqryLISTA_BUSCA_PRECO.SQL.Text;
  UClassBuscaPreco.FecharQueryLista;
  UClassBuscaPreco.AbrirQueryLista();
  cxgrdcadastro.SetFocus;
end;

end.
