unit UManHospedagemProduto;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxMemo,
  cxDBEdit, cxMaskEdit, cxSpinEdit, cxTimeEdit, JvToolEdit, JvDBControls,
  JvBaseEdits, cxTextEdit, Vcl.Mask, JvExMask, UDMHospedagem, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, Vcl.Menus, cxButtons, dxSkinWXI, dxUIAClasses;

type
  TFrmManHospedagemProduto = class(TFrmManPadrao)
    lbl2: TLabel;
    lbl3: TLabel;
    btnAlterarProduto: TSpeedButton;
    btnIncluirProduto: TSpeedButton;
    dbedtHPRD_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    lbl20: TLabel;
    dbedtHHOS_SEQUENCIA: TcxDBTextEdit;
    lbl5: TLabel;
    lbl6: TLabel;
    dbedtHPRD_QUANTIDADE: TJvDBCalcEdit;
    dbedtHPRD_VALOR_UNITARIO: TJvDBCalcEdit;
    Label5: TLabel;
    Label6: TLabel;
    dbedtHPRD_DATA: TJvDBDateEdit;
    dbedtHPRD_HORA: TcxDBTimeEdit;
    Label1: TLabel;
    dbedtHPRD_VALOR_TOTAL: TJvDBCalcEdit;
    Label13: TLabel;
    Label14: TLabel;
    Label17: TLabel;
    dbedtHHOS_USUARIO: TcxDBTextEdit;
    edtNomeUsuarioBloqueio: TcxTextEdit;
    dbedtHPRD_DT_LANCAMENTO: TcxDBTextEdit;
    grpObservacao: TGroupBox;
    dbmmoHPRD_OBSERVACAO: TcxDBMemo;
    procedure dbedtHPRD_PRODUTOButtonClick(Sender: TObject);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure dbedtHPRD_PRODUTOExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtHPRD_QUANTIDADEExit(Sender: TObject);
    procedure dbedtHPRD_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela;
    procedure CarregarDadosProduto;
    procedure CarregarDadosUsuario;
    procedure CalculaTotalItem;
  public
    { Public declarations }
  end;

var
  FrmManHospedagemProduto: TFrmManHospedagemProduto;

implementation

uses
  UDMProduto, UClassProduto, UntPesquisar, UFrmPesquisarProduto, UClassGlobal, UManProduto, UClassHospedagem, UDMUsuario, UClassUsuario;

{$R *.dfm}

procedure TFrmManHospedagemProduto.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  CarregarDadosProduto;
  CarregarDadosUsuario;
end;

procedure TFrmManHospedagemProduto.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_PRODUTO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_PRODUTO.AsInteger;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      if (FrmManProduto.ShowModal = mrOk) then
      begin
        CarregarDadosProduto;
      end;
    finally
      FrmManProduto.Release;
    end;
  finally
    dbedtHPRD_QUANTIDADE.SetFocus
  end;
end;

procedure TFrmManHospedagemProduto.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão') + ' inclusão do Produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    UClassHospedagem.FinalizarCadastroProdutos('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSP_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagemProduto.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Produto?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassHospedagem.FinalizarCadastroProdutos('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSP_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagemProduto.btnIncluirProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  try
    vAberturaProduto.pInteger01 := 0;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    dbedtHPRD_PRODUTO.SetFocus
  end;
end;

procedure TFrmManHospedagemProduto.CalculaTotalItem;
begin
  DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_SUB_TOTAL.AsCurrency := TGlobal.GetInstance.Arredondar(DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_QUANTIDADE.AsFloat *
                                                                DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_VALOR_UNITARIO.AsCurrency, 2);
  DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_VALOR_TOTAL.AsCurrency := DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_SUB_TOTAL.AsCurrency;
end;

procedure TFrmManHospedagemProduto.CarregarDadosProduto;
var
  vProduto: TProduto;
  vValorPromQtde: Currency;
begin
  edtDescricaoProduto.Clear;
  if (dbedtHPRD_PRODUTO.Text = EmptyStr) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_PRODUTO.AsInteger);
  try
    edtDescricaoProduto.Text := vProduto.PrdDescricao;

    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_PRODUTO.Clear;
        dbedtHPRD_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_PRODUTO.Clear;
        edtDescricaoProduto.Clear;
        dbedtHPRD_PRODUTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;

      edtDescricaoProduto.Text      := vProduto.PrdDescricao;
      DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_UNIDADE.AsString       := vProduto.PrdUNVenda;
      DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_VALOR_UNITARIO.AsFloat := vProduto.PrdPrecoVenda;

      dbedtHPRD_PRODUTO.Enabled := False;
    end;
  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManHospedagemProduto.CarregarDadosUsuario;
var
  vUsuario: TUsuario;
begin
  edtNomeUsuarioBloqueio.Clear;
  if (dbedtHHOS_USUARIO.Text = EmptyStr) then
    Exit;
  vUsuario := UClassUsuario.RetornarDadosUsuario(DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_USUARIO.AsInteger);
  try
    edtNomeUsuarioBloqueio.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TFrmManHospedagemProduto.dbedtHPRD_PRODUTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassProduto.FiltrarQueryPesquisaProduto(EmptyStr);
    Application.CreateForm(TFrmPesquisarProdutos, FrmPesquisarProdutos);
    try
      FrmPesquisarProdutos.vTipoEstoque := 'R';
      if (FrmPesquisarProdutos.ShowModal = mrOk) then
      begin
        DMHospedagem.fdqryTB_HOSP_PRODUTOHPRD_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
        dbedtHPRD_QUANTIDADE.SetFocus;
      end
      else
        dbedtHPRD_PRODUTO.SetFocus;
    finally
      FrmPesquisarProdutos.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagemProduto.dbedtHPRD_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
    CalculaTotalItem;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSP_PRODUTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManHospedagemProduto.dbedtHPRD_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtHPRD_PRODUTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtHPRD_PRODUTOButtonClick(Sender);
end;

procedure TFrmManHospedagemProduto.dbedtHPRD_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  CalculaTotalItem;
end;

procedure TFrmManHospedagemProduto.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.IniciarCadastroProdutos(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtHPRD_PRODUTO.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSP_PRODUTO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TFrmManHospedagemProduto.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
