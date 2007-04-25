Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Hgk2z-0006li-6L
	for mharc-grub-devel@gnu.org; Wed, 25 Apr 2007 12:08:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Hgk2x-0006kv-DR
	for grub-devel@gnu.org; Wed, 25 Apr 2007 12:08:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Hgk2u-0006jK-T5
	for grub-devel@gnu.org; Wed, 25 Apr 2007 12:08:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Hgk2u-0006jC-F1
	for grub-devel@gnu.org; Wed, 25 Apr 2007 12:08:44 -0400
Received: from smtp-vbr10.xs4all.nl ([194.109.24.30])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1HgjxG-00030L-2a
	for grub-devel@gnu.org; Wed, 25 Apr 2007 12:02:54 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr10.xs4all.nl (8.13.8/8.13.8) with ESMTP id l3PG2piD005475
	for <grub-devel@gnu.org>; Wed, 25 Apr 2007 18:02:51 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <8c0c43de0704210717q3e2cc21wfb2e4c4a23d049be@mail.gmail.com>
	<462E633A.1030802@aon.at>
	<8c0c43de0704242149m4721854bo8f221346aa65111a@mail.gmail.com>
	<871wi86216.fsf@xs4all.nl>
	<8c0c43de0704250720gae07358ucecec588002feac2@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 25 Apr 2007 18:08:08 +0200
In-Reply-To: <8c0c43de0704250720gae07358ucecec588002feac2@mail.gmail.com>
	(Alex Roman's message of "Wed, 25 Apr 2007 10:20:28 -0400")
Message-ID: <87tzv44etz.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: FreeBSD 4.6-4.9
Subject: Re: My Summer of Code Project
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
X-List-Received-Date: Wed, 25 Apr 2007 16:08:47 -0000

"Alex Roman" <alex.roman@gmail.com> writes:

Hi,

> On 25/04/07, Marco Gerards <mgerards@xs4all.nl> wrote:
>> "Alex Roman" <alex.roman@gmail.com> writes:
>>
>> Hi Alex,
>>
>> Please don't top quote, it is confusing ;-).
> GMail is doing it... Sorry :(

np, you seem to have fixed it :-)

[...]

>> If you are looking for even more information, I could have a look at
>> which books about this subject I can recommend.
>
> IIRC someone was saying that GSoC students will get an O'Reilly Safari
> books account. If that's so, hopefully books there will be useful.

Perhaps the O'Reilly books about the Linux kernel internals.  Other
than that, I doubt that there are many interesting books...  But who
knows. :-)

[...]

>> > I'm not sure how IDE controllers work on PPC, since I've unfortunately
>> > never used the architecture...
>>
>> If you make sure you keep endianess in mind, you usually will be doing
>> the right thing.  Besides that, on the PPC all IO is memory mapped.
>> You can have a look at linux to see how it deals with IO access.
>
> I might need a bit of help as to how I should keep the endianness at
> bay... Are there macros or functions currently in GRUB2 that are
> architecture dependent and convert a number to the right endianness?
> Are there other mechanisms?

Yeah, for example grub_be_to_cpu32 to convert a 32 bits BE integer to
the host format.  You can find all macros in include/grub/types.h.

>> > Technically, if the ATA/IDE driver is there, implementing the ATAPI
>> > command set to "talk" to the CDROM and interpreting the El-Torito spec
>> > shouldn't be that hard.
>>
>> Yeah :)
>>
>> > If CD-ROM drives are ATAPI on all platforms (where they use ATA), and
>> > the ATA code is there, the ATAPI and El Torito layer should stay
>> > cross-platform. The interesting bit will be making it so that
>> > "plugging in" a SCSI driver will require the least amount of code
>> > change.
>>
>> El Torito is PC only, no?
>
>>From what I've read, it seems like El Torito is just a standard for
> the layout of the ISO, it shows how the boot image is stored in the
> iso9660 image. Wikipedia knows all :P
> http://en.wikipedia.org/wiki/El_Torito_(CD-ROM_standard)

Right, but it is only used on the PC AFAIK.  For example, Open
Firmware (the "BIOS" on the PPC Macs) have ISO 9660 support and can
read kernels and bootloaders directly from the filesystem.

>> > Anyways, I'm kind of rambling for now... Until the official "code
>> > start" day I'll do some more reading and investigating how it would be
>> > best to tie the code into GRUB2 to give the most elegant solution.
>>
>> One good way to start is by just fixing random things in GRUB 2.  Play
>> with grub-emu, make a floppy image with GRUB 2 on it and boot it from
>> qemu.  Setup a good development environment (talking about this is
>> perhaps a smart thing to do, if you lack the experience).
>
> Yes, I need to do that. Setting one up shouldn't be a problem. I've
> built GRUB1 before on linux... And besides vim (don't want flame wars,
> to each their own!), GNU devel tools (gcc, make, binutils, etc) and a
> shell, what else do I need? :-)

For GRUB 2 you will need to install ruby as well.  What I actually
meant with a good development environment is setting up qemu or so.
Or when you want to test things on real hardware you can better use
networking instead of messing around with floppies.  Doing things
right from the start can save you time :-).

>> For some other summer of code projects (like ffmpeg), the students we
>> required to send in patched before they were qualified.  IOW: you
>> couldn't be accepted, unless you sent in patches that were good enough
>> to make it into SVN.  By doing this they showed they are capable
>> enough to work on the project.  But besides that, and that is what I
>> am trying to say, is that it usually helps if you poke around a bit
>> and play with the code, you don't even have to do something useful.
>> And ask lots and lots of questions :-)
>
> I should perhaps add some debugging messages to see how code is
> executed, the general flow of the bootloader...

Have a look at grub_dprintf.  It prints debug messages depending on a
variable.  For example, use "set debug=all" on the GRUB prompt.  I
think it is easier for you to start playing with grub-emu to
understand how things in general work.  Although it will be useless to
you when you start working on your project.

--
Marco



