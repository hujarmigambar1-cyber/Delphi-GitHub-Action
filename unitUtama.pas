unit unitUtama;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls;

type
  TForm1 = class(TForm)
    btnSelamatDatang: TButton;
    btnKeluar: TButton;
    procedure FormResize(Sender: TObject);
    procedure btnSelamatDatangClick(Sender: TObject);
    procedure btnKeluarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.FormResize(Sender: TObject);
begin
  btnSelamatDatang.Left := (ClientWidth - btnSelamatDatang.Width) div 2;
  btnSelamatDatang.Top := (ClientHeight - (btnSelamatDatang.Height * 2 + 16)) div 2;
  btnKeluar.Left := (ClientWidth - btnKeluar.Width) div 2;
  btnKeluar.Top := btnSelamatDatang.Top + btnSelamatDatang.Height + 16;
end;

procedure TForm1.btnSelamatDatangClick(Sender: TObject);
begin
  ShowMessage('Selamat Datang di Aplikasi Saya!');
end;

procedure TForm1.btnKeluarClick(Sender: TObject);
begin
  Application.Terminate;
end;

end.
