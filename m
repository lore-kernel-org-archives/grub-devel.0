Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NG0dG-0006ZM-NL
	for mharc-grub-devel@gnu.org; Wed, 02 Dec 2009 20:37:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NG0dF-0006Xj-DM
	for grub-devel@gnu.org; Wed, 02 Dec 2009 20:37:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NG0d9-0006R0-WE
	for grub-devel@gnu.org; Wed, 02 Dec 2009 20:37:20 -0500
Received: from [199.232.76.173] (port=40192 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NG0d9-0006Qk-Nz
	for grub-devel@gnu.org; Wed, 02 Dec 2009 20:37:15 -0500
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:48278)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1NG0d9-0006Vo-9V
	for grub-devel@gnu.org; Wed, 02 Dec 2009 20:37:15 -0500
Received: from fe-sfbay-10.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	nB31bDAV015700
	for <grub-devel@gnu.org>; Wed, 2 Dec 2009 17:37:13 -0800 (PST)
MIME-version: 1.0
Content-type: multipart/mixed; boundary="Boundary_(ID_d9wqQtJr8gYCWlbJyYxD1w)"
Received: from conversion-daemon.fe-sfbay-10.sun.com by fe-sfbay-10.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KU100G00Z188Y00@fe-sfbay-10.sun.com> for grub-devel@gnu.org; Wed,
	02 Dec 2009 17:37:13 -0800 (PST)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-10.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KU1009U5Z60O520@fe-sfbay-10.sun.com> for
	grub-devel@gnu.org; Wed, 02 Dec 2009 17:37:12 -0800 (PST)
Date: Wed, 02 Dec 2009 17:36:33 -0800 (PST)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
In-reply-to: <4B171489.4050009@gmail.com>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0912021735510.22969@oretfbsg.Jrfg.Fha.PBZ>
References: <4B157A71.5060402@gmail.com> <4B157B51.2060402@gmail.com>
	<4B1582CD.2020906@gmail.com> <4B159518.8060709@gmail.com>
	<4B15A877.1080604@gmail.com> <4B171489.4050009@gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: grub.info
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 03 Dec 2009 01:37:21 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--Boundary_(ID_d9wqQtJr8gYCWlbJyYxD1w)
Content-type: TEXT/PLAIN; format=flowed; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by sca-es-mail-2.sun.com id nB31bDAV015700


   Looks good, IMHO.  I would also add a section on migration from Legacy=
 GRUB=20
to GRUB2 (including examples of converting a number of different menu.lst=
=20
configurations to grub.cfg configurations).

  --S

Quoting Bruce Dubbs, who wrote the following on Wed, 2 Dec 2009:

> Bruce Dubbs wrote:
>> Vladimir '=CF=86-coder/phcoder' Serbinenko wrote:
>
>>>>> Could you help us with documenting grub better? Patches against tex=
info
>>>>> manual are welcome
>>=20
>>>> I may be able to do that, however, I need to learn it myself.
>
> I took a look at grub.texi.  Although I haven't written any texi files=20
> before, I was able to figure out the format and run makeinfo without an=
y=20
> errors.  That means that I only have to worry about small things like=20
> content.  :)
>
> I have examined the hierarchy of the manual and it currently has the=20
> structure below.  I also did some research and propose a different layo=
ut,=20
> also shown below.
>
> What I propose to do is to update the text file to the new layout, fill=
ing in=20
> what I can and adding placeholders for other areas.  Then, I will ask f=
or=20
> contributions to fill in the holes.  I'll gladly do the formatting if I=
 can=20
> get the content.
>
> I freely admit that I don't yet have a good handle on many of the areas=
 that=20
> need documentation and that I'll need to ask many questions.
>
> If this is acceptable, please provide feedback to my proposed layout.
> I have no problem with adding, deleting, renaming, or moving any of the=
=20
> sections.
>
>  -- Bruce
>
> -----------------
>
> Current Layout:
>
> * Introduction::
>  * Overview::
>  * History::
>  * Features::
>  * Role of a boot loader::
>
> * Naming convention::
> * Installation::
>  * Installing GRUB using grub-install::
>  * Making a GRUB bootable CD-ROM::
>
> * Booting::
>  * General boot methods::
>    * Loading an operating system directly::
>    * chain-loading::
>  * OS-specific notes::
>
> * Configuration::
> * Network::
> * Serial terminal::
> * Preset Menu::
> * Images::
> * Filesystem::
>  * Device syntax::
>  * File name syntax::
>  * Block list syntax::
>
> * Interface::
>  * Command-line interface::
>  * Menu interface::
>  * Menu entry editor::
>
> * Commands::
>  * Menu-specific commands::
>    * menuentry
>
>  * General commands::
>    * serial::
>    * terminfo::
>
>  * Command-line and menu entry commands::
>    * acpi::
>    * blocklist::
>    * boot::
>    * cat::
>    * chainloader::
>    * cmp::
>    * configfile::
>    * crc::
>    * date::
>    * echo::
>    * export::
>    * halt::
>    * help::
>    * insmod::
>    * keystatus::
>    * ls::
>    * reboot::
>    * set::
>    * unset::
>
> * Troubleshooting::
>
> * Invoking the grub shell::
> * Invoking grub-install::
> * Invoking grub-terminfo    <-- Does not appear to exist outside of cmd=
line
> * Obtaining and Building GRUB::
> * Reporting bugs::
> * Future::
> * Internals::
> * Copying This Manual::
>  * GNU Free Documentation License
>
> * Index::
>
> --------------
>
> Proposed layout:
>
> GNU GRUB manual
>
> * Introduction
>  * Overview
>  * History
>  * Features
>  * Role of a boot loader
>
> * Syntax
>  * grub.cfg syntax
>
>  * Naming conventions
>    * Device syntax
>    * File name syntax
>    * Block list syntax
>
> * Installation
>  * Installing GRUB using grub-install
>  * Installing GRUB manually
>  * Making a GRUB bootable CD-ROM
>  * Installing GRUB for network booting
>
> * Booting
>  * General boot methods
>    * Loading an operating system directly
>    * Chain Loading
>  * OS-specific notes
>    * SCO UnixWare   <-- Do we really need this
>    * DOS/Windows
>
> * Commuication with GRUB
>  * File access
>  * PS/2 Devices
>  * USB I/O Devices
>  * Serial I/O Devices
>
> * GRUB Modules
>   <Document Each Module>
>
> * User Interface
>  * Menu interface
>  * Command-line interface
>  * Menu entry editor
>
> * Menu Customization
>  * VT100 I/O
>  * Security
>  * Images
>
> * Command Reference
>  * grub-dumpbios
>  * grub-editenv
>  * grub-emu
>  * grub-fstest
>  * grub-mkconfig
>  * grub-mkdevicemap
>  * grub-mkelfimage
>  * grub-mkfont
>  * grub-mkimage
>  * grub-mkrescue
>  * grub-probe
>  * grub-setup
>
> * Configuration Reference
>  * General Commands
>    * blocklist
>    * cmp
>    * configfile
>    * crc
>    * date
>    * drivemap
>    * dump
>    * false
>    * handler
>    * hello
>    * help
>    * hexdump
>    * insmod
>    * list_env
>    * load_env
>    * loopback
>    * ls
>    * lsfonts
>    * lsmap
>    * lsmod
>    * module
>    * parser.lua
>    * parser.rescue
>    * parser.sh
>    * play
>    * read_byte
>    * read_dword
>    * reader.normal
>    * reader.rescue
>    * rmmod
>    * root
>    * save_env
>    * search
>    * set
>    * sleep
>    * source
>    * terminfo
>    * test
>    * true
>    * vbeinfo
>    * write_byte
>    * write_dword
>    * write_word
>
>  * Menu Control Commands
>    * background_image
>    * gptsync
>    * keystatus
>    * loadfont
>    * password
>    * terminal_input
>      * terminal_input.at_keyboard
>      * terminal_input.console
>      * terminal_input.serial
>      * terminal_input.usb_keyboard
>
>    * terminal_output
>      * terminal_output.console
>      * terminal_output.gfxterm
>      * terminal_output.serial
>      * terminal_output.vga
>      * terminal_output.vga_text
>
>  * Menu Item Commands
>    * chainloader
>    * freebsd_loadenv
>    * freebsd_module
>    * freebsd_module_elf
>    * initrd
>    * initrd16
>    * linux
>    * linux16
>    * multiboot
>    * netbsd
>    * openbsd
>
>  * Computer Control Commands
>    * acpi
>    * badram
>    * boot
>    * cpuid
>    * halt
>    * hdparm
>    * lspci
>    * parttool
>    * probe
>    * pxe
>    * reboot
>    * serial
>    * usb
>    * vbetest
>    * videotest
>
>  * EFI Commands
>    * efiemu_loadcore
>    * efiemu_pnvram
>    * efiemu_prepare
>    * efiemu_unload
>
>  * Xnu_devdree
>    * xnu_kernel
>    * xnu_kext
>    * xnu_kextdir
>    * xnu_mkext
>    * xnu_ramdisk
>    * xnu_resume
>    * xnu_splash
>    * xnu_uuid
>
> * Troubleshooting
>
> * Obtaining and Building GRUB
>
> * Reporting bugs
>
> * Other
>  * testload
>  * Device map
>  * root
>  * find
>  * terminal
>  * uppermem
>
> * Copying This Manual
>  * GNU Free Documentation License
>
> * Index
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--Boundary_(ID_d9wqQtJr8gYCWlbJyYxD1w)--


