#ifndef UTILS_H_
#define UTILS_H_

#include <windows.h>
#include <string>
#include <vector>

namespace flutter_windows_utils {

// Creates and attaches a console to the process if one doesn't exist.
void CreateAndAttachConsole();

// Gets command line arguments as a vector of strings.
std::vector<std::string> GetCommandLineArguments();

}  // namespace flutter_windows_utils

#endif  // UTILS_H_

