unit UDMGTIN;

interface

uses
  System.SysUtils, System.Classes, ACBrBase, ACBrDFe, ACBrGTIN;

type
  TDMGTIN = class(TDataModule)
    ACBrGTIN: TACBrGTIN;
  private
    { Private declarations }

  public
    { Public declarations }
  end;

var
  DMGTIN: TDMGTIN;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TDMGTIN }

end.
