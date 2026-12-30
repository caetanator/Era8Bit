/**
 * EnumOS2Huffman1DHalftoning.cs
 *
 * PURPOSE
 *  This enumeration contains all possible Huffman 1D Halftoning values for IBM OS/2 BMP v2 bitmaps.
 *  Introduced in IBM OS/2 2.0.
 *
 * CONTACTS
 *  For any question or bug report, regarding any portion of the "CaetanoSoft.Library -- Graphics" project:
 *      https://github.com/caetanator/Era8Bit
 *
 * COPYRIGHT
 *  Copyright (C) 2016-2024  José Caetano Silva
 *  
 *  This program is free software: you can redistribute it and/or modify
 *  it under the terms of the GNU General Public License as published by
 *  the Free Software Foundation, either version 3 of the License, or
 *  (at your option) any later version.
 *  
 *  This program is distributed in the hope that it will be useful,
 *  but WITHOUT ANY WARRANTY; without even the implied warranty of
 *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 *  GNU General Public License for more details.
 *  
 *  You should have received a copy of the GNU General Public License
 *  along with this program.  If not, see <http://www.gnu.org/licenses/>.
 *
 * HISTORY
 *  2009-09-15: Created.
 *  2017-04-13: Major rewrite.
 *  2023-09-16: Renamed and updated.
 *  2024-12-10: More documentation updates.
 */

using System.Runtime.InteropServices;

namespace CaetanoSoft.Graphics.FileFormats.BMP.Win32Structures
{
    /// <summary>
    /// This is the IBM OS/2 2.x (and above) BMP v2 Huffman 1D HalftoningMethod Halftoning used to compress the stored 1-bpp bitmap data (pixels).
    /// For use in <c>OS22XBITMAPHEADER.usRendering</c> field..
    /// <para>Supported since IBM OS/2 2.0.</para>
    /// <seealso href="http://www.fileformat.info/format/os2bmp/egff.htm">See this FileFormat link for more information.</seealso>
    /// <seealso href="https://en.wikipedia.org/wiki/BMP_file_format">See this Wikipedia link for more information.</seealso>
    /// </summary>
    internal enum EnumOS2Huffman1DHalftoning : ushort
    {
        /// <summary>
        /// No halftoning. Same as <c>BRH_NOTHALFTONED</c> macro of the OS/2 2.0 and above SDK.
        /// </summary>
        NoHalftoning = 0,

        /// <summary>
        /// Error-diffusion halftoning. Same as <c>BRH_ERRORDIFFUSION</c> macro of the OS/2 2.0 and above SDK.
        /// </summary>
        ErrorDiffusion = 1,

        /// <summary>
        /// Processing Algorithm for Non-coded Document Acquisition (PANDA) halftoning. 
        /// Same as <c>BRH_PANDA</c> macro of the OS/2 2.0 and aboveSDK.
        /// </summary>
        PANDA = 2,

        /// <summary>
        /// Super-circle halftoning. Same as <c>BRH_SUPERCIRCLE</c> macro of the OS/2 2.0 and above SDK.
        /// </summary>
        SuperCircle = 3
    }
}
