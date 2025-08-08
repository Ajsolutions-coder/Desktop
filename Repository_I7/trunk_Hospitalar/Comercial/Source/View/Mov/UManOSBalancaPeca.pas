unit UManOSBalancaPeca;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxContainer, cxEdit, JvBaseEdits, JvDBControls, cxTextEdit, Vcl.Mask,
  JvExMask, JvToolEdit, cxDBEdit, UDMOsBalanca, UClassOSBalanca, UClassGlobal,
  UClassProduto, UntPesquisar, UDMProduto, UManProduto, dxSkinsCore,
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
  dxSkinXmas2008Blue;

type
  TFrmManOSBalancaPeca = class(TFrmManPadrao)
    lbl1: TLabel;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl22: TLabel;
    dbedtOSP_SEQUENCIA: TcxDBTextEdit;
    dbedtOSP_PRODUTO: TJvDBComboEdit;
    edtDescricaoProduto: TcxTextEdit;
    dbedtOSP_QUANTIDADE: TJvDBCalcEdit;
    dbedtOSP_VALOR_UNITARIO: TJvDBCalcEdit;
    dbedtOSP_VALOR_TOTAL: TJvDBCalcEdit;
    btnIncluirProduto: TSpeedButton;
    btnAlterarProduto: TSpeedButton;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtOSP_PRODUTOExit(Sender: TObject);
    procedure dbedtOSP_PRODUTOButtonClick(Sender: TObject);
    procedure dbedtOSP_PRODUTOKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnIncluirProdutoClick(Sender: TObject);
    procedure btnAlterarProdutoClick(Sender: TObject);
    procedure dbedtOSP_QUANTIDADEExit(Sender: TObject);
    procedure dbedtOSP_VALOR_UNITARIOExit(Sender: TObject);
    procedure dbedtOSP_VALOR_TOTALExit(Sender: TObject);
  private
    { Private declarations }
    procedure AjustarControleTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosProduto();
  public
    { Public declarations }
  end;

var
  FrmManOSBalancaPeca: TFrmManOSBalancaPeca;

implementation

{$R *.dfm}

procedure TFrmManOSBalancaPeca.AjustarControleTela(pSituacao: string);
begin

end;

procedure TFrmManOSBalancaPeca.btnAlterarProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  ActiveControl := nil;
  try
    if (not (DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_PRODUTO.AsInteger > 0))then
      Exit;
    vAberturaProduto.pInteger01 := DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_PRODUTO.AsInteger;
    try
      FrmManProduto := TFrmManProduto.Create(Self, 'A', vAberturaProduto);
      FrmManProduto.ShowModal;
    finally
      FrmManProduto.Release;
    end;
  finally
    if (dbedtOSP_PRODUTO.Enabled) then
      dbedtOSP_PRODUTO.SetFocus;
  end;
end;

procedure TFrmManOSBalancaPeca.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão da Peça na Ordem de Serviço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassOSBalanca.FinalizarCadastroItem('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA_PECA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalancaPeca.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Peça da Ordem de Serviço?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassOSBalanca.FinalizarCadastroItem('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA_PECA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalancaPeca.btnIncluirProdutoClick(Sender: TObject);
var
  vAberturaProduto: TParametro;
begin
  inherited;
  vAberturaProduto.pInteger01 := 0;
  try
    FrmManProduto := TFrmManProduto.Create(Self, 'I', vAberturaProduto);
    FrmManProduto.ShowModal;
  finally
    FrmManProduto.Release;
  end;
end;

procedure TFrmManOSBalancaPeca.CarregarDadosProduto;
var
  vObjProduto: TProduto;
begin
  edtDescricaoProduto.Clear;
  if not(DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_PRODUTO.AsInteger > 0) then
    Exit;
  vObjProduto := UClassProduto.RetornarDadosProduto(DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_PRODUTO.AsInteger);
  try
    if (Acao = 'I') then
    begin
      if (vObjProduto.PrdID = 0) then
      begin
        DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_PRODUTO.Clear;
        dbedtOSP_PRODUTO.SetFocus;
        raise Exception.Create('Produto informado não cadastrado');
      end;
      if (vObjProduto.PrdStatus = 'I') then
      begin
        DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_PRODUTO.Clear;
        dbedtOSP_PRODUTO.SetFocus;
        raise Exception.Create('Produto com status Inativo não pode ser informado');
      end;
      DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_VALOR_UNITARIO.AsCurrency := vObjProduto.PrdPrecoVenda;
    end;
    edtDescricaoProduto.Text := vObjProduto.PrdDescricao;
  finally
    FreeAndNil(vObjProduto);
  end;
end;

procedure TFrmManOSBalancaPeca.dbedtOSP_PRODUTOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassProduto.RetornarQueryPesquisa(True, True, True), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Produtos';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_PRODUTO.AsInteger := DMProduto.fdqryPESQUISA_PRODUTOPRD_ID.AsInteger;
        CarregarDadosProduto;
        dbedtOSP_QUANTIDADE.SetFocus;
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

procedure TFrmManOSBalancaPeca.dbedtOSP_PRODUTOExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosProduto;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA_PECA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalancaPeca.dbedtOSP_PRODUTOKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  inherited;
  if ((dbedtOSP_PRODUTO.Text = EmptyStr) and (key = VK_RETURN)) then
    dbedtOSP_PRODUTOButtonClick(Sender);
end;

procedure TFrmManOSBalancaPeca.dbedtOSP_QUANTIDADEExit(Sender: TObject);
begin
  inherited;
  try
    UClassOSBalanca.CalcularOSBalancaPeca;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA_PECA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalancaPeca.dbedtOSP_VALOR_TOTALExit(Sender: TObject);
begin
  inherited;
  try
    UClassOSBalanca.CalcularValorUnitario;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA_PECA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalancaPeca.dbedtOSP_VALOR_UNITARIOExit(Sender: TObject);
begin
  inherited;
  try
    UClassOSBalanca.CalcularOSBalancaPeca;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA_PECA), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOSBalancaPeca.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassOSBalanca.IniciarCadastroItem(Acao, ParametroAbertura);
    ParametroAbertura.pInteger02 := DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_SEQUENCIA.AsInteger;
    AjustarControleTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOSBalanca.fdqryTB_OS_BALANCA_PECA), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TFrmManOSBalancaPeca.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'PRODUTO', DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_PRODUTO.AsString)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtOSP_PRODUTO.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_QUANTIDADE.AsFloat <= 0) then
  begin
    mensagem := 'QUANTIDADE não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtOSP_QUANTIDADE.SetFocus;
    Result := False;
    Exit;
  end;
  if (DMOSBalanca.fdqryTB_OS_BALANCA_PECAOSP_VALOR_TOTAL.AsCurrency <= 0) then
  begin
    mensagem := 'VALOR não pode ser menor ou igual a zero - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
