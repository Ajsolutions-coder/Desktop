unit UManDelivery;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, JvDBControls, cxCheckBox, cxDBEdit, cxTextEdit,
  cxStyles, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtDlgs, JvExStdCtrls, JvCombobox, JvDBCombobox, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, Data.DB, cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid;

type
  TfrmManDelivery = class(TFrmManPadrao)
    Label1: TLabel;
    Label2: TLabel;
    dbedtDEL_NOME: TcxDBTextEdit;
    dbedtDEL_EMPRESA: TcxDBTextEdit;
    pnlImagem: TPanel;
    pnlFoto: TPanel;
    imgProduto: TImage;
    btnLimparImagem: TBitBtn;
    btnCarregarImagem: TBitBtn;
    dbcbbDEL_STATUS: TJvDBComboBox;
    Label21: TLabel;
    dlgPictureFoodTech: TOpenPictureDialog;
    dbcbbDEL_TIPO: TJvDBComboBox;
    lbl37: TLabel;
    dbedtDEL_DESCONTO_ACRESCIMO: TJvDBCalcEdit;
    lbl44: TLabel;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1TBP_PRODUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_DESCRICAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1PRD_PRECO_VENDA: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    pnlControlesItens: TPanel;
    btnExcluirItem: TBitBtn;
    btnIncluirItem: TBitBtn;
    btnAlterarItem: TBitBtn;
    procedure btnCarregarImagemClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnLimparImagemClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnIncluirItemClick(Sender: TObject);
  private
    { Private declarations }
    function ValidarCampos(var mensagem: string): Boolean;
    procedure CarregarImagemGrupo;

  public
    { Public declarations }
  end;

var
  frmManDelivery: TfrmManDelivery;

implementation

uses
  UDMDelivery, UClassDelivery, UClassGlobal, UManPlataformaItem;

{$R *.dfm}

procedure TfrmManDelivery.btnCancelarClick(Sender: TObject);
begin
  inherited;
  try
    if (((Acao = 'A') or (Acao = 'I'))
    and (MessageDlg('Deseja cancelar '+TGlobal.GetInstance.iif((Acao = 'A'), 'Alteração', 'Inclusão')+' da Plataforma?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;

    UClassDelivery.FinalizarCadastro('CAN', Acao);
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDelivery.fdqryTB_DELIVERY), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManDelivery.btnCarregarImagemClick(Sender: TObject);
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

    if dlgPictureFoodTech.Execute then
    begin
      imgProduto.Picture.LoadFromFile(dlgPictureFoodTech.FileName);

      diretorio := diretorio +
                   '\P' +
                   DMDelivery.fdqryTB_DELIVERYDEL_ID.AsString +
                   ExtractFileExt(dlgPictureFoodTech.FileName);

      imgProduto.Picture.SaveToFile(diretorio);

      DMDelivery.fdqryTB_DELIVERYDEL_IMAGEM.AsString := 'P' +
                                                     DMDelivery.fdqryTB_DELIVERYDEL_ID.AsString +
                                                     ExtractFileExt(dlgPictureFoodTech.FileName);
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDelivery.fdqryTB_DELIVERY), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManDelivery.btnConfirmarClick(Sender: TObject);
begin
  try
    if ((Acao = 'I') or (Acao = 'A')) and (not(ValidarCampos(mensagem)))   then
      raise Exception.Create(mensagem);
    if ((Acao = 'E')and (MessageDlg('Deseja excluir a Plataforma?', mtConfirmation, mbYesNo, 0) = mrNo)) then
        Exit;
    UClassDelivery.FinalizarCadastro('CON', Acao);
    podeFechar := True;
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDelivery.fdqryTB_DELIVERY), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManDelivery.btnIncluirItemClick(Sender: TObject);
begin
  inherited;
  Application.CreateForm(TfrmManPlataformaItem, frmManPlataformaItem);
  try
    frmManPlataformaItem.ShowModal;
  finally
    FreeAndNil(frmManPlataformaItem);
    DMDelivery.fdqryLISTA_PLATAFORMA_ITEM.Refresh;
  end;
end;

procedure TfrmManDelivery.btnLimparImagemClick(Sender: TObject);
begin
  inherited;
  DMDelivery.fdqryTB_DELIVERYDEL_IMAGEM.Clear;
  imgProduto.Picture := nil;
end;

procedure TfrmManDelivery.CarregarImagemGrupo;
var
  vArqImagem: String;
begin
  try
    vArqImagem := TGlobal.GetInstance.EmpcCaminhoFotosProd + '\' + DMDelivery.fdqryTB_DELIVERYDEL_IMAGEM.AsString;
    imgProduto.Picture.LoadFromFile(vArqImagem);
  except
    raise Exception.Create('Caminho da Imagem da Plataforma não foi encontrada!');
  end;

end;

procedure TfrmManDelivery.FormShow(Sender: TObject);
begin
  inherited;
  try
    UClassDelivery.IniciarCadastro(Acao, ParametroAbertura);

    if ((Acao = 'I') or (Acao = 'A')) then
      dbedtDEL_NOME.SetFocus;

    //if (Acao = 'A') then
      CarregarImagemGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMDelivery.fdqryTB_DELIVERY), mtWarning, [mbOK], 0);
      podeFechar := True;
      PostMessage(Self.Handle, WM_CLOSE, 0, 0);
    end;
  end;
end;

function TfrmManDelivery.ValidarCampos(var mensagem: string): Boolean;
begin
  if not(TGlobal.GetInstance.ValidarCampos(mensagem, 'NOME', dbedtDEL_NOME.Text)) then
  begin
    pgcManutencao.ActivePage := tsDadosPrincipais;
    dbedtDEL_NOME.SetFocus;
    Result := False;
    Exit;
  end;
  Result := True;
end;

end.
