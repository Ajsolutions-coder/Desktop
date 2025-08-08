unit UnitfrmAlteraPastaSQL;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ImgList, ExtCtrls, StdCtrls, TDBXTreeSQL, System.ImageList,
  ACBrBase, ACBrEnterTab, cxGraphics, cxLookAndFeels, cxLookAndFeelPainters,
  Vcl.Menus, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinBlueprint,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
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
  dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint, dxSkinXmas2008Blue, cxButtons;

type
  TfrmAlteraPastaSQL = class(TForm)
    imglst_rel: TImageList;
    ACBrEnterTab1: TACBrEnterTab;
    pnl_treerelpasta: TPanel;
    pnlControles: TPanel;
    btnCancelar: TcxButton;
    btnSalvar: TcxButton;
    constructor Create(Sender: TObject; pMostrarInvisivel: boolean);
    procedure btnSalvarClick(Sender: TObject);
    procedure btnCancelarClick(Sender: TObject);
    procedure FormKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    Tree_PastaRelatorio: TDBXTreeTelaSQL;
  end;

var
  frmAlteraPastaSQL: TfrmAlteraPastaSQL;

implementation

uses UnitfrmGeradorSQL, SqlExpr, UDMGeradorSQL,
  UGeradorSQL, UDMBase;

{$R *.dfm}

procedure TfrmAlteraPastaSQL.btnCancelarClick(Sender: TObject);
begin
  ModalResult := mrCancel
end;

procedure TfrmAlteraPastaSQL.btnSalvarClick(Sender: TObject);
var
  NovoTag, MaiorTagPasta, MaiorTagRel: integer;
  Trans: TTransactionDesc;
begin
  if not assigned(Tree_PastaRelatorio.Selected) then
  begin
    MessageDlg('Selecione uma pasta!', mtError, [mbOK], 0);
    abort;
  end;
  if Tree_PastaRelatorio.Selected.Text = 'Pasta dos Relatórios' then
  begin
    MessageDlg('Selecione uma paste sem ser o Root!', mtError, [mbOK], 0);
    abort;
  end;
  DMGeradorSQL.fdqry_ultimotagpasta.close;
  DMGeradorSQL.fdqry_ultimotagpasta.ParamByName('pasta').Value := Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.selected);
  DMGeradorSQL.fdqry_ultimotagpasta.Open;
  DMGeradorSQL.fdqry_ultimotagrel.close;
  DMGeradorSQL.fdqry_ultimotagrel.ParamByName('pasta').Value := Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.selected);
  DMGeradorSQL.fdqry_ultimotagrel.Open;
  if DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.text = '' then MaiorTagPasta := 0 else MaiorTagPasta := DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.asInteger;
  if DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.text = '' then MaiorTagRel := 0 else MaiorTagRel := DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.asInteger;
  if (MaiorTagPasta = 0) and (MaiorTagRel = 0) then
    NovoTag := strtoint(Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected) + '01')
  else
  begin
    if length(Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected)) = 4 then
    begin
      if MaiorTagPasta > MaiorTagRel then
        NovoTag := strtoint('12' + copy(DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.value,3,2) + formatfloat('00',strtofloat(copy(DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.value,5,2)) + 1))
      else if MaiorTagRel > MaiorTagPasta then
        NovoTag := strtoint('12' + copy(DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.value,3,2) + formatfloat('00',strtofloat(copy(DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.value,5,2)) + 1));

      if (copy(inttostr(MaiorTagPasta),5,2) = '99') or (copy(inttostr(MaiorTagRel),5,2) = '99') then
      begin
        MessageDlg('Não é possível inserir mais relatórios nessa pasta!', mtError, [mbOK], 0);
        abort;
      end;
    end else if length(Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.Selected)) = 6 then
    begin
      if MaiorTagPasta > MaiorTagRel then
        NovoTag := strtoint('12' + copy(DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.value,3,4) + formatfloat('00',strtofloat(copy(DMGeradorSQL.fdqry_ultimotagpastaMAIORPASTA.value,7,2)) + 1))
      else if MaiorTagRel > MaiorTagPasta then
        NovoTag := strtoint('12' + copy(DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.value,3,4) + formatfloat('00',strtofloat(copy(DMGeradorSQL.fdqry_ultimotagrelMAIORPASTA.value,7,2)) + 1));

      if (copy(inttostr(MaiorTagPasta),7,2) = '99') or (copy(inttostr(MaiorTagRel),7,2) = '99') then
      begin
        MessageDlg('Não é possível inserir mais relatórios nessa pasta!', mtError, [mbOK], 0);
        abort;
      end;
    end;
  end;
  if (UGeradorSQL.AlterarPastaSQL(Tree_PastaRelatorio.PegaCdPasta(Tree_PastaRelatorio.selected), NovoTag)) then
    ModalResult := mrOk;
end;

constructor TfrmAlteraPastaSQL.Create(Sender: TObject; pMostrarInvisivel: boolean);
begin
  inherited Create(nil);
  Width := 286;
  Tree_PastaRelatorio := TDBXTreeTelaSQL.create(Self);
  Tree_PastaRelatorio.Parent := pnl_treerelpasta;
  Tree_PastaRelatorio.align := alClient;
  Tree_PastaRelatorio.Connection := DMBase.fdconBase;
  Tree_PastaRelatorio.Transaction := DMGeradorSQL.fdtrnsSQL;
  Tree_PastaRelatorio.Tabela := 'SQLPASTA';
  Tree_PastaRelatorio.MostrarInvisivel := pMostrarInvisivel;
  Tree_PastaRelatorio.Images := imglst_rel;
  Tree_PastaRelatorio.StateImages := imglst_rel;
  Tree_PastaRelatorio.BuildTree('Pasta dos Relatórios');
  Tree_PastaRelatorio.ReadOnly := True;
end;

procedure TfrmAlteraPastaSQL.FormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (key = vk_ESCAPE) then
    btnCancelar.Click
  else
  if (key = vk_F12) then
    btnSalvar.Click;
end;

end.
