# Memory of the Loom benches on Linux

| | |
| --- | --- |
| Loom commit | `24925360` |
| Machine | GitHub `ubuntu-24.04` runner, x86-64, Xvfb 1920×1440 |
| Build | LoomDesktop package, release, Swift 6.2.3 |
| Measured | 24 December 2026, 13:14 to 14:58 UTC |
| Benches | 34, 3 runs each, 33 with results |
| Peak | `VmHWM`, resident memory, MB = 1,048,576 bytes |
| CPU per frame | processor time of the process divided by frames |

## Summary

| Peak MB | |
| --- | ---: |
| Lowest | 69.0 |
| Median bench | 102.5 |
| Highest | 262.3 |
| Benches over 100 MB | 17 of 33 |
| Benches over 150 MB | 5 of 33 |
| Largest spread between runs of one bench | 8.9 |

## Peak memory and CPU per bench

| Bench | Run 1 | Run 2 | Run 3 | Median MB | Spread MB | CPU ms per frame (median) | Frames | Growth in the last run, MB |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| everything-window | 253.9 | 262.8 | 262.3 | 262.3 | 8.9 | 20.48 | 240 | 0.0 |
| media-viewer-morph | 227.9 | 231.1 | 229.0 | 229.0 | 3.2 | 25.95 | 240 | 0.0 |
| media-grid-zoom | 195.2 | 195.2 | 194.9 | 195.2 | 0.3 | 18.86 | 240 | 0.1 |
| chat-emoji-wall | 162.6 | 164.5 | 164.5 | 164.5 | 1.9 | 6.44 | 240 | 0.0 |
| emoji-picker-fling | 151.2 | 151.4 | 151.0 | 151.2 | 0.4 | 3.97 | 240 | 0.0 |
| media-grid-fling | 148.6 | 146.8 | 149.1 | 148.6 | 2.3 | 5.54 | 240 | 0.1 |
| gift-grid-live | 145.6 | 145.0 | 146.0 | 145.6 | 1.0 | 11.03 | 240 | 0.5 |
| sticker-grid-fling | 142.6 | 142.3 | 142.4 | 142.4 | 0.3 | 4.43 | 240 | 0.0 |
| chat-fling-live | 131.8 | 131.8 | 131.9 | 131.8 | 0.1 | 5.39 | 240 | 0.0 |
| chatlist-animated-rows | 131.2 | 131.3 | 130.6 | 131.2 | 0.7 | 9.90 | 240 | 1.4 |
| chat-history-prepend | 128.6 | 128.5 | 129.1 | 128.6 | 0.6 | 3.62 | 240 | 2.9 |
| profile-parallax | 124.8 | 128.5 | 128.1 | 128.1 | 3.7 | 3.88 | 240 | 0.0 |
| chat-albums-loading | 123.8 | 122.7 | 123.2 | 123.2 | 1.1 | 2.99 | 240 | 0.0 |
| chat-context-menu | 118.0 | 121.2 | 117.4 | 118.0 | 3.8 | 39.69 | 240 | 0.0 |
| chat-glass-chrome | 115.6 | 115.4 | 115.5 | 115.5 | 0.2 | 3.71 | 240 | 0.0 |
| search-results-fling | 108.6 | 110.9 | 109.7 | 109.7 | 2.3 | 2.01 | 240 | 0.0 |
| nested-cards | 102.5 | 102.3 | 103.2 | 102.5 | 0.9 | 4.74 | 240 | 1.2 |
| theme-switch | 99.9 | 97.7 | 99.5 | 99.5 | 2.2 | 3.00 | 240 | 0.0 |
| chat-selection | 99.3 | 99.7 | 99.0 | 99.3 | 0.7 | 5.21 | 240 | 0.0 |
| chat-stream-burst | 94.5 | 96.6 | 95.8 | 95.8 | 2.1 | 5.26 | 240 | 0.0 |
| sidebar-drag-reflow | 91.4 | 91.8 | 91.0 | 91.4 | 0.8 | 6.30 | 240 | 0.0 |
| player-morph-glass | 90.0 | 90.6 | 89.3 | 90.0 | 1.3 | 5.12 | 240 | 0.0 |
| voice-playback | 87.6 | 87.3 | 85.8 | 87.3 | 1.8 | 5.13 | 240 | 0.0 |
| push-while-streaming | 81.9 | 81.8 | 81.4 | 81.8 | 0.5 | 4.29 | 240 | 0.0 |
| chat-rich-text | 80.5 | 81.5 | 80.9 | 80.9 | 1.0 | 3.38 | 240 | 0.0 |
| search-typing | 80.0 | 80.0 | 80.4 | 80.0 | 0.4 | 2.49 | 240 | 0.0 |
| chatlist-folders | 75.6 | 75.4 | 73.6 | 75.4 | 2.0 | 2.07 | 240 | 0.0 |
| modal-over-list | 74.0 | 74.3 | 74.1 | 74.1 | 0.3 | 4.24 | 240 | 0.0 |
| chatlist-live | 72.7 | 72.5 | 73.2 | 72.7 | 0.7 | 3.02 | 240 | 0.0 |
| stories-collapse | 70.8 | 70.5 | 71.1 | 70.8 | 0.6 | 6.50 | 240 | 0.0 |
| chatlist-hover-sweep | 70.7 | 70.5 | 70.8 | 70.7 | 0.3 | 3.74 | 240 | 0.0 |
| chatlist-reorder | 70.8 | 70.3 | 70.3 | 70.3 | 0.5 | 2.71 | 240 | 0.0 |
| emoji-search-morph | 69.1 | 69.0 | 68.5 | 69.0 | 0.6 | 3.17 | 240 | 0.0 |

## What the memory is, at the highest sample of run 1

Resident MB, sampled every 0.15 s. Bench files are the temporary files the bench maps. Other holds system libraries, fonts, the stack and small mappings. Dirty counts the 25 largest mappings.

| Bench | Total | Heap | Bench files | Frame buffer | Anonymous | LoomDesktop | libloom_gpui | Other | Dirty |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| everything-window | 254.0 | 69.2 | 109.5 | 12.5 | 4.7 | 25.7 | 22.9 | 9.5 | 89.5 |
| media-viewer-morph | 227.9 | 95.3 | 48.0 | 9.3 | 19.0 | 24.8 | 22.9 | 8.6 | 174.5 |
| media-grid-zoom | 194.9 | 75.3 | 48.0 | 9.3 | 6.0 | 26.9 | 21.9 | 7.5 | 141.4 |
| chat-emoji-wall | 162.6 | 36.7 | 63.5 | 3.9 | 1.7 | 24.9 | 22.9 | 9.0 | 108.7 |
| emoji-picker-fling | 151.2 | 25.7 | 63.5 | 2.7 | 1.6 | 26.2 | 22.4 | 9.1 | 96.3 |
| media-grid-fling | 149.0 | 27.9 | 48.0 | 9.3 | 7.9 | 26.3 | 22.0 | 7.6 | 95.9 |
| gift-grid-live | 146.1 | 18.0 | 63.5 | 4.5 | 1.6 | 27.2 | 22.5 | 8.8 | 90.4 |
| sticker-grid-fling | 142.6 | 18.7 | 63.5 | 2.7 | 1.6 | 26.4 | 22.1 | 7.6 | 89.3 |
| chatlist-animated-rows | 132.6 | 15.9 | 53.0 | 2.7 | 1.6 | 27.3 | 22.9 | 9.2 | 76.2 |
| chat-fling-live | 131.8 | 49.2 | 14.0 | 5.0 | 4.4 | 27.0 | 22.9 | 9.3 | 75.7 |
| chat-history-prepend | 131.4 | 24.1 | 29.1 | 5.0 | 13.6 | 27.1 | 22.9 | 9.6 | 74.8 |
| profile-parallax | 125.3 | 15.8 | 48.0 | 2.4 | 4.4 | 24.8 | 22.4 | 7.5 | 73.5 |
| chat-albums-loading | 123.8 | 18.6 | 26.0 | 5.0 | 14.7 | 27.2 | 22.9 | 9.4 | 67.4 |
| chat-context-menu | 118.5 | 40.0 | 10.4 | 5.0 | 3.8 | 27.1 | 22.8 | 9.4 | 62.3 |
| chat-glass-chrome | 115.6 | 24.7 | 12.0 | 5.0 | 14.2 | 27.2 | 22.9 | 9.6 | 58.9 |
| search-results-fling | 108.6 | 11.6 | 34.0 | 2.7 | 4.0 | 24.7 | 22.6 | 9.0 | 55.1 |
| nested-cards | 103.7 | 9.6 | 29.0 | 3.9 | 2.8 | 26.8 | 22.6 | 9.0 | 48.2 |
| theme-switch | 99.9 | 13.1 | 15.4 | 7.8 | 4.3 | 27.0 | 22.8 | 9.5 | 43.7 |
| chat-selection | 99.4 | 10.5 | 10.4 | 5.0 | 13.6 | 27.7 | 22.9 | 9.3 | 42.6 |
| chat-stream-burst | 94.5 | 18.7 | 1.4 | 5.0 | 11.6 | 24.9 | 22.9 | 10.0 | 39.8 |
| sidebar-drag-reflow | 91.4 | 16.9 | 4.0 | 7.8 | 3.6 | 26.8 | 22.8 | 9.5 | 35.3 |
| player-morph-glass | 90.4 | 23.7 | 1.0 | 2.7 | 4.3 | 26.8 | 22.9 | 9.0 | 34.6 |
| voice-playback | 87.6 | 11.3 | 0.0 | 5.0 | 11.6 | 27.3 | 22.9 | 9.5 | 30.9 |
| push-while-streaming | 81.9 | 18.5 | 0.0 | 2.7 | 1.8 | 27.3 | 22.5 | 9.1 | 26.0 |
| chat-rich-text | 80.5 | 15.2 | 0.0 | 5.0 | 1.7 | 26.1 | 22.8 | 9.7 | 24.8 |
| search-typing | 80.0 | 17.8 | 0.0 | 2.7 | 1.8 | 26.6 | 22.5 | 8.6 | 25.1 |
| chatlist-folders | 75.6 | 13.4 | 0.0 | 2.2 | 1.7 | 26.8 | 22.5 | 9.0 | 20.2 |
| modal-over-list | 74.0 | 11.1 | 0.0 | 2.7 | 1.7 | 26.7 | 22.8 | 9.0 | 18.5 |
| chatlist-live | 72.7 | 10.6 | 0.0 | 2.2 | 1.7 | 26.8 | 22.5 | 8.9 | 17.3 |
| chatlist-reorder | 70.8 | 8.7 | 0.0 | 2.2 | 1.8 | 26.8 | 22.5 | 8.8 | 15.5 |
| stories-collapse | 70.8 | 7.8 | 0.0 | 2.4 | 1.8 | 27.2 | 22.9 | 8.7 | 14.9 |
| chatlist-hover-sweep | 70.7 | 8.4 | 0.0 | 2.5 | 1.6 | 26.8 | 22.5 | 8.9 | 15.3 |
| emoji-search-morph | 69.1 | 6.6 | 0.0 | 2.7 | 1.7 | 26.8 | 22.4 | 8.9 | 13.8 |

## Allocations

| Bench (heaptrack) | Allocations | Temporary | Not freed at exit |
| --- | ---: | ---: | ---: |
| chat-fling-live | 572,925 | 104,198 | 86,294 |

## Without a result

| What | Reason |
| --- | --- |
| window-resize | the bench needs a 1760×1200 window and got 1500×1360 |
| macOS | the job was cancelled after 15 minutes |
| Windows | not measured |
| Heap call stacks | heaptrack ran for one bench of six, without a stack report |
