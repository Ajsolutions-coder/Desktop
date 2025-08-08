unit UManOrdemServicoConf;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxDBEdit, Vcl.ExtDlgs, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue;

type
  TFrmManOrdemServicoConf = class(TFrmManPadrao)
    grpImpressao: TGroupBox;
    lbl1: TLabel;
    lbl7: TLabel;
    dbcbbPVC_TIPO_IMPRESSAO: TJvDBComboBox;
    dbedtPVC_ARQUIVO_IMPRESSAO: TcxDBTextEdit;
    btnArquivo: TBitBtn;
    grpEstoque: TGroupBox;
    dbcbbOSC_ESTOQUE_PROD_ACABADO: TJvDBComboBox;
    lbl4: TLabel;
    dbcbbOSC_ESTOQUE_PROD_COMPOSICAO: TJvDBComboBox;
    lbl5: TLabel;
    lbl6: TLabel;
    dbcbbOSC_ESTOQUE_PROD_NORMAL: TJvDBComboBox;
    grpFinanceiro: TGroupBox;
    dbcbbOSC_GERAR_FINANCEIRO: TJvDBComboBox;
    lbl2: TLabel;
    dlgOpenPicPicture: TOpenPictureDialog;
    gpb1: TGroupBox;
    lbl8: TLabel;
    lbl9: TLabel;
    JvDBComboBox1: TJvDBComboBox;
    JvDBComboBox2: TJvDBComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnArquivoClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManOrdemServicoConf: TFrmManOrdemServicoConf;

implementation

{$R *.dfm}

uses UDMOrdemServico, UClassOrdemServico, UClassGlobal;

procedure TFrmManOrdemServicoConf.btnArquivoClick(Sender: TObject);
begin
  inherited;
  if dlgOpenPicPicture.Execute then
    DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONFOSC_ARQUIVO_IMPRESSAO.AsString := Copy(dlgOpenPicPicture.FileName, 1, 255);
end;

procedure TFrmManOrdemServicoConf.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração do Pedido de Compra?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassOrdemServico.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServicoConf.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração da Ordem de Serviço?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassOrdemServico.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManOrdemServicoConf.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassOrdemServico.IniciarCadastroConf();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMOrdemServico.fdqryTB_ORDEM_SERVICO_CONF), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
