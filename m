Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KLVKq-0003VO-Mu
	for mharc-grub-devel@gnu.org; Tue, 22 Jul 2008 23:48:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KLVKn-0003TU-Fk
	for grub-devel@gnu.org; Tue, 22 Jul 2008 23:48:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KLVKh-0003Po-EE
	for grub-devel@gnu.org; Tue, 22 Jul 2008 23:48:10 -0400
Received: from [199.232.76.173] (port=34831 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KLVKh-0003Pc-1U
	for grub-devel@gnu.org; Tue, 22 Jul 2008 23:48:07 -0400
Received: from c60.cesmail.net ([216.154.195.49]:32997)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KLVKg-0000xW-P2
	for grub-devel@gnu.org; Tue, 22 Jul 2008 23:48:06 -0400
Received: from unknown (HELO delta2) ([192.168.1.50])
	by c60.cesmail.net with ESMTP; 22 Jul 2008 23:48:00 -0400
Received: from pool-71-185-134-138.phlapa.east.verizon.net
	(pool-71-185-134-138.phlapa.east.verizon.net [71.185.134.138]) by
	webmail.spamcop.net (Horde MIME library) with HTTP; Tue, 22 Jul 2008
	23:48:00 -0400
Message-ID: <20080722234800.7ebar1eoro40c0w8-cebfxv@webmail.spamcop.net>
Date: Tue, 22 Jul 2008 23:48:00 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <200804131734.50447.Chris.Knadle@coredump.us>
	<200804141021.49995.Chris.Knadle@coredump.us>
	<1208193649.4027.19.camel@dv>
	<200807222253.49161.Chris.Knadle@coredump.us>
In-Reply-To: <200807222253.49161.Chris.Knadle@coredump.us>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=UTF-8;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-probe fails to find PC partition due to Apple disklabel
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
X-List-Received-Date: Wed, 23 Jul 2008 03:48:15 -0000

Quoting Chris Knadle <Chris.Knadle@coredump.us>:

>    I'm trying to figure out how to get grub to check the first  =20
> sector.  Mainly
> I'm asking for hints.  I think it involves running a new instance of
> grub_disk_read for the first sector (sector 0 of the partition) within the
> apple_partition_map_iterate function -- something like:
>
>  grub_disk_read(&raw, 0, 0, sizeof (struct grub_apple_part), (char *)&apar=
t))

I'm not sure grub_apple_part would describe the first sector =20
correctly.  Besides, you only need two bytes.  Why reuse "apart"?  You =20
can use a 16-bit variable and read those two bytes there.

>    But then I want to check the first block against 0x4552, and
> apart.first_phys_block is 32-bits.

Why first_phys_block?  The first field is 16 bit wide and is called "magic".

> Since I want the first (high) 16 bits, I
> think I need to make the comparison in a way such as:
>
>    if ((apart.first_phys_block & 0xFFFF0000) =3D=3D (0x4552 << 16))

That won't work on little endian systems, including ordinary PC.  You =20
are assuming big endian byte order here.  Instead, the data from the =20
disk should be converted to CPU-endian from whatever it is and =20
compared to the magic value.

--=20
Regards,
Pavel Roskin


