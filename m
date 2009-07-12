Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MPyzX-0006uD-31
	for mharc-grub-devel@gnu.org; Sun, 12 Jul 2009 09:21:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MPyzU-0006sW-ES
	for grub-devel@gnu.org; Sun, 12 Jul 2009 09:21:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MPyzP-0006sK-WD
	for grub-devel@gnu.org; Sun, 12 Jul 2009 09:21:15 -0400
Received: from [199.232.76.173] (port=33402 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MPyzP-0006sH-Lg
	for grub-devel@gnu.org; Sun, 12 Jul 2009 09:21:11 -0400
Received: from c60.cesmail.net ([216.154.195.49]:18218)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MPyzP-0004oR-6G
	for grub-devel@gnu.org; Sun, 12 Jul 2009 09:21:11 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 12 Jul 2009 09:21:07 -0400
Received: from 209-6-146-114.c3-0.bkl-ubr1.sbo-bkl.ma.cable.rcn.com
	(209-6-146-114.c3-0.bkl-ubr1.sbo-bkl.ma.cable.rcn.com [209.6.146.114])
	by
	webmail.spamcop.net (Horde MIME library) with HTTP; Sun, 12 Jul 2009
	09:21:07 -0400
Message-ID: <20090712092107.ausjawz604ksgkcg-cebfxv@webmail.spamcop.net>
Date: Sun, 12 Jul 2009 09:21:07 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <4A55AE37.1060605@zetam.org> <20090710173647.GH17114@thorin>
	<8330AAA8-F56B-43FF-A11B-C75952FB67B3@zetam.org>
In-Reply-To: <8330AAA8-F56B-43FF-A11B-C75952FB67B3@zetam.org>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] unused constants in i386/boot.h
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
X-List-Received-Date: Sun, 12 Jul 2009 13:21:16 -0000

Quoting Yves Blusseau <blusseau@zetam.org>:

>> As long as boot/i386/pc/boot.S has the variables whose offset these macro=
s
>> are describing, I think it's fine to keep them.

I'd rather not keep the macros that are not used outside boot.S.  They =20
give a wrong impression that somebody somewhere needs to know that =20
offset.

As for the macros that are used, we should always have assembler =20
statements ensuring that the described field is indeed there.

> boot/i386/pc/boot.S DON'T use this macros.
>
> They're only defined in i386/boot.h but they are not used anywhere. The
> new name of this constants are GRUB_BOOT_MACHINE_KERNEL_ADDR and
> GRUB_BOOT_MACHINE_KERNEL_SEG.
> So the GRUB_BOOT_MACHINE_KERNEL_ADDRESS and
> GRUB_BOOT_MACHINE_KERNEL_SEGMENT (see the difference with the constants
> below) constants can be definitively removed, and it's better to remove
> them to avoid confusion.

I believe we should use every such removal to simplify the code.  We =20
can now use direct jump instead of an indirect.  That would hopefully =20
save us two bytes we need to implement fat32 support.

I think we should also remove the version from boot.S, as it's not =20
being checked anywhere.

I realize that somebody might suggest adding such check, but I'd =20
rather append those to bytes at the end of the bootsector.  The extra =20
bytes would be checked and stripped by grub-setup, so that they don't =20
take space in the actual bootsector.  Also, if we add such check, we =20
need a very clear message in i386/boot.h requiring the version to be =20
updated whenever any change to the offsets is made.  The version =20
number should be a plain integer, perhaps 16-bit, without distinction =20
between major and minor versions, so that nobody needs to think where =20
their change calls for a major version increase.

--=20
Regards,
Pavel Roskin


