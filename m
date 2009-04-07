Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lqz7V-0004Yq-OD
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2009 20:24:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lqz7U-0004YM-BZ
	for grub-devel@gnu.org; Mon, 06 Apr 2009 20:24:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lqz7T-0004YA-LL
	for grub-devel@gnu.org; Mon, 06 Apr 2009 20:24:52 -0400
Received: from [199.232.76.173] (port=46707 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lqz7T-0004Y7-Ds
	for grub-devel@gnu.org; Mon, 06 Apr 2009 20:24:51 -0400
Received: from mail.nexedi.com ([91.121.25.85]:48998 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1Lqz7S-0007sf-TS
	for grub-devel@gnu.org; Mon, 06 Apr 2009 20:24:51 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 358573D9FE
	for <grub-devel@gnu.org>; Tue,  7 Apr 2009 02:24:43 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 7 Apr 2009 09:24:43 +0900
User-Agent: KMail/1.9.10
References: <49AD5B12.8090904@gmail.com> <49D93FFF.6070601@gmail.com>
In-Reply-To: <49D93FFF.6070601@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200904070924.44083.okuji@enbug.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: multiboot2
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
X-List-Received-Date: Tue, 07 Apr 2009 00:24:52 -0000

On Monday 06 April 2009 08:34:23 phcoder wrote:
> These issues still remain
>
> phcoder wrote:
> > Hello I was looking into multiboot2 specifications and have some
> > suggestions:
> > 1) double the size of flags. 8 features per category seems to be few.

I do not agree on this. As you can see, most bits are still undefined after=
=20
over 10-year usage of the Multiboot Specification. I do not want to change =
it=20
without any real issue.

> > it=20
> > could even be made completely expandable by the following format:
> > <magic>
> > <number of flag dwords>
> > <dword1 as defined in current draft>
> > <dword2 as defined in current draft, next packet of flags>
> > ...
> > <checksum>

This (i.e. a variable Multiboot header) has been raised several times on th=
is=20
list, and my conclusion is that it is not desirable.

> > 2) "All undefined flags *should* be set to zero for future use. "
> > IMO in this place all OSes should be required to follow this rule in
> > current terminology it would be "must"

I agree.

> > 3) "The physical address to which the boot loader should jump in order
> > to start running the operating system."
> > In current terminology should make no real sense here

This is not an italic "should". Just a natural use of English wording.

> > 4) "This tag should contain a string that enables operating systems to
> > distinguish between different bootloaders and different versions of the
> > same bootloader."
> > Parsing strings may be difficult. Perhaps we could include a version tag
> > with a format dependent on bootloader and optionally a requirement that
> > higher numbers are newer versions?

I do not think so. The purpose of this tag is for human reading only. For=20
example, you might want to examine what boot loader booted up your operatin=
g=20
system. So, as long as it is readable for human, that's okay. IMO, operatin=
g=20
systems must not change behaviors based on this tag.

> > 5)memory map: "The order of memory maps is not guaranteed but a boot
> > loader should sort the items based on the starting addresses. "
> > I don't like the optionality of this rule if it's included in
> > specifications it should be either required or dropped altogether.
> > Otherwise we risk to have OSes which rely on sorting and bootloaders
> > which doesn't sort. I'm personally for making it mandatory for reasons
> > similar to next entry

There's a good reason to make it optional. If you see GRUB only, you will=20
think that this behavior should be always implemented, but some boot loader=
s=20
are more nervous about the code size, so they want to skip as many features=
=20
as they can. In fact, AFAIK, Etherboot didn't implement sorting in its=20
Multiboot support.

> > 6) memory map. "<!> Tags of this type should be omitted on architectures
> > where the OS is able to retrieve this information from firmware. (Doing
> > do will encourage OS portability across bootloaders, and simplify GRUB
> > development and maintenance.) "
> > This contradicts the goal of easier OS developement and may result in
> > semi-compatible OS and bootloaders. Additionally I think that
> > eliminating the necessity of use of firmware from OS is a good thing and
> > allows easier porting between architectures differing only by firmware

It is hard for me to say which is better.

In reality, every OS needs to interact with underlying firmware more or les=
s=20
to be functional (power control, interrupt handling, etc.). So giving a=20
memory map does not eliminate the necessity of interactions with firmware=20
anyway.

=46rom another viewpoint, a boot loader can declare a part of memory for it=
s own=20
use, even after transferring control to an operating system, by specifying =
a=20
memory map explicitly. So it can be useful to provide a memory map, even on=
=20
an architecture which offers support for retrieving a memory map easily.

> > 7) Command line tag. I propose to reserve the identifier 0x0005 for
> > command line and make it the same format as "Boot Loader Name" but
> > arguments shouldn't include kernel image name. This way we would prevent
> > OSes from trying to access this file by bootloader-specific name. In
> > addition in both "Boot Loader Name" and "Command-line" we should specify
> > the encoding to be utf-8

Seemingly, someone made a bad change on the draft, so the information is lo=
st:

http://grub.enbug.org/MultibootDraft?action=3Ddiff&rev2=3D23&rev1=3D22

Hollis's idea was to use the same format as for modules to give information=
=20
about an OS image. A part of this change must be reverted. It is wrong to=20
adopt the spec to the implementation.

BTW, I agree that the command line should not include a filename.

Regards,
Okuji


