unit UManProdutoEnvasamento;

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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  JvExStdCtrls, JvCombobox, JvDBCombobox, cxTextEdit, Vcl.Mask, JvExMask,
  JvToolEdit, JvDBControls, cxDBEdit, JvBaseEdits;

type
  TFrmManProdutoEnvasamento = class(TFrmManPadrao)
    pgc1: TPageControl;
    C1: TTabSheet;
    pnl1: TPanel;
    grpProduto: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    dbedtPRDC_PRODUTO: TcxDBTextEdit;
    dbedtPRD_DESCRICAO: TcxDBTextEdit;
    grpUnidade: TGroupBox;
    lbl40: TLabel;
    lbl3: TLabel;
    lbl8: TLabel;
    lbl10: TLabel;
    edtPRDE_PRODUTO_ENVASAMENTO: TJvDBComboEdit;
    edtDescricaoEnvasamento: TcxTextEdit;
    edtPRDE_QUANTIDADE: TJvDBCalcEdit;
    edtUnEnvasamento: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure edtPRDE_PRODUTO_ENVASAMENTOButtonClick(Sender: TObject);
    procedure edtPRDE_PRODUTO_ENVASAMENTOExit(Sender: TObject);
    procedure edtPRDE_PRODUTO_ENVASAMENTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosEnvasamento;
    procedure AjustarcontrolesTela(pSituacao: string);

  public
    { Public declarations }
  end;

var
  FrmManProdutoEnvasamento: TFrmManProdutoEnvasamento;

implementation

{$R *.dfm}

uses UDMProduto, UClassProduto, UClassGlobal, UntPesquisar;

procedure TFrmManProdutoEnvasamento.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') and ((Acao = 'I') or (Acao = 'A')) then
    edtPRDE_PRODUTO_ENVASAMENTO.SetFocus;
end;

procedure TFrmManProdutoEnvasamento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' no Envasamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroEnvasamento('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_GRADE), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoEnvasamento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir este Envasamento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassProduto.FinalizarCadastroEnvasamento('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_ENVASAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoEnvasamento.CarregarDadosEnvasamento;
var
  vProduto: TProduto;
begin
  edtDescricaoEnvasamento.Clear;

  if (edtPRDE_PRODUTO_ENVASAMENTO.Text = EmptyStr) then
    Exit;

  vProduto := UClassProduto.RetornarDadosProduto(DMProduto.fdqryTB_PRODUTO_ENVASAMENTOPRDE_PRODUTO_ENVASAMENTO.AsInteger);

  try
    if (Acao = 'I') then
    begin
      if (vProduto.PrdID = 0) then
      begin
        DMProduto.fdqryTB_PRODUTO_ENVASAMENTOPRDE_PRODUTO_ENVASAMENTO.Clear;
        edtDescricaoEnvasamento.Clear;
        edtPRDE_PRODUTO_ENVASAMENTO.SetFocus;
        raise Exception.Create('Produto informado não existe.');
      end;
      if (vProduto.PrdStatus = 'I') then
      begin
        DMProduto.fdqryTB_PRODUTO_ENVASAMENTOPRDE_PRODUTO_ENVASAMENTO.Clear;
        edtDescricaoEnvasamento.Clear;
        edtPRDE_PRODUTO_ENVASAMENTO.SetFocus;
        raise Exception.Create('Produto INATIVO não pode ser informada na Nota Fiscal.');
      end;
       DMProduto.fdqryTB_PRODUTO_ENVASAMENTOPRDE_TIPO_PRODUTO.AsString := vProduto.PrdTipoProduto;
       //DMProduto.fdqryTB_PRODUTO_ENVASAMENTOPRDE_UNIDADE.AsString      := vProduto.PrdUNVenda;
    end;
    edtDescricaoEnvasamento.Text := vProduto.PrdDescricao;
    edtUnEnvasamento.Text        := vProduto.PrdUNVenda;

  finally
    FreeAndNil(vProduto);
  end;
end;

procedure TFrmManProdutoEnvasamento.edtPRDE_PRODUTO_ENVASAMENTOButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProduto.fdqryTB_PRODUTO_ENVASAMENTOPRDE_PRODUTO_ENVASAMENTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosEnvasamento;
      end;
    finally
      FrmPesquisar.Release;
      UClassProduto.FecharQueryPesquisa
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoEnvasamento.edtPRDE_PRODUTO_ENVASAMENTOExit(
  Sender: TObject);
begin
  inherited;
  try
    CarregarDadosEnvasamento;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_ENVASAMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManProdutoEnvasamento.edtPRDE_PRODUTO_ENVASAMENTOKeyDown(
  Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if (Key = VK_RETURN) and (edtPRDE_PRODUTO_ENVASAMENTO.text = EmptyStr) then
    edtPRDE_PRODUTO_ENVASAMENTOButtonClick(self);
end;

procedure TFrmManProdutoEnvasamento.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassProduto.IniciarCadastroEnvasamento(Acao, ParametroAbertura);
    ParametroAbertura.pInteger01 := DMProduto.fdqryTB_PRODUTO_ENVASAMENTOPRDE_PRODUTO.AsInteger;
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProduto.fdqryTB_PRODUTO_ENVASAMENTO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManProdutoEnvasamento.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'ENVASAMENTO', DMProduto.fdqryTB_PRODUTO_ENVASAMENTOPRDE_PRODUTO_ENVASAMENTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    edtPRDE_PRODUTO_ENVASAMENTO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
