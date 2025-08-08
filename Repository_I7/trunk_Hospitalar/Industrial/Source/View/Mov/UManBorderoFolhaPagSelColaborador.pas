unit UManBorderoFolhaPagSelColaborador;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB,
  cxDBData, cxImageComboBox, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxCheckBox,
  dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel,
  dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, dxSkinscxPCPainter;

type
  TFrmManBorderoFolhaPagSelColaborador = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1COL_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_NOME: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdCadastroDBTableView1COL_DT_NASCIMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_PROFISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_SALARIO_VALOR: TcxGridDBColumn;
    cxgrdCadastroDBTableView1COL_SELECIONADO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManBorderoFolhaPagSelColaborador: TFrmManBorderoFolhaPagSelColaborador;

implementation

{$R *.dfm}

uses UDMBorderoFolhaPagto, UClassBorderoFolhaPagto, UClassGlobal;

procedure TFrmManBorderoFolhaPagSelColaborador.btnCancelarClick(
  Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManBorderoFolhaPagSelColaborador.btnConfirmarClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassBorderoFolhaPagto.GerarFolhasPagamento();
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoFolhaPagSelColaborador.btnDesmarcarClick(
  Sender: TObject);
begin
  inherited;
  try
    UClassBorderoFolhaPagto.AlterarSelecaoColaboradores('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoFolhaPagSelColaborador.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoFolhaPagto.AlterarSelecaoColaboradores('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoFolhaPagSelColaborador.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  UClassBorderoFolhaPagto.AlterarSelecaoColaboradores('N');
  UClassBorderoFolhaPagto.FecharQuerySelColaborador();
end;

procedure TFrmManBorderoFolhaPagSelColaborador.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoFolhaPagto.AbrirQuerySelColaborador();
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

end.
