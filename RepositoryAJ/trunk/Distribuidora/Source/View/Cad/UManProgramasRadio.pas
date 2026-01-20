unit UManProgramasRadio;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, dxSkinsCore, dxSkinBasic,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkroom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinPumpkin, dxSkinSeven,
  dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringtime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinTheBezier, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Vcl.Menus, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, Vcl.Buttons, Vcl.StdCtrls, cxButtons, Vcl.ExtCtrls, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxDBEdit, cxMaskEdit, cxSpinEdit, cxTimeEdit,
  Vcl.Mask, JvExMask, JvToolEdit, JvDBControls, cxImage, UClassProgramasRadio,
  UDMProgramasRadio, UDMBase, UClassGlobal, JvExStdCtrls, JvCombobox,
  JvDBCombobox, cxCheckBox, cxDropDownEdit, cxCalc, dxSkinWXI, dxUIAClasses;

type
  TfrmManProgramasRadio = class(TFrmManPadrao)
    grpDados: TGroupBox;
    dbedtGRR_ID: TcxDBTextEdit;
    lbl41: TLabel;
    dbedtGRR_DESCRICAO: TcxDBTextEdit;
    lbl36: TLabel;
    dbtmrGRR_HOR_INI: TcxDBTimeEdit;
    lblHoraIni: TLabel;
    dbtmrGRR_HOR_FIN: TcxDBTimeEdit;
    lblHoraFinal: TLabel;
    dbedtGRR_RESPONSAVEL: TJvDBComboEdit;
    Label1: TLabel;
    edtNomeApresentador: TcxTextEdit;
    lbl48: TLabel;
    btnIncluirColaborador: TSpeedButton;
    btnAlterarColaborador: TSpeedButton;
    dbcbbGRR_STATUS: TJvDBComboBox;
    lbl1: TLabel;
    grp1: TGroupBox;
    chckGRR_SEGUNDA_FEIRA: TcxDBCheckBox;
    chckGRR_TERCA_FEIRA: TcxDBCheckBox;
    chckGRR_QUARTA_FEIRA: TcxDBCheckBox;
    chckGRR_QUINTA_FEIRA: TcxDBCheckBox;
    chckGRR_SEXTA_FEIRA: TcxDBCheckBox;
    chckGRR_SABADO: TcxDBCheckBox;
    chckGRR_DOMINGO: TcxDBCheckBox;
    pnlImagem: TPanel;
    lblImagem: TLabel;
    imgPRD_IMAGEM: TcxDBImage;
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure dbedtGRR_RESPONSAVELButtonClick(Sender: TObject);
    procedure dbedtGRR_RESPONSAVELExit(Sender: TObject);
    procedure btnIncluirColaboradorClick(Sender: TObject);
    procedure btnAlterarColaboradorClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarDadosColaborador;

  public
    { Public declarations }
  end;

var
  frmManProgramasRadio: TfrmManProgramasRadio;

implementation

uses
  UClassColaborador, UntPesquisar, UDMColaborador, UManColaborador;


{$R *.dfm}

{ TfrmManProgramasRadio }

procedure TfrmManProgramasRadio.btnAlterarColaboradorClick(Sender: TObject);
var
  vAberturaColaborador: TParametro;
begin
  inherited;
  ActiveControl := nil;
  if (not (DMProgramasRadio.fdqryTB_PROGRAMAS_RADIOGRR_RESPONSAVEL.AsInteger > 0))then
    Exit;
  vAberturaColaborador.pInteger01 := DMProgramasRadio.fdqryTB_PROGRAMAS_RADIOGRR_RESPONSAVEL.AsInteger;
  try
    frmManColaborador := TfrmManColaborador.Create(Self, 'A', vAberturaColaborador);
    frmManColaborador.ShowModal;
  finally
    frmManColaborador.Release;
    dbedtGRR_RESPONSAVEL.SetFocus;
  end;
end;

procedure TfrmManProgramasRadio.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Programação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassProgramasRadio.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManProgramasRadio.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);

    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Programação?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassProgramasRadio.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManProgramasRadio.btnIncluirColaboradorClick(Sender: TObject);
var
  vAberturaColaborador: TParametro;
begin
  inherited;
  vAberturaColaborador.pInteger01 := 0;
  try
    frmManColaborador := TfrmManColaborador.Create(Self, 'I', vAberturaColaborador);
    frmManColaborador.ShowModal;

    if (frmManColaborador.ParametroAbertura.pInteger01 > 0) then
    begin
     DMProgramasRadio.fdqryTB_PROGRAMAS_RADIOGRR_RESPONSAVEL.AsInteger := frmManColaborador.ParametroAbertura.pInteger01;
     CarregarDadosColaborador;
    end;

  finally
    frmManColaborador.Release;
    dbedtGRR_RESPONSAVEL.SetFocus;
  end;
end;

procedure TfrmManProgramasRadio.CarregarDadosColaborador;
var
  vColaborador : TColaborador;
begin
  if not(DMProgramasRadio.fdqryTB_PROGRAMAS_RADIOGRR_RESPONSAVEL.AsInteger > 0) then
    Exit;
  vColaborador := UClassColaborador.RetornarDadosColaborador(DMProgramasRadio.fdqryTB_PROGRAMAS_RADIOGRR_RESPONSAVEL.AsInteger);
  edtNomeApresentador.Text := vColaborador.ColNome;
  if (Acao = 'I') or (Acao = 'A') then
  begin
    if (vColaborador.ColId = 0) then
    begin
      DMProgramasRadio.fdqryTB_PROGRAMAS_RADIOGRR_RESPONSAVEL.Clear;
      edtNomeApresentador.Clear;
      dbedtGRR_RESPONSAVEL.SetFocus;
      raise Exception.Create('Apresentador informado não existe.');
    end;
    if (vColaborador.ColStatus = 'I') then
    begin
      DMProgramasRadio.fdqryTB_PROGRAMAS_RADIOGRR_RESPONSAVEL.Clear;
      edtNomeApresentador.Clear;
      dbedtGRR_RESPONSAVEL.SetFocus;
      raise Exception.Create('Apresentador INATIVO não pode ser informado.');
    end;
  end;
end;

procedure TfrmManProgramasRadio.dbedtGRR_RESPONSAVELButtonClick(
  Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassColaborador.RetornaQueryPesquisa(), 830, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Colaborador';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        DMProgramasRadio.fdqryTB_PROGRAMAS_RADIOGRR_RESPONSAVEL.AsString := DMColaborador.fdqryPESQUISA_COLABORADORCOL_ID.AsString;
        CarregarDadosColaborador;
      end;
      dbedtGRR_RESPONSAVEL.SetFocus;
    finally
      FrmPesquisar.Release;
      UClassColaborador.FecharQueryPesquisa;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TfrmManProgramasRadio.dbedtGRR_RESPONSAVELExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosColaborador;
  except
    on E: Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOk], 0);
    end;
  end;
end;

procedure TfrmManProgramasRadio.FormShow(Sender: TObject);
begin
  inherited;
  vAction := 'act_Cad_Programas_Radio';
  inherited;
  try

    UClassProgramasRadio.IniciarCadastro(Acao, ParametroAbertura);

    if (Acao = 'I')  then
      dbtmrGRR_HOR_INI.SetFocus;

    if (Acao = 'A') then
      dbedtGRR_DESCRICAO.SetFocus;

  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMProgramasRadio.fdqryTB_PROGRAMAS_RADIO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TfrmManProgramasRadio.ValidarCampos(var mensagem: string): Boolean;
begin
  Result := True;
end;

end.
