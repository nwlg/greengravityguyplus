#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>

#define MAX_SONG_SIZE 16 * 1024

const uint8_t HEADER[6] = {0x4D, 0x42, 0x4D, 0x53, 0x10, 0x08}; /* 'MBMS1008' */
const char XLFO_STR[] = "XLFO";
FILE *in, *out;

int main(int argc, char const *argv[])
{
    uint8_t FILE_HEADER[6];
    uint8_t DATA[MAX_SONG_SIZE];
    uint8_t LOAD_BUFFER[3];
    uint32_t offset = 2;        /* reserva dos bytes al principio */
    uint32_t readed;

    in = fopen(argv[1], "rb");
    out = fopen(argv[2], "wb");

    /* lee el header */
    fread(FILE_HEADER, sizeof(uint8_t), 6, in);

    /* lo comprobamos */
    if (memcmp(HEADER, FILE_HEADER, 6) != 0)
    {
        printf("Not a valid MWM file in USER mode\n");
        fclose(in);
        fclose(out);

        return 0;
    }

    /* lee los datos de los instrumentos y sus volumenes */
    /* destruimos el header */
    readed = fread(DATA + offset, sizeof(uint8_t), 278, in);
    offset += readed;

    uint32_t xlength = DATA[2];
    xlength++;
    printf("xlength %d (0x%02X) bytes\n", xlength, xlength);

    /* lee los patterns (xlenght en total) */
    readed = fread(DATA + offset, sizeof(uint8_t), xlength, in);
    uint32_t pattern_offset = offset;
    offset += readed;

    /* chequea patterns */
    /* hay xlenght patterns a partir de pattern_offset en DATA */
    uint8_t hi_pattern = 0;

    for (uint32_t i = 0; i < xlength; ++i)
    {
        uint8_t current_pattern = DATA[pattern_offset + i];
        if (current_pattern > hi_pattern)
            hi_pattern = current_pattern;
    }

    printf("Hightest pattern: 0x%02X\n", hi_pattern);

    hi_pattern = (hi_pattern + 1) * 2;

    printf("Read %d (0x%02X) bytes next\n", hi_pattern, hi_pattern);

    /* lee # hi_pattern pattern addresses */
    readed = fread(DATA + offset, sizeof(uint8_t), hi_pattern, in);
    offset += readed;

    /* lee 3 bytes de control */
    fread(LOAD_BUFFER, sizeof(uint8_t), 3, in);

    /* chequeo el tercero */
    uint8_t control = LOAD_BUFFER[2];
    printf("Control byte is 0x%02X\n", control);

    /* chequeo el tercer byte */
    if (control == 0)
    {
        printf("Stop Loading\n");

        fclose(in);
        fclose(out);

        return 0;
    }

    /* read block */
    /* solo un bloque de como mucho 16 KB */
    uint16_t len_block = 0;
    memcpy(&len_block, LOAD_BUFFER, 2);
    printf("Read block of %d (0x%04X) bytes\n", len_block, len_block);

    readed = fread(DATA + offset, sizeof(uint8_t), len_block, in);
    offset += readed;

    /* avanza tres bytes el puntero del fichero */
    fread(LOAD_BUFFER, sizeof(uint8_t), 3, in);

    /* leo informacion sobre XLFO */
    char XLFO[5] = "    ";
    fread(XLFO, sizeof(char), 4, in);

    if (strcmp(XLFO, XLFO_STR) != 0)
    {
        printf("File has no XLFO info\n");

        /* pone a cero el puntero inicial */
        memset(DATA, 0, 2);

        fclose(in);
        fwrite(DATA, sizeof(uint8_t), offset, out);
        fclose(out);

        return 0;
    }

    printf("File has XLFO info at offset 0x%04X\n", offset);

    /* coloca un puntero a los datos del XLFO al principio del fichero */
    memcpy(DATA, &offset, 2);

    /* leo los 18 bytes del XLFO al final del fichero */
    readed = fread(DATA + offset, sizeof(uint8_t), 18, in);
    uint16_t xlfo_data_offset = offset;
    offset += readed;

    fclose(in);
    fwrite(DATA, sizeof(uint8_t), offset, out);
    fclose(out);

    return 0;
}
