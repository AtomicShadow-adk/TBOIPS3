#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <io/pad.h>
#include <sysmodule/sysmodule.h>

int main(int argc, char *argv[]) {
    padInfo padinfo;
    padData paddata;

    ioPadInit(7);

    while (1) {
        ioPadGetInfo(&padinfo);
        for (int i = 0; i < MAX_PADS; i++) {
            if (padinfo.status[i]) {
                ioPadGetData(i, &paddata);
                if (paddata.BTN_START) {
                    ioPadEnd();
                    return 0;
                }
            }
        }
        usleep(16666); // ~60 FPS
    }

    ioPadEnd();
    return 0;
}
