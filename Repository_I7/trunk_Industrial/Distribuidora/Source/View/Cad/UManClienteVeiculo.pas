unit UManClienteVeiculo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxTextEdit, cxDBEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase,
  ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls;

type
  TfrmManClienteVeiculo = class(TFrmManPadrao)
    grpItem: TGroupBox;
    lbl2: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    lbl8: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    dbedtCLIV_VEICULO: TJvDBComboEdit;
    lbl1: TLabel;
    lbl6: TLabel;
    edtAnoFabricacao: TcxTextEdit;
    edtAnoModelo: TcxTextEdit;
    edtMarca: TcxTextEdit;
    edtModelo: TcxTextEdit;
    edtCor: TcxTextEdit;
    edtPlaca: TcxTextEdit;
    edtDescricao: TcxTextEdit;
    btnIncluirLigacao: TSpeedButton;
    btnAlterarLigacao: TSpeedButton;
    procedure dbedtCLIV_VEICULOButtonClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure dbedtCLIV_VEICULOExit(Sender: TObject);
    procedure btnIncluirLigacaoClick(Sender: TObject);
    procedure btnAlterarLigacaoClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosVeiculo;
    procedure AjustarcontrolesTela(pSituacao: string);
    function ValidarCampos(var mensagem: string): Boolean;
  public
    { Public declarations }
  end;

var
  frmManClienteVeiculo: TfrmManClienteVeiculo;

implementation

uses
  UDMVeiculo, UDMCliente, UClassGlobal, UntPesquisar, UClassVeiculo, UClassCliente, UManVeiculo;

{$R *.dfm}

procedure TfrmManClienteVeiculo.AjustarcontrolesTela(pSituacao: string);
begin
  if (pSituacao = 'SHOW') then
  begin
    pnlDados.Enabled := True;
    pnlDadosPrincipais.Enabled := True;
    grpItem.Enabled := (Acao = 'I') or (Acao = 'A');
    pgcManutencao.ActivePage := tsDadosPrincipais;
    if (Acao = 'I') then
      dbedtCLIV_VEICULO.SetFocus;
    CarregarDadosVeiculo;
  end
end;

procedure TfrmManClienteVeiculo.btnAlterarLigacaoClick(Sender: TObject);
var
  vAberturaLigacao: TParametro;
begin
  inherited;
  ActiveControl := nil;

  if (not (DMCliente.fdqryTB_CLI_VEICULOCLIV_VEICULO.AsInteger > 0))then
    Exit;

  vAberturaLigacao.pInteger01 := DMCliente.fdqryTB_CLI_VEICULOCLIV_VEICULO.AsInteger;
  try
    frmManVeiculo := TfrmManVeiculo.Create(Self, 'A', vAberturaLigacao);
    frmManVeiculo.ShowModal;
  finally
    frmManVeiculo.Release;
  end;
  DMVeiculo.fdqryTB_VEICULO.Refresh;
  CarregarDadosVeiculo;

end;

procedure TfrmManClienteVeiculo.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') and (MessageDlg('Deseja cancelar Inclusão do Veículo?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCliente.FinalizarCadastroVeiculo('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLI_VEICULO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteVeiculo.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Veículo?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassCliente.FinalizarCadastroVeiculo('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryTB_CLI_VEICULO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteVeiculo.btnIncluirLigacaoClick(Sender: TObject);
var
  vAbertura: TParametro;
begin
  inherited;
  vAbertura.pInteger01 := 0;
  try
    frmManVeiculo := TfrmManVeiculo.Create(Self, 'I', vAbertura);
    frmManVeiculo.ShowModal;
  finally
    frmManVeiculo.Release;
  end;
end;

procedure TfrmManClienteVeiculo.CarregarDadosVeiculo;
var
  vVeiculo : TVeiculo;
begin
  edtAnoFabricacao.Clear;
  edtAnoModelo.Clear;
  edtMarca.Clear;
  edtModelo.Clear;
  edtCor.Clear;
  edtPlaca.Clear;
  edtDescricao.Clear;

  if not(DMCliente.fdqryTB_CLI_VEICULOCLIV_VEICULO.AsInteger > 0) then
    Exit;

  vVeiculo := UClassVeiculo.RetornarDadosVeiculo(DMCliente.fdqryTB_CLI_VEICULOCLIV_VEICULO.AsInteger);
  try
//    if (Acao = 'I') or (Acao = 'A') then
//    begin
      if (vVeiculo.VeiId = 0) then
      begin
        DMCliente.fdqryTB_CLI_VEICULOCLIV_VEICULO.Clear;
        edtAnoFabricacao.Clear;
        edtAnoModelo.Clear;
        edtMarca.Clear;
        edtModelo.Clear;
        edtCor.Clear;
        edtPlaca.Clear;
        edtDescricao.Clear;
        dbedtCLIV_VEICULO.SetFocus;
        raise Exception.Create('Veículo informada não existe.');
      end;

      if (vVeiculo.VeiStatus = 'I') then
      begin
        DMCliente.fdqryTB_CLI_VEICULOCLIV_VEICULO.Clear;
        edtAnoFabricacao.Clear;
        edtAnoModelo.Clear;
        edtMarca.Clear;
        edtModelo.Clear;
        edtCor.Clear;
        edtPlaca.Clear;
        edtDescricao.Clear;
        dbedtCLIV_VEICULO.SetFocus;
        raise Exception.Create('Veículo INATIVO não pode ser informado.');
      end;

      edtAnoFabricacao.Text := FormatFloat('####', vVeiculo.VeiAnoFab);
      edtAnoModelo.Text := FormatFloat('####', vVeiculo.VeiAnoModelo);
      edtMarca.Text := vVeiculo.VeiMarca;
      edtModelo.Text := vVeiculo.VeiModelo;
      edtCor.Text := vVeiculo.VeiCor;
      edtPlaca.Text := vVeiculo.VeiPlaca;
      edtDescricao.Text := vVeiculo.VeiDescricao;
//    end;
  finally
    FreeAndNil(vVeiculo);
  end;
end;

procedure TfrmManClienteVeiculo.dbedtCLIV_VEICULOButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassVeiculo.RetornarQueryPesquisa, 1200, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Veículo';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMCliente.fdqryTB_CLI_VEICULOCLIV_VEICULO.AsInteger := DMVeiculo.fdqryPESQUISA_VEICULOVEI_ID.AsInteger;
        CarregarDadosVeiculo;
      end
      else
        dbedtCLIV_VEICULO.SetFocus;
    finally
      FrmPesquisar.Release;
      DMVeiculo.fdqryPESQUISA_VEICULO.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManClienteVeiculo.dbedtCLIV_VEICULOExit(Sender: TObject);
var
  pClienteVeiculo: Integer;
  vCliente: TCliente;
begin
  inherited;
  try
    pClienteVeiculo := UClassCliente.VerificaSeExisteVeiculoVinculado(DMCliente.fdqryTB_CLI_VEICULOCLIV_VEICULO.AsInteger);

    if (pClienteVeiculo > 0) then
    begin
      if (pClienteVeiculo <> DMCliente.fdqryTB_CLIENTECLI_ID.AsInteger) then
      begin
        vCliente := UClassCliente.RetornarDadosCliente(pClienteVeiculo);

        try
           MessageDlg('Este veículo está vinculado ao cliente' +
                      sLineBreak +
                      IntToStr(vCliente.CliId) + ' - ' + vCliente.CliRSocialNome, mtWarning, [mbOK], 0);
        finally
          FreeAndNil(vCliente)
        end;

        dbedtCLIV_VEICULO.SetFocus;
        Exit;
      end;
    end;

    CarregarDadosVeiculo;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManClienteVeiculo.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassCliente.IniciarCadastroVeiculo(Acao, ParametroAbertura);
    AjustarcontrolesTela('SHOW');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMCliente.fdqryLISTA_CLI_VEICULO), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

function TfrmManClienteVeiculo.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(DMCliente.fdqryTB_CLI_VEICULOCLIV_VEICULO.AsInteger > 0) then
  begin
    mensagem := 'VEÍCULO não pode ser VAZIO - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCLIV_VEICULO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
