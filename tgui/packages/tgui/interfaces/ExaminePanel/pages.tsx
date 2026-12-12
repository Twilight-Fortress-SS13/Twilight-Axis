// TA EDIT
import { useEffect, useMemo, useState } from 'react';
import { resolveAsset } from 'tgui/assets';
import { useBackend } from 'tgui/backend';
import { sanitizeText } from 'tgui/sanitize';
import { Box, Button, Image, Section, Stack } from 'tgui-core/components';
import type { ExaminePanelData } from './data';

const isValidAssetValue = (value?: string | null) =>
  !!value && value !== '0' && value !== '00';

const sanitizeMarkupValue = (value?: string | null) => {
  if (!value || value === '0' || value === '00') {
    return '';
  }
  return value;
};

const ExamineMarkup = ({ text }: { text: string }) => {
  const html = sanitizeText(text, false, [
    'a',
    'b',
    'blockquote',
    'br',
    'center',
    'code',
    'del',
    'div',
    'em',
    'font',
    'h1',
    'h2',
    'h3',
    'h4',
    'h5',
    'h6',
    'hr',
    'i',
    'li',
    'ol',
    'p',
    'pre',
    's',
    'span',
    'strong',
    'u',
    'ul',
  ]);
  return (
    <Box>
      {/* biome-ignore lint/security/noDangerouslySetInnerHtml: encoded in DM */}
      <span className="Chat" dangerouslySetInnerHTML={{ __html: html }} />
    </Box>
  );
};

// TA EDIT START
const ExamineMedia = ({ url }: { url: string }) => {
  if (/\.mp4(?:[?#]|$)/i.test(url)) {
    return (
      <video
        src={url}
        controls
        preload="metadata"
        style={{ maxWidth: '100%' }}
      />
    );
  }
  return <Image fixBlur={false} maxWidth="100%" src={url} />;
};
// TA EDIT END

export const FlavorTextPage = () => {
  const { data } = useBackend<ExaminePanelData>();
  const {
    flavor_text,
    flavor_text_nsfw,
    ooc_notes,
    ooc_notes_nsfw,
    headshot,
    artist_credit,
    artist_link,
    is_naked,
    ooc_extra_image,
    nsfw_ooc_extra_image,
    nsfw_examine_always,
  } = data;

  const [oocNotesIndex, setOocNotesIndex] = useState('SFW');
  const [flavorTextIndex, setFlavorTextIndex] = useState('SFW');

  const safeHeadshot = isValidAssetValue(headshot) ? headshot : null;
  const safeFlavorText = sanitizeMarkupValue(flavor_text);
  const safeFlavorTextNsfw = sanitizeMarkupValue(flavor_text_nsfw);
  const safeOocNotes = sanitizeMarkupValue(ooc_notes);
  const safeOocNotesNsfw = sanitizeMarkupValue(ooc_notes_nsfw);
  const canShowNsfwFlavor =
    (Boolean(safeFlavorTextNsfw) || // TA EDIT START
      isValidAssetValue(nsfw_ooc_extra_image)) &&
    Boolean(is_naked || nsfw_examine_always); // TA EDIT END

  // TA EDIT START
  useEffect(() => {
    if (flavorTextIndex === 'NSFW' && !canShowNsfwFlavor) {
      setFlavorTextIndex('SFW');
    }
  }, [canShowNsfwFlavor, flavorTextIndex]);
  // TA EDIT END

  return (
    <Stack fill>
      <Stack fill vertical>
        <Stack.Item align="center">
          {safeHeadshot ? (
            <img
              src={resolveAsset(safeHeadshot)}
              width="350px"
              height="350px"
            />
          ) : (
            <Box
              width="350px"
              height="350px"
              align="center"
              style={{
                display: 'flex',
                alignItems: 'center',
                justifyContent: 'center',
              }}
              color="gray"
            >
              No headshot available.
            </Box>
          )}
        </Stack.Item>
        <Stack.Item align="center">
          {artist_credit &&
            (artist_link ? (
              <a href={artist_link}>
                <Button tooltip={artist_link} width="350px">
                  Headshot by {artist_credit}
                </Button>
              </a>
            ) : (
              <Button width="350px">Headshot by {artist_credit}</Button>
            ))}
        </Stack.Item>
        <Stack.Item grow>
          <Stack fill>
            <Stack.Item grow width="300px">
              <Section
                scrollable
                fill
                title="OOC Notes"
                preserveWhitespace
                buttons={
                  <>
                    <Button
                      selected={oocNotesIndex === 'SFW'}
                      bold={oocNotesIndex === 'SFW'}
                      onClick={() => setOocNotesIndex('SFW')}
                      textAlign="center"
                      minWidth="60px"
                    >
                      SFW
                    </Button>
                    <Button
                      selected={oocNotesIndex === 'NSFW'}
                      disabled={!safeOocNotesNsfw}
                      bold={oocNotesIndex === 'NSFW'}
                      onClick={() => setOocNotesIndex('NSFW')}
                      textAlign="center"
                      minWidth="60px"
                    >
                      NSFW
                    </Button>
                  </>
                }
              >
                {oocNotesIndex === 'SFW' &&
                  (safeOocNotes ? (
                    <ExamineMarkup text={safeOocNotes} />
                  ) : (
                    <Box color="gray">No OOC notes available.</Box>
                  ))}

                {oocNotesIndex === 'NSFW' &&
                  (safeOocNotesNsfw ? (
                    <ExamineMarkup text={safeOocNotesNsfw} />
                  ) : (
                    <Box color="gray">No NSFW OOC notes available.</Box>
                  ))}
              </Section>
            </Stack.Item>
          </Stack>
        </Stack.Item>
      </Stack>

      <Stack.Item grow>
        <Section
          scrollable
          fill
          preserveWhitespace
          title="Flavor Text"
          buttons={
            <>
              <Button
                selected={flavorTextIndex === 'SFW'}
                bold={flavorTextIndex === 'SFW'}
                onClick={() => setFlavorTextIndex('SFW')}
                textAlign="center"
                width="60px"
              >
                SFW
              </Button>
              <Button
                selected={flavorTextIndex === 'NSFW'}
                disabled={!canShowNsfwFlavor}
                bold={flavorTextIndex === 'NSFW'}
                onClick={() => setFlavorTextIndex('NSFW')}
                textAlign="center"
                width="60px"
              >
                NSFW
              </Button>
            </>
          }
        >
          {flavorTextIndex === 'SFW' && (
            <>
              <ExamineMarkup text={safeFlavorText} />
              {/* TA EDIT START */}
              {isValidAssetValue(ooc_extra_image) && (
                <Box mt={1} textAlign="center">
                  <ExamineMedia url={ooc_extra_image} />
                </Box>
              )}
              {/* TA EDIT END */}
            </>
          )}

          {flavorTextIndex === 'NSFW' && (
            <>
              <ExamineMarkup text={safeFlavorTextNsfw} />
              {/* TA EDIT START */}
              {canShowNsfwFlavor && isValidAssetValue(nsfw_ooc_extra_image) && (
                <Box mt={1} textAlign="center">
                  <ExamineMedia url={nsfw_ooc_extra_image} />
                </Box>
              )}
              {/* TA EDIT END */}
            </>
          )}
        </Section>
      </Stack.Item>
    </Stack>
  );
};

export const ImageGalleryPage = () => {
  const { data } = useBackend<ExaminePanelData>();
  const {
    img_gallery,
    nsfw_img_gallery,
    is_naked,
    nsfw_examine_always,
  } = data;

  const [galleryMode, setGalleryMode] = useState<'SFW' | 'NSFW'>('SFW');

  const safeSfwGallery = useMemo(
    () => (img_gallery || []).filter(isValidAssetValue),
    [img_gallery],
  );

  const safeNsfwGallery = useMemo(
    () => (nsfw_img_gallery || []).filter(isValidAssetValue),
    [nsfw_img_gallery],
  );

  const images = galleryMode === 'NSFW' ? safeNsfwGallery : safeSfwGallery;
  const canShowNsfwGallery =
    safeNsfwGallery.length > 0 && Boolean(is_naked || nsfw_examine_always);

  // TA EDIT START
  useEffect(() => {
    if (galleryMode === 'NSFW' && !canShowNsfwGallery) {
      setGalleryMode('SFW');
    }
  }, [canShowNsfwGallery, galleryMode]);
  // TA EDIT END

  return (
    <Section
      title="Image Gallery"
      fill
      scrollable
      buttons={
        <>
          <Button
            selected={galleryMode === 'SFW'}
            bold={galleryMode === 'SFW'}
            onClick={() => setGalleryMode('SFW')}
            textAlign="center"
            minWidth="60px"
          >
            SFW
          </Button>
          <Button
            selected={galleryMode === 'NSFW'}
            disabled={!canShowNsfwGallery}
            bold={galleryMode === 'NSFW'}
            onClick={() => setGalleryMode('NSFW')}
            textAlign="center"
            minWidth="60px"
          >
            NSFW
          </Button>
        </>
      }
    >
      {images.length === 0 ? (
        <Box align="center" color="gray">
          No images available.
        </Box>
      ) : (
        <Stack fill justify="space-evenly">
          {images.map((val) => (
            <Stack.Item grow key={val}>
              <Section align="center">
                <Image
                  fixBlur={false} // TA EDIT
                  maxHeight="100%"
                  maxWidth="100%"
                  src={resolveAsset(val)}
                />
              </Section>
            </Stack.Item>
          ))}
        </Stack>
      )}
    </Section>
  );
};
