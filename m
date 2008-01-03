Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JASqY-0002Kl-1o
	for mharc-grub-devel@gnu.org; Thu, 03 Jan 2008 11:23:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JASqW-0002Kf-Pz
	for grub-devel@gnu.org; Thu, 03 Jan 2008 11:23:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JASqV-0002KT-Es
	for grub-devel@gnu.org; Thu, 03 Jan 2008 11:23:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JASqV-0002KQ-Bc
	for grub-devel@gnu.org; Thu, 03 Jan 2008 11:23:03 -0500
Received: from c60.cesmail.net ([216.154.195.49])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1JASqV-0007gS-2j
	for grub-devel@gnu.org; Thu, 03 Jan 2008 11:23:03 -0500
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 03 Jan 2008 11:23:02 -0500
Received: from pool-71-185-143-225.phlapa.east.verizon.net
	(pool-71-185-143-225.phlapa.east.verizon.net [71.185.143.225]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Thu, 03 Jan 2008
	11:23:01 -0500
Message-ID: <20080103112301.a1rs2lyk0oc8wsws@webmail.spamcop.net>
Date: Thu, 03 Jan 2008 11:23:01 -0500
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>, Robert Millan
	<rmh@aybabtu.com>
References: <20071231031229.1ilqcnpcwkc0oww8@webmail.spamcop.net>
	<1199090700.15525.17.camel@peder.flower> <1199140655.7332.15.camel@dv>
	<20071231233451.GA6782@thorin>
	<20080102014604.mokv4nr54w48kcg0@webmail.spamcop.net>
	<20080102103218.GB4295@thorin>
	<20080103030917.jl75lsuhkc8gk4w8@webmail.spamcop.net>
	<20080103121112.GB6169@thorin>
	<20080103102846.mhnl7v6xw4ksk48k@webmail.spamcop.net>
	<20080103155734.GA25410@thorin>
In-Reply-To: <20080103155734.GA25410@thorin>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Jan Nieuwenhuizen <janneke-list@xs4all.nl>
Subject: Re: Testing on PowerMac G4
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
X-List-Received-Date: Thu, 03 Jan 2008 16:23:05 -0000

Quoting Robert Millan <rmh@aybabtu.com>:

> On Thu, Jan 03, 2008 at 10:28:46AM -0500, Pavel Roskin wrote:
>> Quoting Robert Millan <rmh@aybabtu.com>:
>>
>> >>The module base address is calculated separately in kernel.elf and in
>> >>grub-mkimage.  kernel.elf uses the "_end" symbol, whereas grub-mkimage
>> >>looks for the ELF segment with the highest end address.
>> >
>> >Ok, so you mean this setting:
>> >
>> >  phdr->p_vaddr =3D grub_host_to_target32 (modbase);
>> >  phdr->p_paddr =3D grub_host_to_target32 (modbase);
>> >
>> >is not what it's used to calculate _end ?

I can answer it now.  No, it's not used to calculate _end, it needs to =20
be incremented separately.

>> OK, it turns out the values of _end actually match, so it's not a problem=
.
>>
>> It turns out there needs to be a gap between _end and the module base.
>>  16k (0x4000) is not enough.  32k (0x8000) is enough.
>
> Why?  Does the firmware impose this restriction, or is it GRUB itself that
> gets confused?

I wish I knew it.  0x7000 is not OK, 0x8000 is OK.  Less granularity =20
makes no sense since the value is aligned at the 0x1000 boundary.

> This might differ from the init.c counterpart.  There's an ALIGN_UP just
> a few lines above, if you set it to:
>
>   modbase =3D ALIGN_UP(grub_end + 0x8000, GRUB_MOD_ALIGN);
>
> both alignment and 0x8000 gap are still garanteed, without claiming more
> space than necessary.
>
> That is, if it really is a gap that you need :-)

Thanks, that would be safer indeed, although it makes no difference =20
for the values divisible by 0x1000.

> Can we make this work per inclusion rather than exclusion?  The names
> of needed segments are well-known, right?

Segments don't have names AFAIK.  Sections have names.  But anyway, it =20
should be possible to recognize what we need.  On the other hand, =20
"work per inclusion" would make me nervous about breaking other =20
architectures.

>> We need to figure out why the extra gap is needed.  Maybe something
>> doesn't get counted.
>
> Yep.  How did you find that an extra gap solves the problem?

I started with the original boundary at 0x300000, then I tried =20
0x30000, then _end+0xb000 (_end is something like 0x2496c), then =20
_end+0x1000 and so on, until I found that 0x7000 is not enough and =20
0x8000 is enough.

> It might be simpler than this.  If you check what is the code flow between
> those two:
>
> disk/ieee1275/ofdisk.c:74: Opened `ide1/disk:0' as handle 0xff9d1c00.
> kern/disk.c:299: Opening `ide1/disk' failed.
>
> that'll give more details.

There is a possibility that grub_errno remains set to some error.

--=20
Regards,
Pavel Roskin


