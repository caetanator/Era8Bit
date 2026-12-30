/**
 * Win32TriplePalette.cs
 *
 * PURPOSE
 *  This represents a BGR (Blue, Green and Blue) color entry on a color table/palette of a Microsoft Windows BMP v2
 *  (RGBTRIPLE structure) and IBM OS/2 BMP v1 (OS21XPALETTEELEMENT structure) bitmap.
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
 */

using System.Runtime.InteropServices;

namespace CaetanoSoft.Graphics.FileFormats.BMP.Win32Structures
{
    /// <summary>
    /// This represents a BGR (Blue, Green and Blue) color entry on a color table/palette of a Microsoft Windows BMP v2
    /// (RGBTRIPLE structure) and IBM OS/2 BMP v1 (OS21XPALETTEELEMENT structure) bitmap.
    /// <para>Supported since Windows 2.0, Windows NT 3.1, Windows CE 2.0 and OS/2 1.0.</para>
    /// <para>Implemented on Microsoft Windows BMP v2 and IBM OS/2 BMP v1 format.</para>
    /// <seealso href="https://msdn.microsoft.com/en-us/library/dd162939(v=vs.85).aspx">See this MSDN link for more information.</seealso>
    /// </summary>
    /// <remarks>
    /// Make shore that <c>sizeof(Win32TriplePalette)</c> returns the size of 3 bytes and is byte aligned.
    /// All structure fields are stored little-endian on the file.
    /// </remarks>
    [StructLayout(LayoutKind.Sequential, Pack = 1, Size = 3)]
    internal struct Win32TriplePalette
    {
        /// <summary>
        /// Specifies the intensity of blue in the color in the range 0 to 255.
        /// </summary>
        public byte Blue;

        /// <summary>
        /// Specifies the intensity of green in the color in the range 0 to 255.
        /// </summary>
        public byte Green;

        /// <summary>
        /// Specifies the intensity of red in the color in the range 0 to 255.
        /// </summary>
        public byte Red;
    }
}
