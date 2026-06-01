unit URelFechamentoEmpresa;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy,
  dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinOffice2010Black,
  dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic, dxSkinSharp, dxSkinSharpPlus,
  dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010,
  dxSkinWhiteprint, dxSkinXmas2008Blue, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, JvExStdCtrls,
  JvCombobox, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, frxClass, frxDBSet, frxExportPDF,
  cxGroupBox, cxRadioGroup, Vcl.Mask, JvExMask, JvToolEdit, JvBaseEdits, System.StrUtils,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinOffice2013DarkGray,
  dxSkinOffice2013LightGray, system.DateUtils, dxSkinBasic,
  dxSkinOffice2016Colorful, dxSkinOffice2016Dark, dxSkinOffice2019Black,
  dxSkinOffice2019Colorful, dxSkinOffice2019DarkGray, dxSkinOffice2019White,
  dxSkinTheBezier, dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light, dxUIAClasses, dxSkinWXI;

type
  TfrmRelFechamentoEmpresa = class(TFrmRelPadrao)
    pnl2: TPanel;
    grpPeriodo: TGroupBox;
    lbl3: TLabel;
    lbl4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    pnl21: TPanel;
    grpCliente: TGroupBox;
    edtCodigoCliente: TJvComboEdit;
    edtNomeCliente: TcxTextEdit;
    grpTipo: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    chk1: TCheckBox;
    procedure btnConfirmarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure edtCodigoClienteButtonClick(Sender: TObject);
    procedure edtCodigoClienteExit(Sender: TObject);
    procedure cbbTipoRelatorioChange(Sender: TObject);
  private
    { Private declarations }
    procedure PreencherFiltros;
    procedure GerarRelatorio;
    procedure CarregarClienteGrupo;
  public
    { Public declarations }
  end;

var
  frmRelFechamentoEmpresa: TfrmRelFechamentoEmpresa;
  vFiltro, vEmpresa: string;
  vDataInicial, vDataFinal: TDate;

implementation

uses
  UClassGlobal, UDMPedidoVenda, UClassPedidoVenda, UDMCliente, UClassCliente, UntPesquisar;

{$R *.dfm}

procedure TfrmRelFechamentoEmpresa.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  try
    try
      PreencherFiltros;
      if (vDataFinal <= 0) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não informada - VERIFIQUE!!!');
      end;
      if (vDataInicial > vDataFinal) then
      begin
        edtDataFinal.SetFocus;
        raise Exception.Create('Data Final não pode ser menor que a Data Inicial - VERIFIQUE!!!');
      end;

      UClassPedidoVenda.AbrirQueryRelFechaEmpresa(StrToIntDef(vEmpresa, 0),
                                                  vDataInicial,
                                                  vDataFinal,
                                                  IfThen(chk1.Checked = True, 'S', 'N'));
      if (DMPedidoVenda.fdqryREL_FECHAMENTO_EMPRESA.RecordCount > 0) then
        GerarRelatorio
      else
        MessageDlg('Nenhum registro encontrado.', mtWarning, [mbOK], 0);
    finally
      DMPedidoVenda.fdqryREL_FECHAMENTO_EMPRESA.Close;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelFechamentoEmpresa.CarregarClienteGrupo;
var
  vClienteGrupo: TCliente;
begin
  edtNomeCliente.Clear;
  if (edtCodigoCliente.Text = EmptyStr) then
    Exit;
  vClienteGrupo := UClassCliente.RetornarDadosCliente(StrToInt(edtCodigoCliente.Text));
  try
    if (vClienteGrupo.CliId = 0) then
    begin
      edtNomeCliente.Clear;
      edtCodigoCliente.Clear;
      edtCodigoCliente.SetFocus;
      raise Exception.Create('Empresa informada não existe.');
    end;
    edtNomeCliente.Text := vClienteGrupo.CliRSocialNome;
  finally
    FreeAndNil(vClienteGrupo);
  end;
end;

procedure TfrmRelFechamentoEmpresa.cbbTipoRelatorioChange(Sender: TObject);
begin
  inherited;
//  if (cbbTipoRelatorio.ItemIndex = 0) then
//  begin
//    grpCliente.Enabled := False;
//    edtCodigoCliente.Clear;
//    edtNomeCliente.Clear;
//  end
//  else
//    grpCliente.Enabled := True;
end;

procedure TfrmRelFechamentoEmpresa.edtCodigoClienteButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, UClassCliente.RetornaQueryPesquisaCliEmpresa, 900, 600);
    try
      FrmPesquisar.Caption := FrmPesquisar.Caption + 'Empresa';
      if (FrmPesquisar.ShowModal = mrOk) then
      begin
        edtCodigoCliente.Text := DMCliente.fdqryPESQUISA_CLIENTE_EMPCLI_ID.AsString;
        CarregarClienteGrupo;
        edtCodigoCliente.SetFocus;
      end;
    finally
      FrmPesquisar.Release;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelFechamentoEmpresa.edtCodigoClienteExit(Sender: TObject);
begin
  inherited;
  try
    CarregarClienteGrupo;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TfrmRelFechamentoEmpresa.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := StartOfTheMonth(getNow);
  edtDataFinal.Date := EndOfTheMonth(getNow);

  vDataInicial := 0;
  vDataFinal   := 0;

  tsConfRDPrint.TabVisible := False;

  edtDataInicial.SetFocus;

  cbbTipoRelatorioChange(Self);
end;

procedure TfrmRelFechamentoEmpresa.GerarRelatorio;
begin
  try
    DMPedidoVenda.frxREL_FECHAMENTO_EMPRESA.variables['vDescFiltros'] := QuotedStr(vFiltro);
//    if (cbbTipoRelatorio.ItemIndex = 0) then
//    begin
//      DMPedidoVenda.frxLISTAGEM_FECHA_EMPRESA.Pages[0].Visible := True;
//      DMPedidoVenda.frxLISTAGEM_FECHA_EMPRESA.Pages[1].Visible := False;
//    end
//    else
//    begin
//      DMPedidoVenda.frxLISTAGEM_FECHA_EMPRESA.Pages[0].Visible := False;
//      DMPedidoVenda.frxLISTAGEM_FECHA_EMPRESA.Pages[1].Visible := True;
//    end;

   if (FileExists(ExtractFilePath(Application.ExeName) + '/imagens/logo_relatorio.png') and (DMPedidoVenda.frxREL_FECHAMENTO_EMPRESA.FindComponent('Picture1') <> nil)) then
     TfrxPictureView(DMPedidoVenda.frxREL_FECHAMENTO_EMPRESA.FindComponent('Picture1')).Picture.LoadFromFile(ExtractFilePath(Application.ExeName) + '/imagens/logo_relatorio.png');

    DMPedidoVenda.frxREL_FECHAMENTO_EMPRESA.ShowReport();
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

procedure TfrmRelFechamentoEmpresa.PreencherFiltros;
begin
  vDataInicial := edtDataInicial.Date;
  vDataFinal   := edtDataFinal.Date;

  vEmpresa    := edtCodigoCliente.Text;

  vFiltro := 'Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text;

  if not(StrToIntDef(edtCodigoCliente.Text, 0) = 0) then
    vFiltro := vFiltro + ' \ Empresa: ' + edtNomeCliente.Text;
end;

end.
