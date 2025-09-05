unit case_4;

interface

uses
  System.SysUtils, System.Classes, JS, Web, WEBLib.Forms, WEBLib.Controls,
  WEBLib.StdCtrls, WEBLib.Dialogs;

type
  TForm1 = class(TWebForm)
    btnAddStudent: TWebButton;
    Memo1: TWebMemo;
    procedure btnAddStudentClick(Sender: TObject);
    procedure btnAddCourseClick(Sender: TObject);
    procedure btnRegisterClick(Sender: TObject);
    procedure WebFormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.WebFormCreate(Sender: TObject);
begin
  // Просто настраиваем кнопки
  btnAddStudent.Caption := 'Добавить студента';
  btnAddCourse.Caption := 'Добавить курс';
  btnRegister.Caption := 'Зарегистрировать';

  // Начальный текст в Memo
  Memo1.Lines.Clear;
  Memo1.Lines.Add('Список студентов:');
  Memo1.Lines.Add('1. Иванов Иван');
  Memo1.Lines.Add('2. Петрова Мария');
  Memo1.Lines.Add('');
  Memo1.Lines.Add('Доступные курсы:');
  Memo1.Lines.Add('1. Python для начинающих');
  Memo1.Lines.Add('2. Базы данных SQL');
end;

procedure TForm1.btnAddStudentClick(Sender: TObject);
var
  Name, Email: string;
begin
  // Простое добавление студента
  Name := InputBox('Добавить студента', 'Введите ФИО:', '');
  if Name <> '' then
  begin
    Email := InputBox('Добавить студента', 'Введите email:', '');
    Memo1.Lines.Add('Добавлен студент: ' + Name);
    ShowMessage('Студент "' + Name + '" добавлен!');
  end;
end;

procedure TForm1.btnAddCourseClick(Sender: TObject);
var
  CourseName: string;
begin
  // Простое добавление курса
  CourseName := InputBox('Добавить курс', 'Введите название курса:', '');
  if CourseName <> '' then
  begin
    Memo1.Lines.Add('Добавлен курс: ' + CourseName);
    ShowMessage('Курс "' + CourseName + '" добавлен!');
  end;
end;

procedure TForm1.btnRegisterClick(Sender: TObject);
var
  StudentNum, CourseNum: Integer;
begin
  // Простая регистрация
  try
    StudentNum := StrToInt(InputBox('Регистрация', 'Введите номер студента (1 или 2):', '1'));
    CourseNum := StrToInt(InputBox('Регистрация', 'Введите номер курса (1 или 2):', '1'));

    if (StudentNum in [1,2]) and (CourseNum in [1,2]) then
    begin
      Memo1.Lines.Add('Студент ' + IntToStr(StudentNum) +
                     ' записан на курс ' + IntToStr(CourseNum));
      ShowMessage('Регистрация выполнена!');
    end
    else
      ShowMessage('Ошибка: введите числа 1 или 2');
  except
    ShowMessage('Ошибка: введите числа!');
  end;
end;

end.
