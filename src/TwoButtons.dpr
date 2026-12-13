program TwoButtons;

{$APPTYPE GUI}

uses
  Windows;

const
  MainClassName = 'DelphiTwoButtonsWindow';
  ButtonOneId = 1001;
  ButtonTwoId = 1002;

var
  MainWindow: HWND;
  InstanceHandle: HINST;

function MainWindowProc(Window: HWND; Message: UINT;
  WParam: WPARAM; LParam: LPARAM): LRESULT; stdcall;
begin
  case Message of
    WM_CREATE:
      begin
        CreateWindowEx(0, 'BUTTON', 'Tombol 1',
          WS_CHILD or WS_VISIBLE or BS_PUSHBUTTON,
          24, 28, 260, 44, Window, HMENU(ButtonOneId),
          InstanceHandle, nil);

        CreateWindowEx(0, 'BUTTON', 'Tombol 2',
          WS_CHILD or WS_VISIBLE or BS_PUSHBUTTON,
          24, 88, 260, 44, Window, HMENU(ButtonTwoId),
          InstanceHandle, nil);

        Result := 0;
        Exit;
      end;

    WM_COMMAND:
      begin
        case LoWord(WParam) of
          ButtonOneId:
            MessageBox(Window, 'Halo dari Delphi!',
              'Pesan Tombol 1', MB_OK or MB_ICONINFORMATION);
          ButtonTwoId:
            MessageBox(Window,
              'GitHub Actions berhasil menguji aplikasi Delphi!',
              'Pesan Tombol 2', MB_OK or MB_ICONINFORMATION);
        end;
        Result := 0;
        Exit;
      end;

    WM_DESTROY:
      begin
        PostQuitMessage(0);
        Result := 0;
        Exit;
      end;
  end;

  Result := DefWindowProc(Window, Message, WParam, LParam);
end;

function RunApplication: Integer;
var
  WindowClass: WNDCLASSEX;
  MessageRecord: TMsg;
begin
  InstanceHandle := GetModuleHandle(nil);

  FillChar(WindowClass, SizeOf(WindowClass), 0);
  WindowClass.cbSize := SizeOf(WindowClass);
  WindowClass.style := CS_HREDRAW or CS_VREDRAW;
  WindowClass.lpfnWndProc := @MainWindowProc;
  WindowClass.hInstance := InstanceHandle;
  WindowClass.hIcon := LoadIcon(0, IDI_APPLICATION);
  WindowClass.hCursor := LoadCursor(0, IDC_ARROW);
  WindowClass.hbrBackground := HBRUSH(COLOR_WINDOW + 1);
  WindowClass.lpszClassName := MainClassName;
  WindowClass.hIconSm := WindowClass.hIcon;

  if RegisterClassEx(WindowClass) = 0 then
  begin
    Result := GetLastError;
    Exit;
  end;

  MainWindow := CreateWindowEx(0, MainClassName,
    'Demo Delphi - Dua Tombol',
    WS_OVERLAPPEDWINDOW or WS_VISIBLE,
    CW_USEDEFAULT, CW_USEDEFAULT, 340, 220,
    0, 0, InstanceHandle, nil);

  if MainWindow = 0 then
  begin
    Result := GetLastError;
    Exit;
  end;

  while GetMessage(MessageRecord, 0, 0, 0) > 0 do
  begin
    TranslateMessage(MessageRecord);
    DispatchMessage(MessageRecord);
  end;

  Result := MessageRecord.wParam;
end;

begin
  Halt(RunApplication);
end.
