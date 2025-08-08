unit UManProdutoGrade;

interface

uses
  System.SysUtils, System.Variants, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons, cxTextEdit, cxDBEdit,
  Vcl.Mask, JvDBControls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, JvExMask, JvToolEdit, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ExtCtrls, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, JvBaseEdits, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView,
  cxGrid;

type
  TFrmManProdutoGrade = class(TFrmManPadrao)
    grpProduto: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtPRDG_PRODUTO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    grpUnidade: TGroupBox;
    lbl40: TLabel;
    btnAlterarGrade: TSpeedButton;
    btnIncluirGrade: TSpeedButton;
    btnPesquisarGrade: TSpeedButton;
    lbl3: TLabel;
    dbedtPRDG_REFERENCIA: TcxDBTextEdit;
    dbcbbPRDG_GRADE: TJvDBComboEdit;
    edtDescricaoGrade: TcxTextEdit;
    lbl44: TLabel;
    dbedtPRDG_PRECO_VENDA: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnIncluirGradeClick(Sender: TObject);
    procedure btnAlterarGradeClick(Sender: TObject);
    procedure dbcbbPRDG_GRADEButtonClick(Sender: TObject);
    procedure dbcbbPRDG_GRADEExit(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosGrade;
    procedure AjustarcontrolesTela(pSituacao: string);
  public
    { Public declarations }
  end;

var
  FrmManProdutoGrade: TFrmManProdutoGrade;

implementation

{$R *.dfm}

uses UDMProduto, UClassProduto, UClassGlobal, UDMGrade, UntPesquisar, UManGrade,
  UClassGrade;

procedure TFrmManProdutoGrade.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
    dbcbbPRDG_GRADE.SetFocus;
  CarregarDadosGrade;
end;

procedure TFrmManProdutoGrade.btnAlterarGradeClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMProduto.fdqryTB_PRODUTO_GRADEPRDG_GRADE.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMProduto.fdqryTB_PRODUTO_GRADEPRDG_GRADE.AsInteger;
    try
      FrmManGrade := TFrmManGrade.Create(Self, 'A', vAberturaProduto);
      FrmManGrade.ShowModal;
    finally
      FrmManGrade.Release;
    end;
  finally
    dbcbbPRDG_GRADE.SetFocus;
  end;
  DMGrade.fdqryLISTA_GRADE.Refresh;
end;

procedure TFrmManProdutoGrade.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' na Grade?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroProdGrade('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoGrade.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Grade do produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroProdGrade('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoGrade.btnIncluirGradeClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  vAberturaProduto.pInteger01 := 0;
  try
    FrmManGrade := TFrmManGrade.Create(Self, 'I', vAberturaProduto);
    FrmManGrade.ShowModal;
  finally
    FrmManGrade.Release;
  end;
  DMGrade.fdqryLISTA_GRADE.Refresh;
end;

procedure TFrmManProdutoGrade.CarregarDadosGrade;
var
  vGrade: TGrade;
begin
  if (dbcbbPRDG_GRADE.Text = EmptyStr) then
    Exit;
  vGrade := UClassGrade.RetornarDadosGrade(DMProduto.fdqryTB_PRODUTO_GRADEPRDG_GRADE.AsInteger);
  edtDescricaoGrade.Text := vGrade.GraDescricao;
  try
    edtDescricaoGrade.Text := vGrade.GraDescricao;
  finally
    FreeAndNil(vGrade);
  end;
end;

procedure TFrmManProdutoGrade.dbcbbPRDG_GRADEButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMGrade.fdqryLISTA_GRADE, 600, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Grade de Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProduto.fdqryTB_PRODUTO_GRADEPRDG_GRADE.AsInteger := DMGrade.fdqryLISTA_GRADEGRA_ID.AsInteger;
        CarregarDadosGrade;
      end
      else
        dbcbbPRDG_GRADE.SetFocus;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoGrade.dbcbbPRDG_GRADEExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosGrade;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoGrade.FormShow(Sender: TObject);
begin
  inherited;
  try
    if (Acao = 'I') then
      TGlobal.GetInstance.VerificarRegistrosDemo('TB_GRADE', 'gra_empresa');
    UClassProduto.IniciarCadastroProdGrade(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTO_GRADEPRDG_PRODUTO.AsInteger;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManProdutoGrade.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'GRADE', DMProduto.fdqryTB_PRODUTO_GRADEPRDG_GRADE.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbcbbPRDG_GRADE.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.

