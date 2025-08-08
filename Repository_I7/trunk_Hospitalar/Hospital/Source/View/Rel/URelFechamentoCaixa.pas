unit URelFechamentoCaixa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, JvToolEdit, Vcl.Mask, JvExMask,
  cxTextEdit, JvExStdCtrls, JvCombobox, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmRelFechamentoCaixa = class(TFrmRelPadrao)
    pnlTopo: TPanel;
    grpStatus: TGroupBox;
    cbbStatus: TJvComboBox;
    grpFechamento: TGroupBox;
    edtFechamento: TcxTextEdit;
    grpPerido: TGroupBox;
    lbl1: TLabel;
    lbl2: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpSistema: TGroupBox;
    cbbSistema: TJvComboBox;
    pnlCaixa: TPanel;
    grpCaixa: TGroupBox;
    edtCaixa: TJvComboEdit;
    edtDescricaoCaixa: TcxTextEdit;
    pnlUsuario: TPanel;
    grpProduto: TGroupBox;
    edtUsuario: TJvComboEdit;
    edtNomeUsuario: TcxTextEdit;
    procedure edtCaixaExit(Sender: TObject);
    procedure edtUsuarioButtonClick(Sender: TObject);
    procedure edtUsuarioExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
    procedure CarregarDadosCaixa();
    procedure CarregarDadosUsuario();
    procedure PreencherFiltros();
    procedure ImprimirRelatorio;
  public
    { Public declarations }
  end;

var
  FrmRelFechamentoCaixa: TFrmRelFechamentoCaixa;
  vLinha: Integer;
  vSistema, vStatus, vFiltro, vCaixa, vUsuario, vFechamento: string;
  vDataInicial, vDataFinal: TDate;

implementation

{$R *.dfm}

uses UClassGlobal, UClassUsuario, UntPesquisar, UDMUsuario,
  UClassFechamentoCaixa, UDMFechamentoCaixa;

procedure TFrmRelFechamentoCaixa.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros; //Preencho as variaveis necessarias
    try
      UClassFechamentoCaixa.AbrirQueryRelatorioFechamento(vSistema, vStatus, vFechamento, vCaixa, vUsuario, vDataInicial, vDataFinal);
      if (DMFechamentoCaixa.fdqryRel_Fechamento_Caixa.RecordCount > 0) then
        ImprimirRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtError, [mbOK], 0);
    finally
      UClassFechamentoCaixa.FecharQueryRelatorioFechamento;;
    end;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelFechamentoCaixa.CarregarDadosCaixa;
begin
end;

procedure TFrmRelFechamentoCaixa.CarregarDadosUsuario;
var
  vUsuario: TUsuario;
begin
  edtNomeUsuario.Clear;
  if (edtUsuario.Text = EmptyStr) then
    Exit;

  vUsuario := UClassUsuario.RetornarDadosUsuario(StrToInt(edtUsuario.Text));
  try
    if (vUsuario.UsuId = 0) then
    begin
      edtUsuario.Clear;
      edtUsuario.SetFocus;
      raise Exception.Create('Usuário informado não existe.');
    end;
    edtNomeUsuario.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TFrmRelFechamentoCaixa.edtCaixaExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosCaixa;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelFechamentoCaixa.edtUsuarioButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMUsuario.fdqryPESQUISA_USUARIO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Usuários';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtUsuario.Text := DMUsuario.fdqryPESQUISA_USUARIOUSU_ID.AsString;
      CarregarDadosUsuario;
      edtUsuario.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelFechamentoCaixa.edtUsuarioExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosUsuario;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelFechamentoCaixa.ImprimirRelatorio;
begin

end;

procedure TFrmRelFechamentoCaixa.PreencherFiltros;
begin
  vSistema    := EmptyStr;
  vStatus     := EmptyStr;
  vCaixa      := EmptyStr;
  vUsuario    := EmptyStr;
  vFechamento := EmptyStr;
  vFiltro     := EmptyStr;

  //Alimento as datas
  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;

  if (vDataFinal > 0) then
    vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  //Sistema
  case (cbbSistema.ItemIndex) of
    0: vSistema := EmptyStr;
    1: vSistema := 'S';
    2: vSistema := 'N';
  end;

  //Status do pedido: ABERTO, FATURADO, CANCELADO.
  case (cbbStatus.ItemIndex) of
    0: vStatus := 'A';
    1: vStatus := 'C';
  end;
  vFiltro := vFiltro + ' \\ Status: ' + cbbStatus.Text;

  //Pego código do Caixa
  if (edtCaixa.Text <> EmptyStr) then
  begin
    vCaixa := edtCaixa.Text;
    vFiltro := vFiltro + ' \\ Caixa: ' + edtCaixa.Text;
  end;

  //Pego código do Usuario
  if (edtUsuario.Text <> EmptyStr) then
  begin
    vUsuario := edtUsuario.Text;
    vFiltro := vFiltro + ' \\ Usuário: ' + edtUsuario.Text;
  end;

  //Pego código do Fechamento
  if (edtFechamento.Text <> EmptyStr) then
  begin
    vFechamento := edtFechamento.Text;
    vFiltro := vFiltro + ' \\ Fechamento: ' + edtFechamento.Text;
  end;

end;

end.
