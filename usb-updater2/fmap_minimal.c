/* Minimal, updater-only subset of libfmap. */
#include <stddef.h>
#include <stdint.h>
#include <string.h>

#include <fmap.h>

static size_t fmap_total_size(const struct fmap *fmap)
{
	return sizeof(*fmap) + fmap->nareas * sizeof(struct fmap_area);
}

long int fmap_find(const uint8_t *image, unsigned int image_len)
{
	const size_t signature_len = sizeof(FMAP_SIGNATURE) - 1U;
	size_t offset;

	if (!image || image_len < signature_len) {
		return -1;
	}

	for (offset = 0; offset + signature_len <= image_len; ++offset) {
		const struct fmap *fmap;

		if (memcmp(image + offset, FMAP_SIGNATURE, signature_len) != 0) {
			continue;
		}

		if (offset + sizeof(struct fmap) > image_len) {
			return -1;
		}

		fmap = (const struct fmap *)(image + offset);
		if (offset + fmap_total_size(fmap) > image_len) {
			return -1;
		}

		return (long int)offset;
	}

	return -1;
}

const struct fmap_area *fmap_find_area(const struct fmap *fmap,
				       const char *name)
{
	uint16_t i;

	if (!fmap || !name) {
		return NULL;
	}

	for (i = 0; i < fmap->nareas; ++i) {
		if (strncmp((const char *)fmap->areas[i].name, name,
			    FMAP_STRLEN) == 0) {
			return &fmap->areas[i];
		}
	}

	return NULL;
}
