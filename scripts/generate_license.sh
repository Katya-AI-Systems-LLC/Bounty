#!/bin/bash
#
# Script to generate LICENSE file
#

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}Generating LICENSE file...${NC}"

# Get current year
YEAR=$(date +%Y)

# Get author name
read -p "Enter author name (or press Enter for default): " AUTHOR_NAME
AUTHOR_NAME=${AUTHOR_NAME:-"Your Name"}

# Get author email
read -p "Enter author email (or press Enter for default): " AUTHOR_EMAIL
AUTHOR_EMAIL=${AUTHOR_EMAIL:-"your.email@example.com"}

# License type
echo -e "${YELLOW}Select license type:${NC}"
echo "1) MIT"
echo "2) Apache 2.0"
echo "3) GPL v3"
echo "4) BSD 3-Clause"
read -p "Enter choice (1-4, default: 1): " LICENSE_CHOICE
LICENSE_CHOICE=${LICENSE_CHOICE:-1}

case $LICENSE_CHOICE in
    1)
        LICENSE_TYPE="MIT"
        cat > LICENSE << EOF
MIT License

Copyright (c) $YEAR $AUTHOR_NAME

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
EOF
        ;;
    2)
        LICENSE_TYPE="Apache 2.0"
        cat > LICENSE << EOF
Apache License
Version 2.0, January 2004
http://www.apache.org/licenses/

Copyright (c) $YEAR $AUTHOR_NAME

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
EOF
        ;;
    3)
        LICENSE_TYPE="GPL v3"
        echo -e "${YELLOW}GPL v3 license text is very long. Please visit:${NC}"
        echo "https://www.gnu.org/licenses/gpl-3.0.txt"
        echo -e "${YELLOW}Or use a tool to download it.${NC}"
        ;;
    4)
        LICENSE_TYPE="BSD 3-Clause"
        cat > LICENSE << EOF
BSD 3-Clause License

Copyright (c) $YEAR, $AUTHOR_NAME
All rights reserved.

Redistribution and use in source and binary forms, with or without
modification, are permitted provided that the following conditions are met:

1. Redistributions of source code must retain the above copyright notice, this
   list of conditions and the following disclaimer.

2. Redistributions in binary form must reproduce the above copyright notice,
   this list of conditions and the following disclaimer in the documentation
   and/or other materials provided with the distribution.

3. Neither the name of the copyright holder nor the names of its
   contributors may be used to endorse or promote products derived from
   this software without specific prior written permission.

THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE
IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE
DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE
FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL
DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR
SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER
CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY,
OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
EOF
        ;;
    *)
        echo -e "${RED}Invalid choice${NC}"
        exit 1
        ;;
esac

echo -e "${GREEN}LICENSE file generated with $LICENSE_TYPE license!${NC}"

