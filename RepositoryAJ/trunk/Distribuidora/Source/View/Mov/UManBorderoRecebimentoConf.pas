unit UManBorderoRecebimentoConf;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.DBCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxDBEdit, Vcl.ExtDlgs, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls,
  dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light, dxSkinWXI,
  dxUIAClasses, Vcl.Menus, cxButtons, dxBarBuiltInMenu, cxPC;

type
  TfrmManBorderoRecebimentoConf = class(TFrmManPadrao)
    dlgOpenPicPicture: TOpenPictureDialog;
    pnl1: TPanel;
    grpMostrar: TGroupBox;
    lbl11: TLabel;
    lbl12: TLabel;
    dbcbbECF_ORCAMENTO_MOSTRAR_PREVIEW: TJvDBComboBox;
    dbcbbECF_ORCAMENTO_MOSTRAR_IMP: TJvDBComboBox;
    grpImpressaoConfig: TGroupBox;
    lbl1: TLabel;
    lbl3: TLabel;
    lbl5: TLabel;
    dbcbbBRC_TIPO_IMPRESSAO: TJvDBComboBox;
    dbcbbBRC_IMPRIME_RECIBO: TJvDBComboBox;
    dbcbbBRC_IMPRIME_ITENS_DOCUMENTO: TJvDBComboBox;
    pnl2: TPanel;
    grpImpressao: TGroupBox;
    lbl6: TLabel;
    dbedtBRC_ARQUIVO_IMPRESSAO: TcxDBTextEdit;
    btnArquivo: TBitBtn;
    pnl3: TPanel;
    grpItens: TGroupBox;
    lbl2: TLabel;
    dbedtBRC_ARQUIVO_IMPRESSAO_ITENS: TcxDBTextEdit;
    btnArquivoItensComprados: TBitBtn;
    grpTipo: TGroupBox;
    lbl4: TLabel;
    dbcbbBRC_TIPO_RECEBIMENTO: TJvDBComboBox;
    pnl4: TPanel;
    grp1: TGroupBox;
    lbl7: TLabel;
    dbedtBRC_ARQUIVO_IMPRESSAO_RESTANTE: TcxDBTextEdit;
    btnArquivoRestante: TBitBtn;
    grpVencimento: TGroupBox;
    lbl10: TLabel;
    dbcbbBRC_VENCIMENTO: TJvDBComboBox;
    Panel4: TPanel;
    GroupBox3: TGroupBox;
    dbcbbECF_IMPRIMIR_PRINT_MODE: TJvDBComboBox;
    Label1: TLabel;
    grpRestante: TGroupBox;
    dbedtBRC_DESCRICAO_RESTANTE: TcxDBTextEdit;
    grpPlanoContas: TGroupBox;
    Label2: TLabel;
    dbcbbBRC_LOCAL_PLANO_CONTAS: TJvDBComboBox;
    lblTipoRecebimento: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
    procedure btnArquivoItensCompradosClick(Sender: TObject);
    procedure btnArquivoRestanteClick(Sender: TObject);
    procedure dbcbbBRC_TIPO_RECEBIMENTOChange(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManBorderoRecebimentoConf: TfrmManBorderoRecebimentoConf;

implementation

{$R *.dfm}

uses UDMBorderoRecebimento, UClassGlobal, UClassBorderoRecebimento;

procedure TfrmManBorderoRecebimentoConf.btnArquivoItensCompradosClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO_ITENS.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManBorderoRecebimentoConf.btnArquivoRestanteClick(
  Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO_RESTANTE.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManBorderoRecebimentoConf.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_ARQUIVO_IMPRESSAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TfrmManBorderoRecebimentoConf.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassBorderoRecebimento.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoRecebimentoConf.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassBorderoRecebimento.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManBorderoRecebimentoConf.dbcbbBRC_TIPO_RECEBIMENTOChange(Sender: TObject);
begin
  inherited;
  if (dbcbbBRC_TIPO_RECEBIMENTO.ItemIndex = 1) then
    lblTipoRecebimento.Caption := 'CLIENTES QUE NÃO USAM O DESCONTO COMO DEVOLUÇÃO NO RECEBIMENTO,' +
                                  sLineBreak +
                                  'E O VENCIMENTO ALTERA CONFORME O ÚLTIMO PAGAMENTO'
  else
  if (dbcbbBRC_TIPO_RECEBIMENTO.ItemIndex = 2) then
    lblTipoRecebimento.Caption := 'CLIENTES QUE USAM DESCONTO NO RECEBIMENTO COMO DEVOLUÇÃO,' +
                                  sLineBreak +
                                  'E O VENCIMENTO NÃO ALTERA MEDIANTE O ÚLTIMO PAGAMENTO'
  else
    lblTipoRecebimento.Caption := EmptyStr;
end;

procedure TfrmManBorderoRecebimentoConf.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoRecebimento.IniciarCadastroConf();
    if (DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_IMPRIMIR_PRINT_MODE.AsString = EmptyStr) then
      DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIGBRC_IMPRIMIR_PRINT_MODE.AsString := '0';
    dbcbbBRC_TIPO_RECEBIMENTOChange(Self);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoRecebimento.fdqryBORDERO_RECEBIMENTO_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
