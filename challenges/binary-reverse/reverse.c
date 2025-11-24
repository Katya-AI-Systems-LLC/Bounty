\
#include <stdio.h>
#include <string.h>
int main(int argc, char **argv){
    // naive check - the real challenge is to reverse this binary and find the check string
    const char *secret = "RECHAIN{reverse_me_2025}";
    if(argc>1 && strcmp(argv[1], secret)==0){
        printf("Flag accepted: %s\n", secret);
        return 0;
    }
    printf("Usage: %s <password>\n", argv[0]);
    return 0;
}
