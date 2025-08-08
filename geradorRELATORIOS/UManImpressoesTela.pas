unit UManImpressoesTela;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, cxButtons,
  Vcl.ComCtrls, Vcl.ExtCtrls, cxControls, dxSkinscxPCPainter, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData,
  cxCheckBox, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridCustomView, cxGrid, cxContainer, dxDateRanges,
  cxImage, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, dxLayoutLookAndFeels, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, dxLayoutContainer, cxGridViewLayoutContainer,
  cxGridLayoutView, cxGridDBLayoutView, cxGridCustomLayoutView, cxTextEdit,
  dxLayoutControl, dxSkinBasic, dxSkinOffice2016Colorful, dxSkinOffice2016Dark,
  dxSkinOffice2019Black, dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray,
  dxSkinOffice2019White, dxSkinTheBezier, dxSkinVisualStudio2013Blue,
  dxSkinVisualStudio2013Dark, dxSkinVisualStudio2013Light,
  dxScrollbarAnnotations, Vcl.Buttons;

type
  TFrmManImpressoesTela = class(TFrmManPadrao)
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1IMP_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1IMP_DESCRICAO_TELA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1IMP_ARQUIVO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REL_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1IMP_PRINCIPAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1IMP_TODOS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1REL_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOME_PASTA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1IMP_USUARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1IMP_USUARIO_ADM: TcxGridDBColumn;
    cxgrdCadastroDBTableView1USU_NOME_ADM: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    cxgrdCadastroDBTableView1TIPO_IMPRESSAO: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManImpressoesTela: TFrmManImpressoesTela;

implementation

{$R *.dfm}

uses UDMImpressoes;

procedure TFrmManImpressoesTela.btnCancelarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManImpressoesTela.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
end;

procedure TFrmManImpressoesTela.FormShow(Sender: TObject);
begin
  inherited;
  btnConfirmar.Visible := True;
  btnCancelar.Visible := True;
  btnFechar.Visible := False;
  tsDadosPrincipais.TabVisible := False;
  tsDadosPrincipais.Visible    := True;
  cxgrdCadastro.SetFocus;
end;

end.
