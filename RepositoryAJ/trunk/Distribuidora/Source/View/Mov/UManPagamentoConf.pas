unit UManPagamentoConf;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, Vcl.StdCtrls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxTextEdit, cxDBEdit, Vcl.ExtDlgs, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxSkinWXI, dxUIAClasses, Vcl.Menus, cxButtons,
  cxMaskEdit, cxDropDownEdit, cxColorComboBox, cxDBColorComboBox;

type
  TfrmManPagamentoConf = class(TFrmManPadrao)
    Panel4: TPanel;
    dlgOpenPicPicture: TOpenPictureDialog;
    pnlInfProduto: TGroupBox;
    grp1: TGroupBox;
    Label2: TLabel;
    Label7: TLabel;
    dbcbbPGC_QUEBRAR: TJvDBComboBox;
    dbcbbPGC_EXPANDIR: TJvDBComboBox;
    grp2: TGroupBox;
    Label1: TLabel;
    cxDBColorComboBox2: TcxDBColorComboBox;
    cxDBColorComboBox1: TcxDBColorComboBox;
    Label3: TLabel;
    cxDBColorComboBox3: TcxDBColorComboBox;
    Label4: TLabel;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmManPagamentoConf: TfrmManPagamentoConf;

implementation

uses
  UClassGlobal, UClassPagamento, UDMPagamento;

{$R *.dfm}

procedure TfrmManPagamentoConf.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Deseja cancelar Alteração na Configuração?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassPagamento.FinalizarCadastroConf('CAN');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPagamento.fdqryPAGAMENTO_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPagamentoConf.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if (MessageDlg('Tem certeza que deseja gravar a Configuração?', mtConfirmation, mbYesNo, 0) = mrNo) then
      Exit;
    UClassPagamento.FinalizarCadastroConf('CON');
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPagamento.fdqryPAGAMENTO_CONFIG), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManPagamentoConf.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassPagamento.IniciarCadastroConf();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMPagamento.fdqryPAGAMENTO_CONFIG), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end
end;

end.
