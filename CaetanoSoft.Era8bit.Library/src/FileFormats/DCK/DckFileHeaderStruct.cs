/**
 * DckFileHeaderStruct.cs
 *
 * PURPOSE
 *  This is a library to read and write the contents of 8-bit related files (.TZX, .TAP, .DCK, .IMG, etc.).
 *  This class read and writes from the .DCK media file format that stores Timex Command Cartridges for the 
 *  Timex Sinclair/Computer 2068 (TS2068/TC2068) and Unipolbrit Komputer 2086 (UK2086).
 *
 * CONTACTS
 *  Bug reports and feature requests for the "Era 8-bit -- Library" project:
 *      https://github.com/caetanator/Era8Bit
 *
 * COPYRIGHT
 *  Copyright (C) 2016-2026  José Caetano Silva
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
 *  2016-12-01: Created.
 */

using System.Runtime.InteropServices;

namespace CaetanoSoft.Era8bit.FileFormats.DCK
{
    /// <summary>
    /// DCK file format is a simple little-endian structure that keeps information about memory content of various 
    /// Timex memory expansions, and information which chunks of extra memory are RAM chunks and which chunks are ROM chunks.
    /// <para>See <see href="https://rk.nvg.ntnu.no/sinclair/faq/fileform.html#DCK">Spectrum FAQ - File Formats</see> or 
    /// <see href="https://loadzx.com/timexcomputerworld/timex-cartridge/">Timex Computer World - Timex Command Cartridges</see> for more information.</para>
    /// <para><c>
    /// +---------------+-------------------------------------------------------------------+<br />
    /// |   Location    |                           Description                             |<br />
    /// +---------------+-------------------------------------------------------------------+<br />
    /// |               | Memory Bank ID:                                                   |<br />
    /// |       0       |     0     = DOCK bank (TCC ROM and/or RAM up to 64 KB)            |<br />
    /// |     (00H)     |   1 - 253 = Reserved banks (BEU RAM memory expansions of 64 KB)   |<br />
    /// |               |    254    = EXROM bank (Timex 2068 8 KB Extension ROM)            |<br />
    /// |               |    255    = HOME bank (Timex 2068 16 KB Home ROM + 48 KB RAM)     |<br />
    /// +---------------+-------------------------------------------------------------------+<br />
    /// |               | Memory Bank Chunk Type (8 bytes: 1 for each 8K chunk):            |<br />
    /// |      1-8      |   bit D0: 0=>ROM chunk; 1=>RAM chunk                              |<br />
    /// |   (01H-08H)   |   bit D1: 0=>Chunk present on file; 1=>Chunk not present on file  |<br />
    /// |               |   bits D2 - D7: Reserved (all zeros)                              |<br />
    /// +---------------+-------------------------------------------------------------------+<br />
    /// |               |                                                                   |<br />
    /// |      ...      | 8 KB memory chunks present on the file for this bank (see above)  |<br />
    /// |               |                                                                   |<br />
    /// +---------------+-------------------------------------------------------------------+<br />
    /// +---------------+-------------------------------------------------------------------+<br />
    /// |                   * Repeat the above for another bank if necessary *              |<br />
    /// +---------------+-------------------------------------------------------------------+<br />
    /// </c></para>
    /// </summary>
    /// <remarks>
    /// The 9 bytes little-endian structure starting at file location 0 (0000H), as the following representation:
    /// <para>
    /// <list type="table">
    ///     <listheader>
    ///         <term>Location</term>
    ///         <description>Description</description>
    ///     </listheader>
    ///     <item>
    ///         <term>0<br />(00H)<br /></term>
    ///         <description>
    ///			Memory Bank ID:<br />
    ///			<list type="bullet">
    ///			    <item>
    ///			        <term>0</term>
    ///			        <description>DOCK bank (TCC ROM and/or RAM up to 64 KB, in 8 KB chunks)</description>
    ///			    </item>
    ///			    <item>
    ///			        <term>1-253</term>
    ///			        <description>Reserved banks (BEU RAM memory expansions of 64 KB, in 8 KB chunks)</description>
    ///			    </item>
    ///			    <item>
    ///			        <term>254</term>
    ///			        <description>EXROM bank (Timex 2068 8 KB Extension ROM, starts at 4000h and repeats it self on this memory bank in all 
    ///			        8 KB chunks above and bellow )</description>
    ///			    </item>
    ///			    <item>
    ///			        <term>255</term>
    ///			        <description>HOME bank (Timex 2068 16 KB Home ROM + 48 KB RAM, in 8 KB chunks)</description>
    ///			    </item>
    ///			</list>
    ///			</description>
    ///     </item>
    ///     <item>
    ///         <term>1-8<br />(01H-08H)<br /></term>
    ///         <description>
    ///			Memory Bank Chunk Type (8 bytes: 1 for each 8K chunk):<br />
    ///			<list type="bullet">
    ///			    <item>
    ///			        <term>bit D0</term>
    ///			        <description>0=>ROM chunk; 1=>RAM chunk</description>
    ///			    </item>
    ///			    <item>
    ///			        <term>bit D1</term>
    ///			        <description>0=>Chunk present on file; 1=>Chunk not present on file</description>
    ///			    </item>
    ///			    <item>
    ///			        <term>bits D2 - D7</term>
    ///			        <description>Reserved (all zeros)</description>
    ///			    </item>
    ///			</list>
    ///			</description>
    ///     </item>
    ///     <item>
    ///			<term>...</term>
    ///			<description>8 KB memory chunks present on the file for this bank (see above)</description>
    ///	    </item>
    ///	    <item>
    ///			<term> </term>
    ///			<description> </description>
    ///	    </item>
    ///	    <item>
    ///			<term></term>
    ///			<description>* Repeat the above for another bank if necessary *</description>
    ///	    </item>
    /// </list>
    /// </para>
    /// </remarks>
    /// <copyright>(c) 2016-2021 by Jos� Caetano Silva</copyright>
    /// <license type="GPL-3">See LICENSE for full terms</license>
    [StructLayout(LayoutKind.Sequential, CharSet = CharSet.Ansi, Pack = 1, Size = 9)]
    public struct DckFileHeaderStruct
    {
        /// <summary>The memory bank identifier</summary>
        public byte MemoryBankID;

        /// <summary>The memory bank chunk type</summary>
        [MarshalAs(UnmanagedType.ByValArray, SizeConst = 8)]
        public byte[] MemoryBankChunkType;
    }
}
