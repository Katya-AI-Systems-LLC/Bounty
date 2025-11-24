#include "utils.h"

#include <io.h>
#include <stdio.h>
#include <windows.h>

#include <iostream>

namespace flutter_windows_utils {

void CreateAndAttachConsole() {
  if (::AllocConsole()) {
    FILE* unused;
    if (freopen_s(&unused, "CONOUT$", "w", stdout) != 0 ||
        freopen_s(&unused, "CONOUT$", "w", stderr) != 0 ||
        freopen_s(&unused, "CONIN$", "r", stdin) != 0) {
      _putws(L"Failed to redirect stdio\n");
    } else {
      std::cout.clear();
      std::clog.clear();
      std::cerr.clear();
      std::cin.clear();
    }
  }
}

std::vector<std::string> GetCommandLineArguments() {
  int argc;
  wchar_t** argv = ::CommandLineToArgvW(::GetCommandLineW(), &argc);
  if (argv == nullptr) {
    return std::vector<std::string>();
  }

  std::vector<std::string> command_line_arguments;
  command_line_arguments.reserve(argc);

  for (int i = 1; i < argc; i++) {
    std::wstring arg_wide(argv[i]);
    int size_needed = WideCharToMultiByte(
        CP_UTF8, 0, &arg_wide[0], (int)arg_wide.size(), NULL, 0, NULL, NULL);
    std::string arg_utf8(size_needed, 0);
    WideCharToMultiByte(CP_UTF8, 0, &arg_wide[0], (int)arg_wide.size(),
                        &arg_utf8[0], size_needed, NULL, NULL);
    command_line_arguments.push_back(arg_utf8);
  }

  ::LocalFree(argv);
  return command_line_arguments;
}

}  // namespace flutter_windows_utils

