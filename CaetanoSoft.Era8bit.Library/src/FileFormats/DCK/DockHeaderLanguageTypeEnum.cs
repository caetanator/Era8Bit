/**
 * DockHeaderLanguageTypeEnum.cs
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
 
using System;
using System.Collections.Generic;
using System.Text;

namespace CaetanoSoft.Era8bit.FileFormats.DCK
{
    /// <summary>
    /// This enumeration contains the two possible program language type implementation on 
    /// AROS (Application ROM Oriented Software) and one for the LROS (Language ROM Oriented Software), 
    /// DOCK memory bank cartridge , for the Timex Command Cartridge (TCC) of a Timex/Sinclair 2068 (TS2068) 
    /// or Timex Computer 2068 (TC2068):
    /// <para>
    /// <list type="bullet">
    ///     <item>
    ///         <term>0</term>
    ///         <description>
    ///			LROS =&gt; Not Used [must be 0]
    ///			</description>
    ///     </item>
    ///     <item>
    ///         <term>1</term>
    ///         <description>
    ///			AROS =&gt; Timex 2068 BASIC [with optional machine code]
    ///			</description>
    ///     </item>
    ///     <item>
    ///         <term>2</term>
    ///         <description>
    ///			AROS =&gt; Zilog Z80 Machine Code [only]
    ///			</description>
    ///     </item>
    /// </list>
    /// </para>
    /// See <see cref="CaetanoSoft.Era8bit.FileFormats.DCK.DockHeaderArosStruct.LanguageType"/> and <see cref="CaetanoSoft.Era8bit.FileFormats.DCK.DockHeaderLrosStruct.LanguageType"/> 
    /// for more information.
    /// </summary>
    public enum DockHeaderLanguageTypeEnum : byte
    {
        /// <summary>
        /// LROS =&gt; Not used, ROM and LROS cartridges are always in Z80 machine code
        /// </summary>
        NotUsed = 0,

        /// <summary>
        /// AROS =&gt; Timex 2068 BASIC [with optional machine code]
        /// </summary>
        BASIC = 1,

        /// <summary>
        /// AROS =&gt; Zilog Z80 Machine Code [only]
        /// </summary>
        MACHINE_CODE = 2
    };
}
