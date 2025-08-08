unit URelValoresRecebidos;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, URelPadrao, RDprint, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, Vcl.StdCtrls, Vcl.ComCtrls,
  Vcl.Buttons, Vcl.ExtCtrls, JvExStdCtrls, JvCombobox, JvToolEdit, Vcl.Mask,
  JvExMask, System.DateUtils, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, System.StrUtils;

type
  TFrmRelValoresRecebidos = class(TFrmRelPadrao)
    Panel1: TPanel;
    grpPeriodo: TGroupBox;
    Label3: TLabel;
    Label4: TLabel;
    edtDataInicial: TJvDateEdit;
    edtDataFinal: TJvDateEdit;
    grpOrigem: TGroupBox;
    cbbOrigem: TJvComboBox;
    grpProduto: TGroupBox;
    edtUsuario: TJvComboEdit;
    edtNomeUsuario: TcxTextEdit;
    grpTipo: TGroupBox;
    cbbTipoRelatorio: TJvComboBox;
    procedure FormShow(Sender: TObject);
    procedure edtDataInicialExit(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure edtUsuarioExit(Sender: TObject);
    procedure edtUsuarioButtonClick(Sender: TObject);

  private
    { Private declarations }
    procedure GerarRelatorio();
    procedure CarregarDadosVendedor();
    procedure CarregarDadosUsuario();

  public
    { Public declarations }
  end;

var
  FrmRelValoresRecebidos: TFrmRelValoresRecebidos;
  vSituacao, vOrigem: string;
  vDataInicial, vDataFinal: TDate;
  vUsuario: Integer;

implementation

{$R *.dfm}

uses UClassVendedor, UClassGlobal, UntPesquisar, UDMVendedor, UClassRecebimento,
  UDMRecebimento, UClassUsuario, UDMUsuario;

procedure TFrmRelValoresRecebidos.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  vDataInicial := edtDataInicial.Date;
  vDataFinal := edtDataFinal.Date;

  case cbbOrigem.ItemIndex of
    0 : vOrigem := '';
    1 : vOrigem := 'CP.FISCAL';
    2 : vOrigem := 'ORCAMENTO';
    3 : vOrigem := 'BD.REC';
    4 : vOrigem := 'VENDA'
  end;
  try
    if (vDataFinal < vDataInicial) then
    begin
      edtDataFinal.SetFocus;
      raise Exception.Create('Data Emissão Final não pode ser menor que a Data Emissão Inicial - VERIFIQUE!!!');
    end;
    try
      //Gerar Relatório
      GerarRelatorio;
    finally
      if (cbbTipoRelatorio.Text = 'SINTÉTICO') then
       UClassRecebimento.FecharQueryRelCxSintetico
      else
      begin
       UClassRecebimento.FecharQueryRelCxAnalitico;
       UClassRecebimento.FecharQueryRelCxAnaliticoFormaPgto;
      end;
    end;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;

end;

procedure TFrmRelValoresRecebidos.CarregarDadosUsuario;
var
  vUsuario: TUsuario;
begin
  edtNomeUsuario.Clear;
  if (edtUsuario.Text = EmptyStr) then
    Exit;

  vUsuario := UClassUsuario.RetornarDadosUsuario(StrToInt(edtUsuario.Text));
  try
    if (vUsuario.UsuId = 0) then
    begin
      edtUsuario.Clear;
      edtUsuario.SetFocus;
      raise Exception.Create('Usuário informado não existe.');
    end;
    edtNomeUsuario.Text := vUsuario.UsuNome;
  finally
    FreeAndNil(vUsuario);
  end;
end;

procedure TFrmRelValoresRecebidos.CarregarDadosVendedor;
begin

end;

procedure TFrmRelValoresRecebidos.edtDataInicialExit(Sender: TObject);
begin
  inherited;
  if ((edtDataInicial.Date > 0) and (edtDataFinal.Date < edtDataInicial.Date)) then
    edtDataFinal.Date := edtDataInicial.Date;
end;

procedure TFrmRelValoresRecebidos.edtUsuarioButtonClick(Sender: TObject);
begin
  inherited;
  try
    FrmPesquisar := TFrmPesquisar.Create(Self, DMUsuario.fdqryPESQUISA_USUARIO, 600, 400);
    FrmPesquisar.Caption := FrmPesquisar.Caption + 'Usuários';
    if (FrmPesquisar.ShowModal = mrOk) then
    begin
      edtUsuario.Text := DMUsuario.fdqryPESQUISA_USUARIOUSU_ID.AsString;
      CarregarDadosUsuario;
      edtUsuario.SetFocus;
    end;
  finally
    FrmPesquisar.Release;
  end;
end;

procedure TFrmRelValoresRecebidos.edtUsuarioExit(Sender: TObject);
begin
  inherited;
  try
    CarregarDadosUsuario;
  except
    on E : Exception do
    begin
      MessageDlg(TGlobal.GetInstance.TraduzirErro(E.Message, nil), mtWarning, [mbOK], 0);
    end;
  end;
end;

procedure TFrmRelValoresRecebidos.FormShow(Sender: TObject);
begin
  inherited;
  // Preencher Data Inicial e Final com Primeiro e ultimo dia do mes
  edtDataInicial.Date := getNow;
  edtDataFinal.Date := getNow;
  tsConfRDPrint.TabVisible := False;
  cbbTipoRelatorio.SetFocus;
end;

procedure TFrmRelValoresRecebidos.GerarRelatorio;
var
  vVendedor: integer;
  vNomeVendedor: string;
begin
  try
    if (cbbTipoRelatorio.Text = 'SINTÉTICO') then
      begin

        //Abrir Query Filtrando
        AbrirQueryRelCxSintetico(edtDataInicial.Date ,edtDataFinal.Date, StrToIntDef(edtUsuario.Text, 0), vOrigem);

        DMRecebimento.frxrprtRel_Cx_Sintetico.variables['vTituloRelatorio'] := QuotedStr('Fechamento de Caixa Sintético');
        DMRecebimento.frxrprtRel_Cx_Sintetico.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text + IfThen(edtUsuario.Text = EmptyStr, '', ' \ Usuário: ' + edtNomeUsuario.Text) ) ;
        DMRecebimento.frxrprtRel_Cx_Sintetico.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMRecebimento.frxrprtRel_Cx_Sintetico.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
        DMRecebimento.frxrprtRel_Cx_Sintetico.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                    '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                    '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
        DMRecebimento.frxrprtRel_Cx_Sintetico.ShowReport();
      end
    else
      begin
        //Abrir Query Filtrando
        AbrirQueryRelCxAnalitico(edtDataInicial.Date ,edtDataFinal.Date, StrToIntDef(edtUsuario.Text, 0), vOrigem);
        AbrirQueryRelCxAnaliticoFormaPgto(edtDataInicial.Date ,edtDataFinal.Date, StrToIntDef(edtUsuario.Text, 0), vOrigem);

        DMRecebimento.frxrprtRel_Cx_Analitico.variables['vTituloRelatorio'] := QuotedStr('Fechamento de Caixa Analítico');
        DMRecebimento.frxrprtRel_Cx_Analitico.variables['vDescFiltros']     := QuotedStr('Período: ' + edtDataInicial.Text + ' até ' + edtDataFinal.Text + IfThen(edtUsuario.Text = EmptyStr, '', ' \ Usuário: ' + edtNomeUsuario.Text));
        DMRecebimento.frxrprtRel_Cx_Analitico.variables['vNomeEmpresa']     := QuotedStr(TGlobal.GetInstance.EmpFantasia);
        DMRecebimento.frxrprtRel_Cx_Analitico.variables['vEndEmpresa1']     := QuotedStr(TGlobal.GetInstance.EmpEndereco);
        DMRecebimento.frxrprtRel_Cx_Analitico.variables['vEndEmpresa2']     := QuotedStr(TGlobal.GetInstance.CidNome + ', ' + TGlobal.GetInstance.EstSigla +
                                                                               '  ' + TGlobal.GetInstance.FormatarCampo('CEP', TGlobal.GetInstance.EmpCep) +
                                                                               '  ' + TGlobal.GetInstance.FormataTelefone(TGlobal.GetInstance.EmpTelefone));
        DMRecebimento.frxrprtRel_Cx_Analitico.ShowReport();
      end;
  except
    on E: Exception do
    begin
      raise Exception.Create('Erro ao Montar Impressao: ' + E.Message);
    end;
  end;
end;

end.
