copy D:\Users\silvio\MEGASync\Sistemas\Spig\backend\Win32\%1\retaguarda.exe retaguarda\
copy D:\Users\silvio\MEGASync\Sistemas\Spig\backend\Win32\%1\lojista_back_Icon.ico retaguarda\
copy D:\Users\silvio\MEGASync\Sistemas\Spig\backend\Win32\%1\FDConnectionDefs.ini retaguarda\
C:\Dropbox\upx-4.1.0-win64\upx.exe retaguarda\retaguarda.exe


copy D:\Users\silvio\MEGASync\Sistemas\Spig\pdv\Win32\%1\pdv.exe pdv\
copy D:\Users\silvio\MEGASync\Sistemas\Spig\pdv\Win32\%1\pdv.ico pdv\
copy D:\Users\silvio\MEGASync\Sistemas\Spig\pdv\Win32\%1\FDConnectionDefs.ini pdv\
C:\Dropbox\upx-4.1.0-win64\upx.exe pdv\pdv.exe

copy D:\Users\silvio\MEGASync\Sistemas\Spig\ImportaXML\Win32\%1\MonitorXML.exe ImportaXML\
copy D:\Users\silvio\MEGASync\Sistemas\Spig\ImportaXML\Win32\%1\FDConnectionDefs.ini ImportaXML\
C:\Dropbox\upx-4.1.0-win64\upx.exe ImportaXML\MonitorXML.exe

7z a lojista -x!compacta.cmd -x!lojista.ver 7z.* retaguarda pdv\FDConnectionDefs.ini pdv\pdv.exe pdv\pdv.ico pdv\libmysql.dll ImportaXML\MonitorXML.exe ImportaXML\*.dll ImportaXML\FDConnectionDefs.ini