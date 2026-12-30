/**
 * EnumColorSpace.cs
 *
 * PURPOSE
 *  This enumeration contains all possible Color Space values for Microsoft Windows BMP v4 and v5 bitmaps.
 *  Introduced in Microsoft's Windows 98 and Windows 2000.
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
    /// The color space used on the Microsoft Windows BMP v4 (and later versions) image DIB or file.
    /// <seealso href="https://msdn.microsoft.com/en-us/library/dd183381(v=vs.85).aspx">See this MSDN link for more information.</seealso>
    /// </summary>
    internal enum EnumColorSpace : uint
    {
        // ** Values for Microsoft Windows BMP v4

        /// <summary>
        /// The endpoints and gamma values are given in the appropriate fields.
        /// <para>
        /// Equals 0x00000000 (in hexadecimal). Same as <c>LCS_CALIBRATED_RGB</c> in 
        /// Windows BMP v4 SDK.
        /// </para>
        /// </summary>
        Calibrated_RGB = 0x00000000,

        /// <summary>
        /// Use destination device RGB. The endpoints and gamma values fields, are ignored.
        /// <para>
        /// Equals 0x00000001 (in hexadecimal).
        /// </para>
        /// </summary>
        Device_RGB = 0x00000001,

        /// <summary>
        /// Use destination device CMYK. The endpoints and gamma values fields, are ignored.
        /// <para>
        /// Equals 0x00000002 (in hexadecimal).
        /// </para>
        /// </summary>
        Device_CMYK = 0x00000002,

        /// <summary>
        /// The bitmap is in sRGB color space.
        /// <para>
        /// Equals 'sRGB' (in ASCII) or 0x73524742 (in hexadecimal). Same as <c>LCS_sRGB</c> in 
        /// Windows BMP v4 SDK.
        /// </para>
        /// </summary>
        SRGB = 0x73524742,

        /// <summary>
        /// The bitmap is in the system default color space: sRGB.
        /// <para>
        /// Equals 'Win ' (in ASCII) or 0x57696E20 (in hexadecimal). Same as <c>LCS_WINDOWS_COLOR_SPACE</c> in 
        /// Windows BMP v4 SDK.
        /// </para>
        /// </summary>
        WindowsColorSpace = 0x57696E20,

        // ** Values added for Microsoft Windows BMP v5

        /// <summary>
        /// This value indicates that <c>ProfileOffset</c> points to the ICC color space file name (in ASCII Code Page 1252) of the profile to use (gamma and endpoints values are ignored).
        /// <para>
        /// Equals 'LINK' (in ASCII) or 0x4C494E4B (in hexadecimal). Same as <c>LCS_PROFILE_LINKED</c> in 
        /// Windows BMP v5 SDK.
        /// </para>
        /// </summary>
        ProfileLinked = 0x4C494E4B,

        /// <summary>
        /// Indicates that <c>ProfileOffset</c> points to a memory buffer that contains the profile to be used (gamma and endpoints values are ignored).
        /// <para>
        /// Equals 'MBED' (in ASCII) or 0x4D424544 (in hexadecimal). Same as <c>LCS_PROFILE_EMBEDDED</c> in 
        /// Windows BMP v5 SDK.
        /// </para>
        /// </summary>
        ProfileEmbedded = 0x4D424544
    }
}
