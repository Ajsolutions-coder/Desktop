unit UManConsultaCNPJ;

interface

uses
  System.SysUtils, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UManPadrao,
  Vcl.ComCtrls, Vcl.StdCtrls, Vcl.Buttons,
  Vcl.ExtCtrls, Vcl.Mask, PNGIMAGE, ACBrConsultaCNPJ, ACBrSocket, cxStyles,
  cxClasses, Vcl.AppEvnts, ACBrBase, ACBrEnterTab, REST.Client, Data.Bind.Components,
  Data.Bind.ObjectScope, System.JSON, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.TypInfo, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters, Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom,
  dxSkinDarkSide, dxSkinDevExpressDarkStyle, dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinOffice2010Black, dxSkinOffice2010Blue, dxSkinOffice2010Silver, dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White, dxSkinPumpkin, dxSkinSeven, dxSkinSevenClassic,
  dxSkinSharp, dxSkinSharpPlus, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld, dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxButtons, dxSkinBasic, dxSkinOffice2016Colorful,
  dxSkinOffice2016Dark, dxSkinOffice2019Black, dxSkinOffice2019Colorful,
  dxSkinOffice2019DarkGray, dxSkinOffice2019White, dxSkinTheBezier,
  dxSkinVisualStudio2013Blue, dxSkinVisualStudio2013Dark,
  dxSkinVisualStudio2013Light;

type
  TFrmManConsultaCNPJ = class(TFrmManPadrao)
    pnl1: TPanel;
    lbl1: TLabel;
    btnButBuscar: TBitBtn;
    medtCNPJ: TMaskEdit;
    pnl3: TPanel;
    lbl3: TLabel;
    lbl4: TLabel;
    lbl5: TLabel;
    lbl6: TLabel;
    lbl7: TLabel;
    lbl8: TLabel;
    lbl9: TLabel;
    lbl10: TLabel;
    lbl11: TLabel;
    lbl12: TLabel;
    lbl13: TLabel;
    lbl14: TLabel;
    edtTipo: TEdit;
    edtRazaoSocial: TEdit;
    edtAbertura: TEdit;
    edtEndereco: TEdit;
    edtNumero: TEdit;
    edtComplemento: TEdit;
    edtBairro: TEdit;
    edtCidade: TEdit;
    edtUF: TEdit;
    edtCEP: TEdit;
    edtSituacao: TEdit;
    ACBrConsultaCNPJ: TACBrConsultaCNPJ;
    edtFantasia: TEdit;
    RequestCNPJ: TRESTRequest;
    ResponseCNPJ: TRESTResponse;
    memEst: TFDMemTable;
    memEstestabelecimento: TWideMemoField;
    memIES: TFDMemTable;
    memIESinscricoes_estaduais: TWideMemoField;
    memFinal: TFDMemTable;
    Label1: TLabel;
    edtTelefone: TEdit;
    Label2: TLabel;
    edtEmail: TEdit;
    Label3: TLabel;
    edtie: TEdit;
    cbbProvedor: TComboBox;
    btnOpcoes: TcxButton;
    pmOpcoes: TPopupMenu;
    mniAtualizarNFCeverso801: TMenuItem;
    mniSEFAZ1: TMenuItem;
    btnImportarDados: TcxButton;
    procedure FormShow(Sender: TObject);
    procedure btnButBuscarClick(Sender: TObject);
    procedure btnFecharClick(Sender: TObject);
    procedure btnConfirmarClick(Sender: TObject);
    procedure mniAtualizarNFCeverso801Click(Sender: TObject);
    procedure mniSEFAZ1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrmManConsultaCNPJ: TFrmManConsultaCNPJ;

implementation

uses
  JPEG
{$IFDEF SUPPORT_PNG}
  , pngimage, System.TypInfo
{$ENDIF}
  ,UClassGlobal;

{$R *.dfm}

procedure TFrmManConsultaCNPJ.btnButBuscarClick(Sender: TObject);
begin
  inherited;
  ACBrConsultaCNPJ.Provedor := TACBrCNPJProvedorWS(cbbProvedor.Items.Objects[cbbProvedor.ItemIndex]);
  if ACBrConsultaCNPJ.Consulta(medtCNPJ.Text) then
  begin
      EdtTipo.Text         := ACBrConsultaCNPJ.EmpresaTipo;
      EdtRazaoSocial.Text  := ACBrConsultaCNPJ.RazaoSocial;
      EdtAbertura.Text     := DateToStr(ACBrConsultaCNPJ.Abertura);
      EdtFantasia.Text     := ACBrConsultaCNPJ.Fantasia;
      EdtEndereco.Text     := ACBrConsultaCNPJ.Endereco;
      EdtNumero.Text       := ACBrConsultaCNPJ.Numero;
      EdtComplemento.Text  := ACBrConsultaCNPJ.Complemento;
      EdtBairro.Text       := ACBrConsultaCNPJ.Bairro;
      EdtComplemento.Text  := ACBrConsultaCNPJ.Complemento;
      EdtCidade.Text       := ACBrConsultaCNPJ.Cidade;
      EdtUF.Text           := ACBrConsultaCNPJ.UF;
      EdtCEP.Text          := ACBrConsultaCNPJ.CEP;
      EdtSituacao.Text     := ACBrConsultaCNPJ.Situacao;
      EdtEmail.Text        := ACBrConsultaCNPJ.EndEletronico;
      EdtTelefone.Text     := ACBrConsultaCNPJ.Telefone;
      edtie.Text           := ACBrConsultaCNPJ.InscricaoEstadual;
  end;
end;

procedure TFrmManConsultaCNPJ.btnConfirmarClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrOk;
end;

procedure TFrmManConsultaCNPJ.btnFecharClick(Sender: TObject);
begin
  inherited;
  ModalResult := mrCancel;
end;

procedure TFrmManConsultaCNPJ.FormShow(Sender: TObject);
var Provedor : TACBrCNPJProvedorWS;
begin
  inherited;
  tsDadosPrincipais.Visible := True;
  btnFechar.Visible         := True;
  // Se ação for igual a IMPORTAR habilita o botão importar dados
  btnImportarDados.Visible  := (Acao = 'IMP');
  btnConfirmar.Visible      := False;
  btnCancelar.Visible       := False;

  cbbProvedor.Items.Clear;

  for Provedor := Low(TACBrCNPJProvedorWS) to High(TACBrCNPJProvedorWS) do
    cbbProvedor.Items.AddObject( GetEnumName(TypeInfo(TACBrCNPJProvedorWS), integer(Provedor) ), TObject(integer(Provedor)) );

  cbbProvedor.ItemIndex := 2;

  if (Trim(TGlobal.GetInstance.RemoveMascara(medtCNPJ.Text)) = EmptyStr) then
  begin
    medtCNPJ.SetFocus;
    Exit;
  end;
end;

procedure TFrmManConsultaCNPJ.mniAtualizarNFCeverso801Click(Sender: TObject);
begin
  inherited;
  cbbProvedor.ItemIndex := 1;
  cbbProvedor.Refresh;
end;

procedure TFrmManConsultaCNPJ.mniSEFAZ1Click(Sender: TObject);
begin
  inherited;
  cbbProvedor.ItemIndex := 2;
  cbbProvedor.Refresh;
end;

end.
