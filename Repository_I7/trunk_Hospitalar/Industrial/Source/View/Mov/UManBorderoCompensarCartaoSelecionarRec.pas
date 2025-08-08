unit UManBorderoCompensarCartaoSelecionarRec;

interface

uses
  Winapi.Windows, System.SysUtils, System.Classes,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls,

  Data.DB,
  cxGridLevel,
  cxGridDBTableView, cxGrid, JvToolEdit, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, cxDBData, cxCheckBox, cxImageComboBox,
  Vcl.ImgList, cxGridCustomTableView, cxGridTableView, cxGridCustomView,
  Vcl.Mask, JvExMask, cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab,
  Vcl.ComCtrls, System.ImageList, dxSkinsCore, dxSkinBlack, dxSkinBlue,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue,
  dxSkinscxPCPainter;

type
  TFrmManBorderoCCSelRec = class(TFrmManPadrao)
    pnlCabecalho: TPanel;
    Label6: TLabel;
    Label4: TLabel;
    edtVenctoInicial: TJvDateEdit;
    edtVenctoFinal: TJvDateEdit;
    btnFiltrar: TBitBtn;
    grpSelecionados: TGroupBox;
    Label13: TLabel;
    Label15: TLabel;
    lblQtRecebimento_Selecionado: TLabel;
    lblTotalRecebimento_Selecionado: TLabel;
    cxgrdRecebimentos: TcxGrid;
    cxgrdRecebimentosDBTableView1: TcxGridDBTableView;
    cxgrdRecebimentosDBTableView1REC_SELECIONADO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_STATUS: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_TIPO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_ID: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DOCUMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_EMISSAO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1REC_DT_VENCIMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1VALOR_DOCUMENTO: TcxGridDBColumn;
    cxgrdRecebimentosDBTableView1VALOR_ABERTO: TcxGridDBColumn;
    cxgrdRecebimentosLevel1: TcxGridLevel;
    ilRecebimento: TImageList;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    procedure btnCancelarClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure edtVenctoInicialExit(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1REC_SELECIONADOPropertiesChange(
      Sender: TObject);
    procedure cxgrdRecebimentosDBTableView1DataControllerFilterChanged(
      Sender: TObject);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
  private
    { Private declarations }
    procedure TotalizarSelecao();
  public
    { Public declarations }
  end;

var
  FrmManBorderoCCSelRec: TFrmManBorderoCCSelRec;
  vSqlPadrao: string;

implementation

{$R *.dfm}

uses UClassBorderoCompensarCartao, UClassGlobal, UDMBorderoCompCartao;

procedure TFrmManBorderoCCSelRec.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TFrmManBorderoCCSelRec.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    // Incluir os registros selecionados
    UClassBorderoCompensarCartao.IncluirBorderoCompCartaoItem();
    Self.Close;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS), mtWarning, [mbOK], 0);
      Self.Close;
    end;
  end;
end;

procedure TFrmManBorderoCCSelRec.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoCompensarCartao.MarcarRecebimentos('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoCCSelRec.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  // Validar Data
  try
    if (edtVenctoFinal.Date < edtVenctoInicial.Date) then
    begin
      raise Exception.Create('A Data de Vencimento Inicial não pode ser maior que a Data de Vencimento Final');
      edtVenctoInicial.SetFocus;
    end;
    UClassBorderoCompensarCartao.MarcarRecebimentos('N');
    UClassBorderoCompensarCartao.FiltrarQuerySelecionarRecebimentos(DMBorderoCompCartao.fdqryTB_BD_COMP_CARTAOBDC_ID.AsInteger, edtVenctoInicial.Date, edtVenctoFinal.Date);
    UClassBorderoCompensarCartao.MarcarRecebimentos('N');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoCCSelRec.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassBorderoCompensarCartao.MarcarRecebimentos('S');
    TotalizarSelecao;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmManBorderoCCSelRec.cxgrdRecebimentosDBTableView1DataControllerFilterChanged(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TFrmManBorderoCCSelRec.cxgrdRecebimentosDBTableView1REC_SELECIONADOPropertiesChange(
  Sender: TObject);
begin
  inherited;
  TotalizarSelecao;
end;

procedure TFrmManBorderoCCSelRec.edtVenctoInicialExit(Sender: TObject);
begin
  inherited;
  if (edtVenctoInicial.Date > edtVenctoFinal.Date) then
     edtVenctoFinal.Date  := edtVenctoInicial.Date;
end;

procedure TFrmManBorderoCCSelRec.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // Limpar Seleção dos documentos
  UClassBorderoCompensarCartao.MarcarRecebimentos('N');
  // Fechar Query Selecionar Recebimentos
  UClassBorderoCompensarCartao.FecharQuerySelecionarRecebimentos();
  DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.SQL.Text := vSqlPadrao;
  cxgrdRecebimentosDBTableView1.DataController.Filter.AutoDataSetFilter := False;
end;

procedure TFrmManBorderoCCSelRec.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (Key = VK_F1) then
    btnFiltrar.Click;
end;

procedure TFrmManBorderoCCSelRec.FormShow(Sender: TObject);
begin
  inherited;
  cxgrdRecebimentosDBTableView1.DataController.Filter.AutoDataSetFilter := True;
  // Abrir Query Selecionar Recebimentos
  vSqlPadrao := DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.SQL.Text;
  UClassBorderoCompensarCartao.AbrirQuerySelecionarRecebimentos(ParametroAbertura);
  UClassBorderoCompensarCartao.MarcarRecebimentos('N');
  TotalizarSelecao;
  cxgrdRecebimentos.SetFocus;
end;

procedure TFrmManBorderoCCSelRec.TotalizarSelecao;
var
  qtRecSelecionado: Integer;
  vlRecSelecionado: Currency;
  reg: TBookmark;
begin
  if not(DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.Active) then
    Exit;
  // Atualizar dados rodapé
  qtRecSelecionado := 0;
  vlRecSelecionado := 0;
  try
    reg := DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.GetBookmark;
    DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.DisableControls;
    DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.First;
    while (not (DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.Eof)) do
    begin
      // Verificar se o titulo está selecionado
      if (DMBorderoCompCartao.fdqrySEL_RECEBIMENTOSREC_SELECIONADO.AsString = 'S') then
      begin
        inc(qtRecSelecionado);
        vlRecSelecionado := vlRecSelecionado + DMBorderoCompCartao.fdqrySEL_RECEBIMENTOSVALOR_ABERTO.AsFloat;
      end;
      DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.Next;
    end;
  finally
    if (reg <> nil) and (DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.RecordCount > 0) then
    begin
       DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.GotoBookmark(reg);
       DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.FreeBookmark(reg);
    end;
    DMBorderoCompCartao.fdqrySEL_RECEBIMENTOS.EnableControls;
  end;

  // Atualizar Labels
  grpSelecionados.Caption := 'TOTAL SELECIONADOS - QUANTIDADE:  ' + IntToStr(qtRecSelecionado) + '     -     VALOR:   ' + FormatFloat('#,###,##0.00', vlRecSelecionado);
  lblQtRecebimento_Selecionado.Caption := IntToStr(qtRecSelecionado);
  lblTotalRecebimento_Selecionado.Caption := FormatFloat('#,###,##0.00', vlRecSelecionado);
end;

end.
