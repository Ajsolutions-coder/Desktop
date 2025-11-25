unit UManComplemento;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxStyles, cxClasses,
  Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, UDMComplemento, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.Mask, JvExMask, JvToolEdit,
  JvBaseEdits, JvDBControls, JvExStdCtrls, JvCombobox, JvDBCombobox, cxTextEdit,
  cxDBEdit, UClassComplemento, UClassGlobal, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis,
  dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue,
  dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray,
  dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust,
  dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  Vcl.ExtDlgs;

type
  TFrmManComplemento = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    lbl37: TLabel;
    dbedtCOM_DESCRICAO: TcxDBTextEdit;
    dbedtCOM_ID: TcxDBTextEdit;
    dbcbbCOM_STATUS: TJvDBComboBox;
    lbl44: TLabel;
    dbedtCOM_VALOR: TJvDBCalcEdit;
    pnlImagem: TPanel;
    pnlFoto: TPanel;
    imgProduto: TImage;
    btnLimparImagem: TBitBtn;
    btnCarregarImagem: TBitBtn;
    dlgPictureComplento: TOpenPictureDialog;
    procedure FormShow(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnCarregarImagemClick(Sender: TObject);
    procedure btnLimparImagemClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarImagemComplemento;
  public
    { Public declarations }
  end;

var
  FrmManComplemento: TFrmManComplemento;

implementation

{$R *.dfm}

procedure TFrmManComplemento.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' do Complemento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassComplemento.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMComplemento.fdqryTB_COMPLEMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManComplemento.btnCarregarImagemClick(Sender: TObject);
var
  diretorio: string;
begin
  inherited;
  try
    diretorio := TGlobal.GetInstance.EmpcCaminhoFotosProd;
    if (diretorio = EmptyStr) then
      raise Exception.Create('Caminho das fotos deve ser informado no cadastro de empresa - Verifique');

    if not(DirectoryExists(diretorio)) then
      raise Exception.Create('Caminho das fotos informado não é válido - Verifique');

    if dlgPictureComplento.Execute then
    begin
      imgProduto.Picture.LoadFromFile(dlgPictureComplento.FileName);

      diretorio := diretorio +
                   '\C' +
                   DMComplemento.fdqryTB_COMPLEMENTOCOM_ID.AsString +
                   ExtractFileExt(dlgPictureComplento.FileName);

      imgProduto.Picture.SaveToFile(diretorio);

      DMComplemento.fdqryTB_COMPLEMENTOCOM_FOTO.AsString := 'C' +
                                                            DMComplemento.fdqryTB_COMPLEMENTOCOM_ID.AsString +
                                                            ExtractFileExt(dlgPictureComplento.FileName);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMComplemento.fdqryTB_COMPLEMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManComplemento.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir Complemento?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassComplemento.FinalizarCadastro('CON', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMComplemento.fdqryTB_COMPLEMENTO), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManComplemento.btnLimparImagemClick(Sender: TObject);
begin
  inherited;
  DMComplemento.fdqryTB_COMPLEMENTOCOM_FOTO.Clear;
  imgProduto.Picture := nil;
end;

procedure TFrmManComplemento.CarregarImagemComplemento;
var
  vArqImagem: String;
begin
  try
    vArqImagem := TGlobal.GetInstance.EmpcCaminhoFotosProd + '\' + DMComplemento.fdqryTB_COMPLEMENTOCOM_FOTO.AsString;
    if FileExists(vArqImagem) then
      imgProduto.Picture.LoadFromFile(vArqImagem);
  except
    raise Exception.Create('Caminho da Imagem do Complemento não foi encontrada!');
  end;
end;

procedure TFrmManComplemento.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassComplemento.IniciarCadastro(Acao, ParametroAbertura);
    if ((Acao = 'I') or (Acao = 'A')) then
      dbcbbCOM_STATUS.SetFocus;
    if ((Acao = 'A') or (Acao = 'V') or (Acao = 'E')) then
      CarregarImagemComplemento;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMComplemento.fdqryTB_COMPLEMENTO), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TFrmManComplemento.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'DESCRIÇÃO', dbedtCOM_DESCRICAO.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtCOM_DESCRICAO.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
