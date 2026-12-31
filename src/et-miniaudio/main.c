/*
 * Author  : Gaston Gonzalez
 * Date    : 31 December 2026
 * Purpose : Maps an ET_AUDIO ALSA device to miniaudio device indices.
 *
 * Exit Status:
 *   0 - Input and output devices found and JSON generated
 *   1 - ET_AUDIO device not found or enumeration failed
 */

#include <stdio.h>
#include <string.h>

#define MA_NO_DECODING
#define MA_NO_ENCODING
#define MA_NO_GENERATION
#define MA_NO_RESOURCE_MANAGER
#define MA_NO_NODE_GRAPH
#define MA_NO_ENGINE
#define MINIAUDIO_IMPLEMENTATION
#include "miniaudio.h"

#define PROC_ALSA_PATH_FMT "/proc/asound/card%d/id"

int get_alsa_card_id(int card, char *id_buf, size_t buf_size) {
    char path[64];
    snprintf(path, sizeof(path), PROC_ALSA_PATH_FMT, card);
    FILE *f = fopen(path, "r");
    if (!f) return -1;
    if (!fgets(id_buf, buf_size, f)) {
        fclose(f);
        return -1;
    }
    id_buf[strcspn(id_buf, "\n")] = 0;
    fclose(f);
    return 0;
}

struct device_indices {
    int input_count, output_count;
    int input_index, output_index;
};

static ma_bool32 enumerate_device(ma_context *ctx, ma_device_type type,
                                  const ma_device_info *info, void *user) {
    struct device_indices *indices = user;
    int index, card, device;
    char card_id[64], extra;
    (void)ctx;

    if (type == ma_device_type_capture)
        index = indices->input_count++;
    else if (type == ma_device_type_playback)
        index = indices->output_count++;
    else
        return MA_TRUE;

    if (sscanf(info->id.alsa, ":%d,%d%c", &card, &device, &extra) != 2)
        return MA_TRUE;
    if (get_alsa_card_id(card, card_id, sizeof(card_id)) != 0 ||
        strcmp(card_id, "ET_AUDIO") != 0)
        return MA_TRUE;

    if (type == ma_device_type_capture && indices->input_index < 0)
        indices->input_index = index;
    else if (type == ma_device_type_playback && indices->output_index < 0)
        indices->output_index = index;

    return MA_TRUE;
}

int main(void) {
    ma_context ctx;
    ma_backend backend = ma_backend_alsa;
    struct device_indices indices = {0, 0, -1, -1};
    ma_result result = ma_context_init(&backend, 1, NULL, &ctx);
    if (result != MA_SUCCESS) {
        fprintf(stderr, "miniaudio: %s\n", ma_result_description(result));
        return 1;
    }

    result = ma_context_enumerate_devices(&ctx, enumerate_device, &indices);
    ma_context_uninit(&ctx);
    if (result != MA_SUCCESS) {
        fprintf(stderr, "miniaudio: %s\n", ma_result_description(result));
        return 1;
    }
    if (indices.input_index < 0 || indices.output_index < 0)
        return 1;

    printf("{\n");
    printf("  \"input_index\": %d,\n", indices.input_index);
    printf("  \"output_index\": %d\n", indices.output_index);
    printf("}\n");
    return 0;
}
