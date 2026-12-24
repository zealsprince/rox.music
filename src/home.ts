// The home page's demonstrations. Bundled by scripts/build-enhance.ts to
// static/js/home.js and loaded by that page alone. The markup is complete
// without it: every drawing here starts from what the server rendered.

import { wireCollection } from './home/collection'
import { wireDepth } from './home/depth'
import { wireDither } from './home/dither'
import { wireFootage } from './home/footage'
import { wireGlass } from './home/glass'
import { wireHeadline } from './home/headline'
import { wireJackets } from './home/jackets'
import { wireMilkdrop } from './home/milkdrop'
import { wireRadio } from './home/radio'
import { wireRidges } from './home/ridges'
import { wireSound } from './home/sound'
import { wireStage } from './home/stage'
import { wireTabs } from './home/tabs'
import { wireTwoLines } from './home/twolines'

wireHeadline()
wireRidges()
wireStage()
wireCollection()
wireTabs()
wireSound()
wireFootage()
wireDither()
wireDepth()
wireGlass()
wireMilkdrop()
wireRadio()
wireTwoLines()
wireJackets()
