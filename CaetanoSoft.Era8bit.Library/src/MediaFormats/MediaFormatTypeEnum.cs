/**
 * MediaFormatTypeEnum.cs
 *
 * PURPOSE
 *  This is a library to read and write the contents of 8-bit related files (.TZX, .TAP, .DCK, .IMG, etc.).
 *  This interface defines the methods necessary for all the media file types.
 *
 * CONTACTS
 *  Bug reports and feature requests for the "Era 8-bit -- Library" project:
 *      https://github.com/caetanator/Era8Bit
 *
 * COPYRIGHT
 *  Copyright (C) 2016-2021  José Caetano Silva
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
 *  2016-12-20: Created.
 *  2021-04-23: Major re-wright.
 */

namespace CaetanoSoft.Era8bit.MediaFormats
{
    /// <summary>
    /// Enumeration that identifies the type of media.
    /// </summary>
    public enum MediaFormatTypeEnum
    {
        /// <summary>
        /// Unknown media format type.
        /// </summary>
        Unknown,

        /// <summary>
        /// Tape/Cassette media format type.
        /// </summary>
        Tape,

        /// <summary>
        /// Floppy Disk/Diskette media format type.
		/// <para>Used by  ZX Spectrum +3, +3B, Timex FDD 3 and 3000, etc..</para>
        /// </summary>
        FloppyDisk,

        /// <summary>
        /// Hard Disk media format type.
        /// </summary>
        HardDisk,

        /// <summary>
        /// Microdrive tape cartridge media format type.
        /// <para>Used by Sinclair ZX Interface I and Sinclair QL Microdrives.</para>
        /// </summary>
        MicrodriveCartridge,

        /// <summary>
        /// ROM and/or RAM memory cartridge media format type.
		/// <para>Used by Sinclair ZX Interface II and Timex TS/TC 2068.</para>
        /// </summary>
        Cartridge,

        /// <summary>
        /// Screen Dump image media format type.
        /// </summary>
        ScreenDump
    };
}
