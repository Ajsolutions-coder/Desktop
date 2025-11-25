unit UManNotaFiscalEmitidaImportar;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore,
  dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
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
  dxSkinXmas2008Blue, cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, Data.DB, cxDBData, cxCheckBox,
  cxImageComboBox, cxTextEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridCustomView, cxGrid, cxProgressBar,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  Vcl.StdCtrls, Vcl.Mask, JvExMask, JvToolEdit, cxClasses, Vcl.AppEvnts,
  ACBrBase, ACBrEnterTab, Vcl.ComCtrls, Vcl.Buttons, Vcl.ExtCtrls,
  System.ImageList, Vcl.ImgList;

type
  TfrmManNotaFiscalEmitidaImportar = class(TFrmManPadrao)
    pnlTitulo: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label6: TLabel;
    grpMarcar: TGroupBox;
    btnDesmarcar: TBitBtn;
    btnMarcar: TBitBtn;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    btnFiltrar: TBitBtn;
    pbProgresso: TcxProgressBar;
    edtNrCTe: TcxTextEdit;
    grpDestino: TGroupBox;
    cbbEmpresa: TcxLookupComboBox;
    ilNotaFiscal: TImageList;
    cxgrdCadastro: TcxGrid;
    cxgrdCadastroDBTableView1: TcxGridDBTableView;
    cxgrdCadastroDBTableView1NF_SELECIONADO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_STATUS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_ID: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_MODELO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NUMERO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_CARGA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PEDIDO_VENDA: TcxGridDBColumn;
    gridItensDBTableView1NF_PRE_VENDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DT_EMISSAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_TOTAL: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DESTINATARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_CFOP: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NOP_DESCRICAO_NF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_PRODUTOS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_UF_ESTADO_DESTINATARIO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_ENTRADA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_SUBSERIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DT_LANCAMENTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_NATUREZA_OPERACAO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_DATA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_HORA_SAIDA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VOLUME: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_ESPECIE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_MARCA: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PESO_LIQUIDO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_PESO_BRUTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_BC_ICMS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_ICMS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_BC_ST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_ST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_BC_IPI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_IPI: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_DESPESAS: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_DESCONTO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_FRETE: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_VALOR_SEGURO: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_CAMINHO_PDF: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NF_EMAIL_DEST: TcxGridDBColumn;
    cxgrdCadastroDBTableView1NFE_CHAVE_ACESSO: TcxGridDBColumn;
    gridItensDBTableView1NFE_MSG_RETORNO: TcxGridDBColumn;
    cxgrdCadastroLevel1: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure btnFiltrarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnMarcarClick(Sender: TObject);
    procedure btnDesmarcarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;

    var
      vNumeroNF, vFiltro: string;
      vEmissaoInicial, vEmissaoFinal: TDate;
  public
    { Public declarations }
  end;

var
  frmManNotaFiscalEmitidaImportar: TfrmManNotaFiscalEmitidaImportar;

implementation

uses
  UClassGlobal, UDMNotaFiscalEmitida, UClassNotaFiscalEmitida, UDMEmpresa, UClassEmpresa;

{$R *.dfm}

procedure TfrmManNotaFiscalEmitidaImportar.btnCancelarClick(Sender: TObject);
begin
  inherited;
  Self.Close;
end;

procedure TfrmManNotaFiscalEmitidaImportar.btnConfirmarClick(Sender: TObject);
var
  vIdNovo, i: integer;
  pAbertura: TParametro;
  registro, RegistroParcelas: TBookmark;
begin
  inherited;
  try
      i := 0;
      pbProgresso.Position := 0;
      pbProgresso.Visible := True;

      registro := DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.GetBookmark;
      DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.DisableControls;

      DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Filtered := False;
      DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Filter := 'NF_SELECIONADO = ''S''';
      DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Filtered := True;

      DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.First;

      pbProgresso.Position := 1;
      pbProgresso.Properties.Min := 1;
      pbProgresso.Properties.Max := DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.RecordCount;

      while not(DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Eof) do
      begin
        i := i + 1;
        if (DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTARNF_SELECIONADO.AsString = 'S') then
        begin
  //        if not(UClassNotaFiscalEmitida.VerificarNumeracaoExiste(DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTARNF_MODELO.AsString,
  //                                                                    DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTARNF_SERIE.AsInteger,
  //                                                                    DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTARNF_NUMERO.AsInteger,
  //                                                                    0,
  //                                                                    pEmpresa) > 0)
  //        then
  //          vIdNovo := TNotaFiscalDuplicar.DuplicarNotaFiscal(DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTARNF_ID.AsInteger,
  //                                                            pEmpresa,
  //                                                            'E');

          pAbertura.pInteger01 := DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTARNF_ID.AsInteger;
          UClassNotaFiscalEmitida.IniciarCadastro('E', pAbertura);
          UClassNotaFiscalEmitida.FinalizarCadastro('CON', 'E', EmptyStr, True);
        end;

        pbProgresso.Position := i;
        pbProgresso.Refresh;

        DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Next;
      end;

      DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Filtered := False;
      DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Refresh;

  finally
    DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.EnableControls;
    if (Registro <> nil) and (DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.RecordCount > 0) then
    begin
      DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.GotoBookmark(Registro);
      DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.FreeBookmark(Registro);
    end;
    pbProgresso.Visible := False;
  end;

end;

procedure TfrmManNotaFiscalEmitidaImportar.btnDesmarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalEmitida.AlterarSelecaoNFImportarEmpresa('N');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TfrmManNotaFiscalEmitidaImportar.btnFiltrarClick(Sender: TObject);
begin
  inherited;
  try
    PreencherFiltros;

    if (vEmissaoInicial <= 0) then
    begin
      edtDataInicial.SetFocus;
      raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
    end;

    if (vEmissaoInicial > vEmissaoFinal) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
    end;

    UClassNotaFiscalEmitida.AbrirQueryImportarNFe(vNumeroNF, vEmissaoInicial, vEmissaoFinal);
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmManNotaFiscalEmitidaImportar.btnMarcarClick(Sender: TObject);
begin
  inherited;
  try
    UClassNotaFiscalEmitida.AlterarSelecaoNFImportarEmpresa('S');
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

//  if DMNotaFiscalEmitida.dsLISTA_NF_IMPORTAR.DataSet.Active then
//  begin
//    DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.DisableControls; // Desabilita atualizações visuais para melhorar o desempenho
//    try
//      DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.First; // Vai para o primeiro registro visível
//      while not DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Eof do
//      begin
//        if DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.FieldByName('NF_SELECIONADO').AsString <> 'S' then
//        begin
//          DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Edit;
//          DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.FieldByName('NF_SELECIONADO').AsString := 'S';
//          DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Post;
//        end;
//        DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Next;
//      end;
//    finally
//      DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.EnableControls; // Reabilita atualizações visuais
//    end;
//  end;

//AlterarSelecionarParaS(MyGrid, MyDataSet);

//  if not DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Active then
//  begin
//    ShowMessage('O dataset não está ativo.');
//    Exit;
//  end;
//
//  DMNotaFiscalEmitida.dsLISTA_NF_IMPORTAR.DisableControls; // Evita atualizações visuais enquanto percorre os registros.
//  try
//    DMNotaFiscalEmitida.dsLISTA_NF_IMPORTAR.First; // Move para o primeiro registro filtrado.
//    while not DMNotaFiscalEmitida.dsLISTA_NF_IMPORTAR.Eof do
//    begin
//      DMNotaFiscalEmitida.dsLISTA_NF_IMPORTAR.Edit; // Permite a edição do registro.
//      DMNotaFiscalEmitida.dsLISTA_NF_IMPORTAR.FieldByName('Selecionar').AsString := 'S'; // Altera o campo "Selecionar" para "S".
//      DMNotaFiscalEmitida.dsLISTA_NF_IMPORTAR.Post; // Salva as alterações.
//      DMNotaFiscalEmitida.dsLISTA_NF_IMPORTAR.Next; // Avança para o próximo registro.
//    end;
//  finally
//    DMNotaFiscalEmitida.dsLISTA_NF_IMPORTAR.EnableControls; // Reativa as atualizações visuais.
//  end;

end;

procedure TfrmManNotaFiscalEmitidaImportar.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  DMEmpresa.fdqryLISTA_EMPRESA.Filtered := False;
  DMNotaFiscalEmitida.fdqryLISTA_NF_IMPORTAR.Close;
end;

procedure TfrmManNotaFiscalEmitidaImportar.FormShow(Sender: TObject);
begin
  inherited;
  edtNrCTe.SetFocus;
  UClassEmpresa.AbrirQueryLista('A');
  DMEmpresa.fdqryLISTA_EMPRESA.Filtered := False;
  DMEmpresa.fdqryLISTA_EMPRESA.Filter := 'emp_id <> ' + IntToStr(TGlobal.GetInstance.EmpId);
  DMEmpresa.fdqryLISTA_EMPRESA.Filtered := True;

end;

procedure TfrmManNotaFiscalEmitidaImportar.PreencherFiltros;
begin
  vNumeroNF         := EmptyStr;
  vEmissaoInicial   := 0;
  vEmissaoFinal     := 0;

  vNumeroNF        := edtNrCTe.Text;
  vEmissaoInicial  := edtDataInicial.Date;
  vEmissaoFinal    := edtDataFinal.Date;
end;

end.
