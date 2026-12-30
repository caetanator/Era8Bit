/**
 * MemoryBankChunkTypeEnum.cs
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
 
using System;
using System.Collections.Generic;
using System.Text;

namespace CaetanoSoft.Era8bit.Memory
{
    /// <summary>
    ///   <br />
    /// </summary>
    public enum MemoryBankChunkTypeEnum
    {
        /// <summary>
        /// Unknown memory chunk.
        /// </summary>
        Unknown = -1,

        /// <summary>
        /// ROM memory chunk, not present, use the system memory bank ROM or RAM.
        /// </summary>
        SYS_BANK_MEM = 0,

        /// <summary>
        /// Volatile RAM memory chunk.<br />
        /// RAM will be lost on power-down or reboot.
        /// </summary>
        RAM_Volatile = 1,

        /// <summary>
        /// ROM memory chunk.<br />
        /// Chunk can only be read.
        /// </summary>
        ROM = 2,

        /// <summary>
        /// Static RAM memory chunk.<br />
        /// RAM must be saved to not be lost on power-down or reboot.
        /// </summary>
        RAM_Static = 3,
    };
}
