Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ItdGT-0000wX-Pb
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2007 01:04:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ItdGS-0000wG-Ah
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:04:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ItdGK-0000vN-Ss
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:04:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ItdGK-0000vI-J1
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:04:08 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1ItdGI-0004so-82
	for grub-devel@gnu.org; Sun, 18 Nov 2007 01:04:08 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1ItdFT-0005C0-AI
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:03:15 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1ItdFD-0005Ud-GK
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:02:59 +0100
Date: Sun, 18 Nov 2007 07:02:59 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071118060259.GA20719@thorin>
References: <460f92b70711060924qa5c9ea2tdb9c5a8240f64ba1@mail.gmail.com>
	<20071107202443.GD10337@thorin>
	<460f92b70711080436g79b28fc2wb0cad3197ae26e67@mail.gmail.com>
	<20071108211930.GA4405@thorin> <871waygjee.fsf@xs4all.nl>
	<460f92b70711110447i6f43d50n5176bbc92d08c601@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <460f92b70711110447i6f43d50n5176bbc92d08c601@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-setup: error: Non-sector-aligned data is found in the core
	file
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 18 Nov 2007 06:04:16 -0000

On Sun, Nov 11, 2007 at 02:47:21PM +0200, UrJiZ wrote:
> 
> I just had the first success of loading grub from an Option ROM in
> qemu. I modified ROMOS code mostly just removing the disk emulation
> system and making it a simple core.img loader (the loading is a memory
> copy + setting dl to what the user has defined +  jmp 0:8200h). I can
> post this code if someone is interested.

Might be useful for us, but in that case...

> It is written in assembler,
> x86 intel syntax, compiled using nasm

If you want that code in GRUB, it needs to be converted to AT&T syntax.

> and at the moment the rom
> checksum fixing is done by the same dos tool(romchk.exe) as for romos,

Is romchk.exe free software?

> Now i have both biosdisk and ata modules in the core, and the
> dl-register-based rootdisk detection just uses fd if dl < 80h or hd if
> dl > 80h. Having the possibility of selecting an ata drive via some
> special value of dl would be great, i was thinking of F0h = ata0 ...
> FFh = ata15 (although ata15 is not yet possible, but maybe possible in
> future).

I don't understand.  Isn't setting rootdisk in %dl a BIOS task?  Or you
changed that?

> Also, I'm not sure of this, but it seems that the ata driver blocks
> out the hd*-devices and i understand this, but it also blocks
> fd*-devices and this is something i don't really understand, I'd
> really like to access both cdrom's and floppy disks.

ata and biosdisk can't really coexist.  The block is just there to prevent
undefined results.  You probably just want to only load biosdisk and discard
the ata module for now.

> And for the including of files in core.img, all i really need is a way
> to include grub.cfg in there so that my ROM grub can display a menu
> even without a root disk. I would be willing to attempt to work on
> this, but i'd like to hear some suggestions/specification of how it
> should be done (eq in what layer of grub, whether to have only
> grub.cfg possible or to be able to have an entire filesystem (will
> propably take more time for me), etc..).

My idea is to allow grub-mkimage to include an image (at least one) with
arbitrary content, which will later be dumped in memory.  Then make sure
the runtime module loader won't attempt to treat it as a module, and find
a way to locate it in memory.

At that point, it's as simple as writing a disk/ driver that just maps
accesses to that memory region.

Then of course, the image would normally contain a filesystem, with anything
grub might need (grub.cfg, unifont.pff, ...).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


