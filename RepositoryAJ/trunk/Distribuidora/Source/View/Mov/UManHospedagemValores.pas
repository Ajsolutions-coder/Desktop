unit UManHospedagemValores;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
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
  dxSkinXmas2008Blue, cxTextEdit, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit,
  JvDBControls, cxDBEdit, Vcl.Buttons, cxStyles, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.ExtCtrls, JvBaseEdits, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, cxButtons;

type
  TfrmManHospedagemValores = class(TFrmManPadrao)
    grpReserva: TGroupBox;
    lbl2: TLabel;
    dbedtHOSV_DATA_VALOR: TJvDBDateEdit;
    grpCabecalho: TGroupBox;
    lbl20: TLabel;
    lbl17: TLabel;
    lbl1: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    btnIncluirConvenio: TSpeedButton;
    btnAlterarConvenio: TSpeedButton;
    Label5: TLabel;
    dbedtHOS_ID: TcxDBTextEdit;
    dbedtHOS_APARTAMENTO: TJvDBComboEdit;
    edtDescricaoApto: TcxTextEdit;
    edtTipoApto: TcxTextEdit;
    edtNomeCliente: TcxTextEdit;
    dbedtHOS_CLIENTE: TJvDBComboEdit;
    edtNomeConvenio: TcxTextEdit;
    dbedtHOS_CONVENIO: TJvDBComboEdit;
    dbedtHOSV_QTDE_HOSPEDE: TJvDBCalcEdit;
    Label23: TLabel;
    Label18: TLabel;
    btnPesquisaTabPreco: TSpeedButton;
    dbedtHOSV_NOVO_VALOR: TJvDBCalcEdit;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnPesquisaTabPrecoClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure AjustarControlesTela;
    procedure CarregarDadosApto;
    procedure CarregarDadosCliente;

  public
    { Public declarations }
  end;

var
  frmManHospedagemValores: TfrmManHospedagemValores;

implementation

uses
  UDMHospedagem, UDMTipoApto, UClassTipoApto , UDMApto, UClassApto, UClassCliente, UClassHospedagem, UClassGlobal, UntPesquisar, UDMTabelaPrecoApto, UClassTabelaPrecoApto;

{$R *.dfm}

{ TfrmManHospedagemValores }

procedure TfrmManHospedagemValores.AjustarControlesTela;
begin
  pnlDados.Enabled := True;
  pgcManutencao.ActivePage := tsDadosPrincipais;
  pnlDadosPrincipais.Enabled := (Acao = 'I') or (Acao = 'A');
  CarregarDadosApto;
  CarregarDadosCliente;
end;

procedure TfrmManHospedagemValores.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar ' + TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão') + ' dos Valores?', mtConfirmation, mbYesNo, 0) = mrNo)) then
      Exit;

    UClassHospedagem.FinalizarCadastroValores('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSP_VALORES), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManHospedagemValores.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    if (((Acao = 'I') or (Acao = 'A')) and not(DMHospedagem.fdqryTB_HOSP_VALORESHOSV_NOVO_VALOR.AsInteger > 0)) then
    begin
      MessageDlg('Valor da Diária deve ser informado! - VERIFIQUE', mtWarning, [mbOK], 0);
      pgcManutencao.ActivePage := tsDadosPrincipais;
      btnPesquisaTabPrecoClick(Self);
      Exit;
    end;

    if ((Acao = 'E')and (MessageDlg('Deseja excluir o Valor?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassHospedagem.FinalizarCadastroValores('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSP_VALORES), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManHospedagemValores.btnPesquisaTabPrecoClick(Sender: TObject);
begin
  inherited;
  FrmPesquisar := TFrmPesquisar.Create(Self, UClassTabelaPrecoApto.RetornaQueryPesquisa(ParametroAbertura.pInteger02,
                                                                                        DMHospedagem.fdqryLISTA_HOSP_HOSPEDEQTDE_HOSPEDES.AsInteger), 900, 600);
  FrmPesquisar.Caption := Self.Caption + 'Tabela de Preço';
  try
    if frmPesquisar.ShowModal = mrOk then
    begin
      DMHospedagem.fdqryTB_HOSP_VALORESHOSV_NOVO_VALOR.AsCurrency := DMTabelaPrecoApto.fdqryPESQUISA_TAB_PRECOTPA_VALOR.AsCurrency;
      DMHospedagem.fdqryTB_HOSP_VALORESHOSV_QTDE_HOSPEDE.AsInteger := DMTabelaPrecoApto.fdqryPESQUISA_TAB_PRECOTPA_QTDE_HOSPEDES.AsInteger;
    end;
  finally
    FrmPesquisar.Release;
    UClassCliente.FecharQueryPesquisa;
  end;
end;

procedure TfrmManHospedagemValores.CarregarDadosApto;
var
  vApto: TApto;
  vTipoApto: TTipoApto;
begin
  edtDescricaoApto.Clear;
  edtTipoApto.Clear;
  if (dbedtHOS_APARTAMENTO.Text = EmptyStr) then
    Exit;
  vApto := UClassApto.RetornaDadosApto(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_APARTAMENTO.AsInteger);
  edtDescricaoApto.Text := vApto.PAptoDesc;
  vTipoApto := UClassTipoApto.RetornaDadosTipoApto(vApto.PAptoTipo);
  edtTipoApto.Text := vTipoApto.PTipoDesc;
end;

procedure TfrmManHospedagemValores.CarregarDadosCliente;
var
  vCliente: TCliente;
begin
  edtNomeCliente.Clear;
  if (DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsString = EmptyStr) then
  begin
    edtNomeCliente.Clear;
    Exit;
  end;
  vCliente := UClassCliente.RetornarDadosCliente(DMHospedagem.fdqryTB_HOSPEDAGEMHOS_CLIENTE.AsInteger);
  try
    edtNomeCliente.Text := vCliente.CliRSocialNome;
  finally
    FreeAndNil(vCliente);
  end;
end;


procedure TfrmManHospedagemValores.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassHospedagem.IniciarCadastroValores(Acao, ParametroAbertura);
    AjustarControlesTela();
    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtHOSV_DATA_VALOR.SetFocus;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMHospedagem.fdqryTB_HOSP_VALORES), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TfrmManHospedagemValores.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(DMHospedagem.fdqryTB_HOSP_VALORESHOSV_DATA_VALOR.AsDateTime > 0) then
  begin
    mensagem := 'Data do novo valor deve ser informado! - VERIFIQUE';
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtHOSV_DATA_VALOR.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
